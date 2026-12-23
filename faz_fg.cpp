// SPDX-License-Identifier: GPL-3.0-only. FazTrainer 2026-12-23: 2x frame generation on the game's own device.
// Uses lsfg-vk framegen (MIT, Copyright (c) 2025 lsfg-vk) and shaders from the user's own Lossless.dll.
#include <volk.h>
#include "lsfg_3_1p.hpp"
#include "extract/trans.hpp"
#include "extract/mipmaps_replacement_spv.h"
#include <pe-parse/parse.h>
#include <dlfcn.h>
#include <unistd.h>
#include <atomic>
#include <chrono>
#include <cstdio>
#include <exception>
#include <mutex>
#include <stdexcept>
#include <string>
#include <thread>
#include <unordered_map>
#include <vector>

namespace {
using Code = std::vector<uint8_t>;
std::unordered_map<uint32_t, Code> g_spv;
std::atomic<bool> g_ready{false};
std::string g_dir;
std::mutex g_mu;

int onResource(void* ctx, const peparse::resource& r) {
    auto& out = *static_cast<std::unordered_map<uint32_t, Code>*>(ctx);
    const bool wanted = r.name == 255 || r.name == 256 || (r.name >= 280 && r.name <= 302);
    if (r.type == peparse::RT_RCDATA && wanted && r.buf && r.buf->bufLen > 0)
        out[r.name].assign(r.buf->buf, r.buf->buf + r.buf->bufLen);
    return 0;
}

void load(std::string path, char* msg, size_t n) {
    try {
        peparse::parsed_pe* pe = peparse::ParsePEFromFile(path.c_str());
        if (!pe) { std::snprintf(msg, n, "dll: tidak ada/rusak"); return; }
        std::unordered_map<uint32_t, Code> raw;
        peparse::IterRsrc(pe, onResource, &raw);
        peparse::DestructParsedPE(pe);
        if (raw.size() != 25) { std::snprintf(msg, n, "dll: shader %zu/25", raw.size()); return; }
        std::snprintf(msg, n, "dll: menerjemahkan");
        for (auto& [id, code] : raw) g_spv[id] = Extract::translateShader(code);
        std::snprintf(msg, n, "dll: OK %zu/25", g_spv.size());
        g_ready.store(true);
    } catch (const std::exception& e) {
        std::snprintf(msg, n, "dll: gagal %s", e.what());
    } catch (...) {
        std::snprintf(msg, n, "dll: gagal terjemah");
    }
}

// Same name to resource mapping as lsfg-vk (performance model).
Code shader(const std::string& name) {
    if (name == "p_mipmaps")
        return Code(mipmaps_replacement_spv, mipmaps_replacement_spv + mipmaps_replacement_spv_len);
    static const uint32_t gamma[] = {280, 282, 283, 284, 285};
    static const uint32_t delta[] = {280, 286, 287, 288, 289, 281, 294, 295, 296, 297};
    const size_t br = name.find('[');
    const unsigned k = br == std::string::npos ? 0 : static_cast<unsigned>(name[br + 1] - '0');
    const std::string base = name.substr(0, br);
    uint32_t id = 0;
    if (base == "p_alpha" && k < 4) id = 290 + k;
    else if (base == "p_beta" && k < 5) id = 298 + k;
    else if (base == "p_gamma" && k < 5) id = gamma[k];
    else if (base == "p_delta" && k < 10) id = delta[k];
    else if (base == "p_generate") id = 256;
    const auto it = g_spv.find(id);
    if (it == g_spv.end()) throw std::runtime_error("shader " + name + " tidak ada");
    return it->second;
}

constexpr uint32_t kMax = 16, kSlots = 4;
struct Img { VkImage img; VkDeviceMemory mem; };
struct State {
    VkInstance inst; VkPhysicalDevice pd; VkDevice dev;
    VkSwapchainKHR sc; VkExtent2D ext; VkFormat fmt;
    uint32_t count; VkImage swap[kMax];
    Img in[2], out;
    VkCommandPool pool; VkCommandBuffer a[kSlots], b[kSlots]; VkFence fence[kSlots];
    VkSemaphore acq[kSlots], semReal[kMax], semGen[kMax];
    int32_t ctx; bool hasCtx, built, dead;
    uint64_t idx; unsigned slot;
    bool timing, warm;                       // display timing available; previous input is fresh
    uint64_t lastIn, lastShown, interval;    // ns, for frame pacing
    uint32_t presentId;
} g{};
bool g_on = false;
unsigned g_gen = 0, g_skip = 0, g_presents = 0;
std::string g_status = "menunggu";

bool exists(const char* f) { return access((g_dir + f).c_str(), F_OK) == 0; }

// A crash before 300 generated frames leaves faz_fg.try behind: framegen then stays off
// until it is switched on again in the menu (which deletes the file).
bool crashed() {
    static const bool before = exists("/faz_fg.try");
    if (before && exists("/faz_fg.try")) { g_status = "mati (crash sebelumnya, nyalakan ulang di menu)"; return true; }
    return false;
}

void writeStatus() {
    // Measured rate of frames actually queued to the screen (real + generated) since the last write.
    static auto last = std::chrono::steady_clock::now();
    static unsigned lastReal = 0, lastGen = 0;
    static int shown = 0;
    const auto now = std::chrono::steady_clock::now();
    const double dt = std::chrono::duration<double>(now - last).count();
    if (dt >= 0.3) {
        shown = static_cast<int>(((g_presents - lastReal) + (g_gen - lastGen)) / dt + 0.5);
        last = now; lastReal = g_presents; lastGen = g_gen;
    }
    if (FILE* f = std::fopen((g_dir + "/faz_fg.txt").c_str(), "w")) {
        std::fprintf(f, "FG2x %s | %ux%u gen=%u lewat=%u tampil=%d", g_status.c_str(), g.ext.width, g.ext.height, g_gen, g_skip, shown);
        std::fclose(f);
    }
}

void check(VkResult r, const char* what) {
    if (r != VK_SUCCESS) throw std::runtime_error(std::string(what) + " " + std::to_string(static_cast<int>(r)));
}

Img makeImage() {
    Img i{};
    VkImageCreateInfo ci{VK_STRUCTURE_TYPE_IMAGE_CREATE_INFO};
    ci.imageType = VK_IMAGE_TYPE_2D; ci.format = g.fmt; ci.extent = {g.ext.width, g.ext.height, 1};
    ci.mipLevels = 1; ci.arrayLayers = 1; ci.samples = VK_SAMPLE_COUNT_1_BIT;
    ci.usage = VK_IMAGE_USAGE_STORAGE_BIT | VK_IMAGE_USAGE_SAMPLED_BIT |
               VK_IMAGE_USAGE_TRANSFER_SRC_BIT | VK_IMAGE_USAGE_TRANSFER_DST_BIT;
    check(vkCreateImage(g.dev, &ci, nullptr, &i.img), "image");
    VkMemoryRequirements mr;
    vkGetImageMemoryRequirements(g.dev, i.img, &mr);
    VkPhysicalDeviceMemoryProperties mp;
    vkGetPhysicalDeviceMemoryProperties(g.pd, &mp);
    VkMemoryAllocateInfo ma{VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO};
    ma.allocationSize = mr.size;
    ma.memoryTypeIndex = __builtin_ctz(mr.memoryTypeBits);
    for (uint32_t t = 0; t < mp.memoryTypeCount; t++)
        if ((mr.memoryTypeBits >> t & 1) && (mp.memoryTypes[t].propertyFlags & VK_MEMORY_PROPERTY_DEVICE_LOCAL_BIT)) {
            ma.memoryTypeIndex = t;
            break;
        }
    check(vkAllocateMemory(g.dev, &ma, nullptr, &i.mem), "memori");
    check(vkBindImageMemory(g.dev, i.img, i.mem, 0), "bind");
    return i;
}

void barrier(VkCommandBuffer c, VkImage img, VkImageLayout from, VkImageLayout to) {
    VkImageMemoryBarrier m{VK_STRUCTURE_TYPE_IMAGE_MEMORY_BARRIER};
    m.srcAccessMask = VK_ACCESS_MEMORY_WRITE_BIT;
    m.dstAccessMask = VK_ACCESS_MEMORY_READ_BIT | VK_ACCESS_MEMORY_WRITE_BIT;
    m.oldLayout = from; m.newLayout = to; m.image = img;
    m.srcQueueFamilyIndex = m.dstQueueFamilyIndex = VK_QUEUE_FAMILY_IGNORED;
    m.subresourceRange = {VK_IMAGE_ASPECT_COLOR_BIT, 0, 1, 0, 1};
    vkCmdPipelineBarrier(c, VK_PIPELINE_STAGE_ALL_COMMANDS_BIT, VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,
                         0, 0, nullptr, 0, nullptr, 1, &m);
}

void begin(VkCommandBuffer c) {
    VkCommandBufferBeginInfo bi{VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO};
    bi.flags = VK_COMMAND_BUFFER_USAGE_ONE_TIME_SUBMIT_BIT;
    check(vkBeginCommandBuffer(c, &bi), "begin");
}

void copy(VkCommandBuffer c, VkImage src, VkImage dst) {
    VkImageCopy r{};
    r.srcSubresource = r.dstSubresource = {VK_IMAGE_ASPECT_COLOR_BIT, 0, 0, 1};
    r.extent = {g.ext.width, g.ext.height, 1};
    vkCmdCopyImage(c, src, VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL, dst, VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL, 1, &r);
}

void teardown() {
    if (!g.built && !g.hasCtx && !g.pool) return;
    try {
        if (g.hasCtx) LSFG_3_1P::deleteContext(g.ctx);
    } catch (...) { }
    g.hasCtx = false;
    if (g.dev && vkDeviceWaitIdle) {
        vkDeviceWaitIdle(g.dev);
        for (uint32_t i = 0; i < kSlots; i++) {
            if (g.fence[i]) vkDestroyFence(g.dev, g.fence[i], nullptr);
            if (g.acq[i]) vkDestroySemaphore(g.dev, g.acq[i], nullptr);
            g.fence[i] = VK_NULL_HANDLE; g.acq[i] = VK_NULL_HANDLE;
        }
        for (uint32_t i = 0; i < kMax; i++) {
            if (g.semReal[i]) vkDestroySemaphore(g.dev, g.semReal[i], nullptr);
            if (g.semGen[i]) vkDestroySemaphore(g.dev, g.semGen[i], nullptr);
            g.semReal[i] = g.semGen[i] = VK_NULL_HANDLE;
        }
        if (g.pool) vkDestroyCommandPool(g.dev, g.pool, nullptr);
        for (Img* i : {&g.in[0], &g.in[1], &g.out}) {
            if (i->img) vkDestroyImage(g.dev, i->img, nullptr);
            if (i->mem) vkFreeMemory(g.dev, i->mem, nullptr);
            *i = Img{};
        }
    }
    g.pool = VK_NULL_HANDLE;
    g.built = false;
}

void build(VkQueue q) {
    static bool initialised = false;
    if (FILE* f = std::fopen((g_dir + "/faz_fg.try").c_str(), "w")) std::fclose(f);
    if (!initialised) {
        void* lib = dlopen("libfzvulkan.so", RTLD_NOLOAD | RTLD_NOW);
        if (!lib) lib = dlopen("libvulkan.so", RTLD_NOW);
        auto gipa = lib ? reinterpret_cast<PFN_vkGetInstanceProcAddr>(dlsym(lib, "vkGetInstanceProcAddr")) : nullptr;
        if (!gipa) throw std::runtime_error("gipa");
        // queue family 0: graphics+compute on Adreno. Flow scale 0.4 (argument is its inverse) to save GPU time.
        LSFG_3_1P::initializeExternal(gipa, g.inst, g.pd, g.dev, 0, q, false, 2.0F, 1, shader);
        initialised = true;
    }
    g.count = kMax;
    check(vkGetSwapchainImagesKHR(g.dev, g.sc, &g.count, g.swap), "swapchain");
    g.in[0] = makeImage(); g.in[1] = makeImage(); g.out = makeImage();
    VkCommandPoolCreateInfo pc{VK_STRUCTURE_TYPE_COMMAND_POOL_CREATE_INFO};
    pc.flags = VK_COMMAND_POOL_CREATE_RESET_COMMAND_BUFFER_BIT;
    check(vkCreateCommandPool(g.dev, &pc, nullptr, &g.pool), "pool");
    VkCommandBufferAllocateInfo ca{VK_STRUCTURE_TYPE_COMMAND_BUFFER_ALLOCATE_INFO};
    ca.commandPool = g.pool; ca.level = VK_COMMAND_BUFFER_LEVEL_PRIMARY; ca.commandBufferCount = kSlots;
    check(vkAllocateCommandBuffers(g.dev, &ca, g.a), "cmd");
    check(vkAllocateCommandBuffers(g.dev, &ca, g.b), "cmd");
    VkFenceCreateInfo fc{VK_STRUCTURE_TYPE_FENCE_CREATE_INFO};
    fc.flags = VK_FENCE_CREATE_SIGNALED_BIT;
    VkSemaphoreCreateInfo sc{VK_STRUCTURE_TYPE_SEMAPHORE_CREATE_INFO};
    for (uint32_t i = 0; i < kSlots; i++) {
        check(vkCreateFence(g.dev, &fc, nullptr, &g.fence[i]), "fence");
        check(vkCreateSemaphore(g.dev, &sc, nullptr, &g.acq[i]), "semaphore");
    }
    for (uint32_t i = 0; i < kMax; i++) {
        check(vkCreateSemaphore(g.dev, &sc, nullptr, &g.semReal[i]), "semaphore");
        check(vkCreateSemaphore(g.dev, &sc, nullptr, &g.semGen[i]), "semaphore");
    }
    // Shared images live in GENERAL.
    begin(g.a[0]);
    for (VkImage i : {g.in[0].img, g.in[1].img, g.out.img})
        barrier(g.a[0], i, VK_IMAGE_LAYOUT_UNDEFINED, VK_IMAGE_LAYOUT_GENERAL);
    check(vkEndCommandBuffer(g.a[0]), "end");
    VkSubmitInfo si{VK_STRUCTURE_TYPE_SUBMIT_INFO};
    si.commandBufferCount = 1; si.pCommandBuffers = &g.a[0];
    vkResetFences(g.dev, 1, &g.fence[0]);
    check(vkQueueSubmit(q, 1, &si, g.fence[0]), "submit");
    check(vkWaitForFences(g.dev, 1, &g.fence[0], VK_TRUE, 2000000000ULL), "wait");
    g.timing = vkGetDeviceProcAddr(g.dev, "vkGetPastPresentationTimingGOOGLE") != nullptr;
    g.warm = false; g.lastIn = g.lastShown = g.interval = 0;
    g.ctx = LSFG_3_1P::createContextFromImages(g.in[0].img, g.in[1].img, {g.out.img}, g.ext, g.fmt);
    g.hasCtx = true;
    g.idx = 0; g.slot = 0; g.built = true;
    g_status = "aktif";
}

uint64_t nowNs() {  // CLOCK_MONOTONIC, the clock display timing uses
    return std::chrono::duration_cast<std::chrono::nanoseconds>(std::chrono::steady_clock::now().time_since_epoch()).count();
}

// Spreads the two presents evenly: generated now, real half a game frame later.
void pace(uint64_t& genAt, uint64_t& realAt) {
    const uint64_t now = nowNs(), d = g.lastIn ? now - g.lastIn : 0;
    g.lastIn = now;
    genAt = realAt = 0;
    if (!d || d > 100000000ULL) { g.interval = g.lastShown = 0; return; }  // pause or hitch: do not hold frames
    g.interval = g.interval ? (g.interval * 7 + d) / 8 : d;
    const uint64_t half = g.interval * 47 / 100;  // slightly short so a vsync is not missed
    genAt = g.lastShown + half;
    if (genAt < now) genAt = now;
    if (genAt > now + half) genAt = now + half;   // never build up latency
    realAt = g.lastShown = genAt + half;
}

VkResult frame(PFN_vkQueuePresentKHR real, VkQueue q, const VkPresentInfoKHR* info) {
    const uint32_t i = info->pImageIndices[0];
    const unsigned s = g.slot++ % kSlots;
    if (i >= g.count || vkWaitForFences(g.dev, 1, &g.fence[s], VK_TRUE, 2000000000ULL) != VK_SUCCESS)
        return real(q, info);

    VkImage input = g.in[g.idx % 2].img;
    begin(g.a[s]);
    barrier(g.a[s], g.swap[i], VK_IMAGE_LAYOUT_PRESENT_SRC_KHR, VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL);
    barrier(g.a[s], input, VK_IMAGE_LAYOUT_UNDEFINED, VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL);
    copy(g.a[s], g.swap[i], input);
    barrier(g.a[s], g.swap[i], VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL, VK_IMAGE_LAYOUT_PRESENT_SRC_KHR);
    barrier(g.a[s], input, VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL, VK_IMAGE_LAYOUT_GENERAL);
    check(vkEndCommandBuffer(g.a[s]), "end");
    VkPipelineStageFlags stages[8];
    for (auto& x : stages) x = VK_PIPELINE_STAGE_ALL_COMMANDS_BIT;
    VkSubmitInfo sa{VK_STRUCTURE_TYPE_SUBMIT_INFO};
    sa.waitSemaphoreCount = info->waitSemaphoreCount; sa.pWaitSemaphores = info->pWaitSemaphores;
    sa.pWaitDstStageMask = stages; sa.commandBufferCount = 1; sa.pCommandBuffers = &g.a[s];
    if (vkQueueSubmit(q, 1, &sa, VK_NULL_HANDLE) != VK_SUCCESS) return real(q, info);

    // From here the game's semaphores are consumed: the real present must wait on ours.
    bool generate = false;
    uint32_t j = 0;
    try {
        LSFG_3_1P::presentContext(g.ctx, -1, {});
        const bool fresh = g.warm;
        g.warm = true;
        if (g.idx++ > 0 && fresh) {
            const VkResult r = vkAcquireNextImageKHR(g.dev, g.sc, 100000000ULL, g.acq[s], VK_NULL_HANDLE, &j);
            generate = (r == VK_SUCCESS || r == VK_SUBOPTIMAL_KHR) && j < g.count;
            if (!generate) g_skip++;
        }
    } catch (const std::exception& e) {
        g.dead = true;
        g_status = std::string("gagal: ") + e.what();
        writeStatus();
    }

    VkSubmitInfo sb{VK_STRUCTURE_TYPE_SUBMIT_INFO};
    VkSemaphore signals[2] = {g.semReal[i], generate ? g.semGen[j] : VK_NULL_HANDLE};
    sb.pSignalSemaphores = signals;
    sb.signalSemaphoreCount = generate ? 2 : 1;
    if (generate) {
        begin(g.b[s]);
        barrier(g.b[s], g.out.img, VK_IMAGE_LAYOUT_GENERAL, VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL);
        barrier(g.b[s], g.swap[j], VK_IMAGE_LAYOUT_UNDEFINED, VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL);
        copy(g.b[s], g.out.img, g.swap[j]);
        barrier(g.b[s], g.out.img, VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL, VK_IMAGE_LAYOUT_GENERAL);
        barrier(g.b[s], g.swap[j], VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL, VK_IMAGE_LAYOUT_PRESENT_SRC_KHR);
        check(vkEndCommandBuffer(g.b[s]), "end");
        sb.waitSemaphoreCount = 1; sb.pWaitSemaphores = &g.acq[s]; sb.pWaitDstStageMask = stages;
        sb.commandBufferCount = 1; sb.pCommandBuffers = &g.b[s];
    }
    vkResetFences(g.dev, 1, &g.fence[s]);
    VkPresentInfoKHR out = *info;
    if (vkQueueSubmit(q, 1, &sb, g.fence[s]) != VK_SUCCESS) {
        g.dead = true;
        g_status = "gagal submit";
        out.waitSemaphoreCount = 0;
        return real(q, &out);
    }
    uint64_t genAt = 0, realAt = 0;
    if (g.timing) pace(genAt, realAt);
    VkPresentTimeGOOGLE when{};
    VkPresentTimesInfoGOOGLE times{VK_STRUCTURE_TYPE_PRESENT_TIMES_INFO_GOOGLE};
    times.swapchainCount = 1; times.pTimes = &when;
    if (generate) {
        VkPresentInfoKHR p{VK_STRUCTURE_TYPE_PRESENT_INFO_KHR};
        p.waitSemaphoreCount = 1; p.pWaitSemaphores = &g.semGen[j];
        p.swapchainCount = 1; p.pSwapchains = &g.sc; p.pImageIndices = &j;
        if (genAt) { when = {++g.presentId, genAt}; p.pNext = &times; }
        const VkResult r = real(q, &p);
        if (r == VK_SUCCESS || r == VK_SUBOPTIMAL_KHR) {
            if (++g_gen == 300) std::remove((g_dir + "/faz_fg.try").c_str());
        }
    }
    out.waitSemaphoreCount = 1; out.pWaitSemaphores = &g.semReal[i];
    bool gameTimes = false;
    for (auto* n = static_cast<const VkBaseInStructure*>(out.pNext); n; n = n->pNext)
        gameTimes = gameTimes || n->sType == VK_STRUCTURE_TYPE_PRESENT_TIMES_INFO_GOOGLE;
    if (generate && realAt && !gameTimes) {
        when = {++g.presentId, realAt};
        times.pNext = out.pNext; out.pNext = &times;
    }
    return real(q, &out);
}
}

extern "C" void fazFgInit(const char* dir, char* msg, size_t n) {
    static bool started = false;
    if (started) return;
    started = true;
    g_dir = dir;
    std::thread(load, g_dir + "/Lossless.dll", msg, n).detach();
}

extern "C" VkResult fazFgCreateSwapchain(PFN_vkCreateSwapchainKHR real, VkInstance inst, VkPhysicalDevice pd,
        VkDevice dev, const VkSwapchainCreateInfoKHR* ci, const VkAllocationCallbacks* a, VkSwapchainKHR* out) {
    std::lock_guard<std::mutex> lk(g_mu);
    teardown();
    g.sc = VK_NULL_HANDLE; g.dead = false;
    if (!ci || g_dir.empty() || crashed() || !exists("/Lossless.dll") || !inst || !pd || ci->imageFormat != VK_FORMAT_R8G8B8A8_UNORM)
        return real(dev, ci, a, out);
    VkSwapchainCreateInfoKHR m = *ci;
    m.minImageCount += 2;  // room for the generated frame
    m.imageUsage |= VK_IMAGE_USAGE_TRANSFER_SRC_BIT | VK_IMAGE_USAGE_TRANSFER_DST_BIT;
    m.presentMode = VK_PRESENT_MODE_FIFO_KHR;  // IMMEDIATE would drop the generated frame
    VkResult r = real(dev, &m, a, out);
    if (r != VK_SUCCESS) return real(dev, ci, a, out);
    g.inst = inst; g.pd = pd; g.dev = dev; g.sc = *out; g.ext = m.imageExtent; g.fmt = m.imageFormat;
    return r;
}

extern "C" VkResult fazFgPresent(PFN_vkQueuePresentKHR real, VkQueue q, const VkPresentInfoKHR* info) {
    std::lock_guard<std::mutex> lk(g_mu);
    if (!g_dir.empty() && g_presents % 15 == 0) {
        const bool on = exists("/faz_fg.on") && !crashed();
        if (g_on && !on) std::remove((g_dir + "/faz_fg.try").c_str());  // switched off, not a crash
        g_on = on;
        if (on && !g.sc) g_status = "perlu buka ulang game";
    }
    if (!g_dir.empty() && g_presents++ % 60 == 0) writeStatus();
    if (!g_on) { g.warm = false; g.lastIn = 0; return real(q, info); }  // off: no GPU work at all
    if (!g.sc || g.dead || !g_ready.load() || info->swapchainCount != 1 || info->pSwapchains[0] != g.sc ||
        info->waitSemaphoreCount > 8)
        return real(q, info);
    try {
        if (!g.built) build(q);
        return frame(real, q, info);
    } catch (const std::exception& e) {
        g.dead = true;
        g_status = std::string("gagal: ") + e.what();
    } catch (...) {
        g.dead = true;
        g_status = "gagal";
    }
    std::remove((g_dir + "/faz_fg.try").c_str());  // handled error, not a crash
    writeStatus();
    return real(q, info);
}
