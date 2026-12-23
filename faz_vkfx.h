// SPDX-License-Identifier: GPL-3.0-only. FazTrainer, 2026-12-22: sharpen + bloom compute pass before present.
static const uint32_t kFazSpv[] =
#include "faz_enb_spv.inc"
;
static VkDevice g_fxDev = VK_NULL_HANDLE;
static uint32_t g_fxW = 0, g_fxH = 0;
static std::atomic<bool> g_fxDirty{true};
static std::atomic<int> g_fxState{0};  // 0 off, 1 running, <0 failed step

static VkImage g_depList[8] = {};
static std::mutex g_depListMu;
static std::atomic<int> g_depLayout{VK_IMAGE_LAYOUT_DEPTH_STENCIL_ATTACHMENT_OPTIMAL}, g_depCount{0};

#define FX_FNS(X) X(CreateSampler) X(DestroySampler) X(DeviceWaitIdle) X(GetSwapchainImagesKHR) X(CreateImage) X(GetImageMemoryRequirements) X(AllocateMemory) \
 X(BindImageMemory) X(CreateImageView) X(CreateDescriptorSetLayout) X(CreatePipelineLayout) X(CreateShaderModule) X(DestroyShaderModule) \
 X(CreateComputePipelines) X(CreateDescriptorPool) X(AllocateDescriptorSets) X(UpdateDescriptorSets) X(CreateCommandPool) \
 X(AllocateCommandBuffers) X(CreateFence) X(CreateSemaphore) X(WaitForFences) X(ResetFences) X(BeginCommandBuffer) \
 X(EndCommandBuffer) X(CmdPipelineBarrier) X(CmdCopyImage) X(CmdBindPipeline) X(CmdBindDescriptorSets) X(CmdPushConstants) \
 X(CmdDispatch) X(QueueSubmit) X(DestroyImage) X(DestroyImageView) X(FreeMemory) X(DestroyFence) X(DestroySemaphore) \
 X(DestroyCommandPool) X(DestroyDescriptorPool) X(DestroyPipeline) X(DestroyPipelineLayout) X(DestroyDescriptorSetLayout)
#define FX_DECL(n) static PFN_vk##n fx##n = nullptr;
FX_FNS(FX_DECL)

struct FazFx {
    VkImage depth; VkImageView depthView; VkSampler sampler;
    VkDevice dev; uint32_t count; VkImage swap[8], img[2]; VkDeviceMemory mem[2]; VkImageView view[2];
    VkDescriptorSetLayout dsl; VkPipelineLayout layout; VkPipeline pipe; VkDescriptorPool dpool; VkDescriptorSet set;
    VkCommandPool cpool; VkCommandBuffer cmd[8]; VkFence fence[8]; VkSemaphore sem[8];
};
static FazFx g_fx{};

static void fazFxDestroy() {
    FazFx& f = g_fx;
    if (!f.dev) return;
    fxDeviceWaitIdle(f.dev);
    for (int i = 0; i < 8; i++) {
        if (f.fence[i]) fxDestroyFence(f.dev, f.fence[i], nullptr);
        if (f.sem[i]) fxDestroySemaphore(f.dev, f.sem[i], nullptr);
    }
    if (f.cpool) fxDestroyCommandPool(f.dev, f.cpool, nullptr);
    if (f.dpool) fxDestroyDescriptorPool(f.dev, f.dpool, nullptr);
    if (f.pipe) fxDestroyPipeline(f.dev, f.pipe, nullptr);
    if (f.layout) fxDestroyPipelineLayout(f.dev, f.layout, nullptr);
    if (f.dsl) fxDestroyDescriptorSetLayout(f.dev, f.dsl, nullptr);
    for (int i = 0; i < 2; i++) {
        if (f.view[i]) fxDestroyImageView(f.dev, f.view[i], nullptr);
        if (f.img[i]) fxDestroyImage(f.dev, f.img[i], nullptr);
        if (f.mem[i]) fxFreeMemory(f.dev, f.mem[i], nullptr);
    }
    if (f.depthView) fxDestroyImageView(f.dev, f.depthView, nullptr);
    if (f.sampler) fxDestroySampler(f.dev, f.sampler, nullptr);
    f = FazFx{};
}

#define FX_TRY(step, call) if ((call) != VK_SUCCESS) return step;
static int fazFxCreate(VkSwapchainKHR sc, VkImage depth) {
#define FX_LOAD(n) fx##n = reinterpret_cast<PFN_vk##n>(g_origVkGetDevProcAddr(g_fxDev, "vk" #n)); if (!fx##n) return -1;
    if (!g_origVkGetDevProcAddr || !g_fxDev) return -1;
    FX_FNS(FX_LOAD)
    fazFxDestroy();
    FazFx& f = g_fx; f.dev = g_fxDev; f.count = 8; f.depth = depth;
    VkImageViewCreateInfo dv{VK_STRUCTURE_TYPE_IMAGE_VIEW_CREATE_INFO};
    dv.image = depth; dv.viewType = VK_IMAGE_VIEW_TYPE_2D; dv.format = VK_FORMAT_D32_SFLOAT_S8_UINT;
    dv.subresourceRange = {VK_IMAGE_ASPECT_DEPTH_BIT, 0, 1, 0, 1};
    FX_TRY(-13, fxCreateImageView(f.dev, &dv, nullptr, &f.depthView))
    VkSamplerCreateInfo sa{VK_STRUCTURE_TYPE_SAMPLER_CREATE_INFO};
    sa.addressModeU = sa.addressModeV = sa.addressModeW = VK_SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE;
    FX_TRY(-13, fxCreateSampler(f.dev, &sa, nullptr, &f.sampler))
    FX_TRY(-2, fxGetSwapchainImagesKHR(f.dev, sc, &f.count, f.swap))
    for (int i = 0; i < 2; i++) {
        VkImageCreateInfo ic{VK_STRUCTURE_TYPE_IMAGE_CREATE_INFO};
        ic.imageType = VK_IMAGE_TYPE_2D; ic.format = VK_FORMAT_R8G8B8A8_UNORM; ic.extent = {g_fxW, g_fxH, 1};
        ic.mipLevels = 1; ic.arrayLayers = 1; ic.samples = VK_SAMPLE_COUNT_1_BIT;
        ic.usage = VK_IMAGE_USAGE_STORAGE_BIT | VK_IMAGE_USAGE_TRANSFER_SRC_BIT | VK_IMAGE_USAGE_TRANSFER_DST_BIT;
        FX_TRY(-3, fxCreateImage(f.dev, &ic, nullptr, &f.img[i]))
        VkMemoryRequirements mr; fxGetImageMemoryRequirements(f.dev, f.img[i], &mr);
        VkMemoryAllocateInfo ma{VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO};
        ma.allocationSize = mr.size; ma.memoryTypeIndex = __builtin_ctz(mr.memoryTypeBits);
        FX_TRY(-4, fxAllocateMemory(f.dev, &ma, nullptr, &f.mem[i]))
        FX_TRY(-4, fxBindImageMemory(f.dev, f.img[i], f.mem[i], 0))
        VkImageViewCreateInfo vc{VK_STRUCTURE_TYPE_IMAGE_VIEW_CREATE_INFO};
        vc.image = f.img[i]; vc.viewType = VK_IMAGE_VIEW_TYPE_2D; vc.format = ic.format;
        vc.subresourceRange = {VK_IMAGE_ASPECT_COLOR_BIT, 0, 1, 0, 1};
        FX_TRY(-5, fxCreateImageView(f.dev, &vc, nullptr, &f.view[i]))
    }
    VkDescriptorSetLayoutBinding b[3] = {{0, VK_DESCRIPTOR_TYPE_STORAGE_IMAGE, 1, VK_SHADER_STAGE_COMPUTE_BIT, nullptr},
                                         {1, VK_DESCRIPTOR_TYPE_STORAGE_IMAGE, 1, VK_SHADER_STAGE_COMPUTE_BIT, nullptr},
                                         {2, VK_DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER, 1, VK_SHADER_STAGE_COMPUTE_BIT, nullptr}};
    VkDescriptorSetLayoutCreateInfo dl{VK_STRUCTURE_TYPE_DESCRIPTOR_SET_LAYOUT_CREATE_INFO};
    dl.bindingCount = 3; dl.pBindings = b;
    FX_TRY(-6, fxCreateDescriptorSetLayout(f.dev, &dl, nullptr, &f.dsl))
    VkPushConstantRange pr{VK_SHADER_STAGE_COMPUTE_BIT, 0, sizeof(float) * 12};
    VkPipelineLayoutCreateInfo pl{VK_STRUCTURE_TYPE_PIPELINE_LAYOUT_CREATE_INFO};
    pl.setLayoutCount = 1; pl.pSetLayouts = &f.dsl; pl.pushConstantRangeCount = 1; pl.pPushConstantRanges = &pr;
    FX_TRY(-6, fxCreatePipelineLayout(f.dev, &pl, nullptr, &f.layout))
    VkShaderModuleCreateInfo sm{VK_STRUCTURE_TYPE_SHADER_MODULE_CREATE_INFO};
    sm.codeSize = sizeof(kFazSpv); sm.pCode = kFazSpv;
    VkShaderModule mod = VK_NULL_HANDLE;
    FX_TRY(-7, fxCreateShaderModule(f.dev, &sm, nullptr, &mod))
    VkComputePipelineCreateInfo cp{VK_STRUCTURE_TYPE_COMPUTE_PIPELINE_CREATE_INFO};
    cp.stage.sType = VK_STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_CREATE_INFO;
    cp.stage.stage = VK_SHADER_STAGE_COMPUTE_BIT; cp.stage.module = mod; cp.stage.pName = "main"; cp.layout = f.layout;
    FX_TRY(-8, fxCreateComputePipelines(f.dev, VK_NULL_HANDLE, 1, &cp, nullptr, &f.pipe))
    fxDestroyShaderModule(f.dev, mod, nullptr);
    VkDescriptorPoolSize ps[2] = {{VK_DESCRIPTOR_TYPE_STORAGE_IMAGE, 2}, {VK_DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER, 1}};
    VkDescriptorPoolCreateInfo dp{VK_STRUCTURE_TYPE_DESCRIPTOR_POOL_CREATE_INFO};
    dp.maxSets = 1; dp.poolSizeCount = 2; dp.pPoolSizes = ps;
    FX_TRY(-9, fxCreateDescriptorPool(f.dev, &dp, nullptr, &f.dpool))
    VkDescriptorSetAllocateInfo da{VK_STRUCTURE_TYPE_DESCRIPTOR_SET_ALLOCATE_INFO};
    da.descriptorPool = f.dpool; da.descriptorSetCount = 1; da.pSetLayouts = &f.dsl;
    FX_TRY(-9, fxAllocateDescriptorSets(f.dev, &da, &f.set))
    for (uint32_t i = 0; i < 2; i++) {
        VkDescriptorImageInfo ii{VK_NULL_HANDLE, f.view[i], VK_IMAGE_LAYOUT_GENERAL};
        VkWriteDescriptorSet w{VK_STRUCTURE_TYPE_WRITE_DESCRIPTOR_SET};
        w.dstSet = f.set; w.dstBinding = i; w.descriptorCount = 1; w.descriptorType = VK_DESCRIPTOR_TYPE_STORAGE_IMAGE; w.pImageInfo = &ii;
        fxUpdateDescriptorSets(f.dev, 1, &w, 0, nullptr);
    }
    VkDescriptorImageInfo di{f.sampler, f.depthView, VK_IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL};
    VkWriteDescriptorSet dw{VK_STRUCTURE_TYPE_WRITE_DESCRIPTOR_SET};
    dw.dstSet = f.set; dw.dstBinding = 2; dw.descriptorCount = 1; dw.descriptorType = VK_DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER; dw.pImageInfo = &di;
    fxUpdateDescriptorSets(f.dev, 1, &dw, 0, nullptr);
    VkCommandPoolCreateInfo pc{VK_STRUCTURE_TYPE_COMMAND_POOL_CREATE_INFO};
    pc.flags = VK_COMMAND_POOL_CREATE_RESET_COMMAND_BUFFER_BIT; pc.queueFamilyIndex = 0;  // Adreno: graphics+compute
    FX_TRY(-10, fxCreateCommandPool(f.dev, &pc, nullptr, &f.cpool))
    VkCommandBufferAllocateInfo ca{VK_STRUCTURE_TYPE_COMMAND_BUFFER_ALLOCATE_INFO};
    ca.commandPool = f.cpool; ca.level = VK_COMMAND_BUFFER_LEVEL_PRIMARY; ca.commandBufferCount = f.count;
    FX_TRY(-10, fxAllocateCommandBuffers(f.dev, &ca, f.cmd))
    for (uint32_t i = 0; i < f.count; i++) {
        VkFenceCreateInfo fc{VK_STRUCTURE_TYPE_FENCE_CREATE_INFO}; fc.flags = VK_FENCE_CREATE_SIGNALED_BIT;
        VkSemaphoreCreateInfo sc2{VK_STRUCTURE_TYPE_SEMAPHORE_CREATE_INFO};
        FX_TRY(-11, fxCreateFence(f.dev, &fc, nullptr, &f.fence[i]))
        FX_TRY(-11, fxCreateSemaphore(f.dev, &sc2, nullptr, &f.sem[i]))
    }
    return 1;
}

static void fazFxBarrier(VkCommandBuffer c, VkImage img, VkImageLayout from, VkImageLayout to, VkImageAspectFlags aspect = VK_IMAGE_ASPECT_COLOR_BIT) {
    VkImageMemoryBarrier m{VK_STRUCTURE_TYPE_IMAGE_MEMORY_BARRIER};
    m.srcAccessMask = VK_ACCESS_MEMORY_WRITE_BIT; m.dstAccessMask = VK_ACCESS_MEMORY_READ_BIT | VK_ACCESS_MEMORY_WRITE_BIT;
    m.oldLayout = from; m.newLayout = to; m.image = img;
    m.srcQueueFamilyIndex = m.dstQueueFamilyIndex = VK_QUEUE_FAMILY_IGNORED;
    m.subresourceRange = {aspect, 0, 1, 0, 1};
    fxCmdPipelineBarrier(c, VK_PIPELINE_STAGE_ALL_COMMANDS_BIT, VK_PIPELINE_STAGE_ALL_COMMANDS_BIT, 0, 0, nullptr, 0, nullptr, 1, &m);
}

// Weather comes from game memory (offsets exist for 1.61.1 only; otherwise SSR stays off).
static constexpr uint32_t fazJoaat(const char* s) {
    uint32_t h = 0;
    for (; *s; ++s) {
        h += static_cast<uint32_t>(*s >= 'A' && *s <= 'Z' ? *s + 32 : *s);
        h += h << 10; h ^= h >> 6;
    }
    h += h << 3; h ^= h >> 11; h += h << 15;
    return h;
}
static bool fazIsRaining() {
    const uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base || !OFF_WEATHER_TYPES || !OFF_WEATHER_CURR || !OFF_WEATHER_NEXT) return false;
    const uint32_t count = *reinterpret_cast<const uint32_t*>(base + OFF_WEATHER_TYPES);
    auto wet = [&](uintptr_t slot) {
        const int32_t i = *reinterpret_cast<const int32_t*>(base + slot);
        if (i < 0 || static_cast<uint32_t>(i) >= count || i >= 32) return false;
        const uint32_t w = *reinterpret_cast<const uint32_t*>(base + OFF_WEATHER_TYPES + static_cast<uintptr_t>(i) * 0xc4 + 4);
        return w == fazJoaat("RAIN") || w == fazJoaat("THUNDER") || w == fazJoaat("CLEARING");
    };
    return wet(OFF_WEATHER_CURR) && wet(OFF_WEATHER_NEXT);
}

static VkResult fazFxPresent(VkQueue q, const VkPresentInfoKHR* info) {
    static float push[12] = {0};
    static int source = 0;
    static bool active = false;
    static bool raining = false;
    static unsigned tick = 0;
    static VkSwapchainKHR current = VK_NULL_HANDLE;
    if (tick++ % 30U == 0U) {
        char path[256];
        std::snprintf(path, sizeof(path), "/data/data/%s/files/faz_enb.cfg", getAppPackageName());
        int v[19] = {0};
        if (FILE* f = std::fopen(path, "r")) {
            for (int i = 0; i < 19 && std::fscanf(f, "%d", &v[i]) == 1; i++) {}
            std::fclose(f);
        }
        active = false;
        for (int k = 0; k < 10; k++) {
            push[k] = v[0] == 1 ? v[7 + k] / 100.0f : 0.0f;
            if (push[k] != 0.0f) active = true;
        }
        push[10] = v[0] == 1 ? v[18] / 100.0f : 0.0f;
        if (push[10] != 0.0f) active = true;
        source = v[17];
        raining = fazIsRaining();
    }
    if (!active || (g_fxState.load() < 0 && !g_fxDirty.load()) || info->swapchainCount != 1 ||
        info->waitSemaphoreCount > 8 || g_fazFmt.load() != VK_FORMAT_R8G8B8A8_UNORM) return g_fazPresent(q, info);
    VkImage depth = VK_NULL_HANDLE;
    {
        std::lock_guard<std::mutex> lk(g_depListMu);
        const int n = g_depCount.load();
        if (n > 0) depth = g_depList[(source < 0 ? 0 : source) % n];
    }
    if (depth == VK_NULL_HANDLE) return g_fazPresent(q, info);
    if (g_fxDirty.exchange(false) || current != info->pSwapchains[0] || g_fx.depth != depth) {
        current = info->pSwapchains[0];
        g_fxState.store(fazFxCreate(current, depth));
        if (g_fxState.load() != 1) return g_fazPresent(q, info);
    }
    FazFx& f = g_fx;
    const uint32_t i = info->pImageIndices[0];
    if (i >= f.count || fxWaitForFences(f.dev, 1, &f.fence[i], VK_TRUE, 100000000ULL) != VK_SUCCESS) return g_fazPresent(q, info);
    VkCommandBuffer c = f.cmd[i];
    VkCommandBufferBeginInfo bi{VK_STRUCTURE_TYPE_COMMAND_BUFFER_BEGIN_INFO};
    fxBeginCommandBuffer(c, &bi);
    VkImageCopy cp{};
    cp.srcSubresource = cp.dstSubresource = {VK_IMAGE_ASPECT_COLOR_BIT, 0, 0, 1};
    cp.extent = {g_fxW, g_fxH, 1};
    fazFxBarrier(c, f.swap[i], VK_IMAGE_LAYOUT_PRESENT_SRC_KHR, VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL);
    fazFxBarrier(c, f.img[0], VK_IMAGE_LAYOUT_UNDEFINED, VK_IMAGE_LAYOUT_GENERAL);
    fazFxBarrier(c, f.img[1], VK_IMAGE_LAYOUT_UNDEFINED, VK_IMAGE_LAYOUT_GENERAL);
    fxCmdCopyImage(c, f.swap[i], VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL, f.img[0], VK_IMAGE_LAYOUT_GENERAL, 1, &cp);
    fazFxBarrier(c, f.img[0], VK_IMAGE_LAYOUT_GENERAL, VK_IMAGE_LAYOUT_GENERAL);
    const VkImageLayout dl = static_cast<VkImageLayout>(g_depLayout.load());
    const VkImageAspectFlags ds = VK_IMAGE_ASPECT_DEPTH_BIT | VK_IMAGE_ASPECT_STENCIL_BIT;
    fazFxBarrier(c, f.depth, dl, VK_IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL, ds);
    fxCmdBindPipeline(c, VK_PIPELINE_BIND_POINT_COMPUTE, f.pipe);
    fxCmdBindDescriptorSets(c, VK_PIPELINE_BIND_POINT_COMPUTE, f.layout, 0, 1, &f.set, 0, nullptr);
    for (int stage = 0; stage < 2; stage++) {  // 0: raw occlusion, 1: blur + colour
        if (stage == 0 && push[7] <= 0.0f) continue;
        push[11] = static_cast<float>(stage + (stage == 1 && raining ? 1 : 0));  // 2 = colour pass in rain
        fxCmdPushConstants(c, f.layout, VK_SHADER_STAGE_COMPUTE_BIT, 0, sizeof(push), push);
        fxCmdDispatch(c, (g_fxW + 7) / 8, (g_fxH + 7) / 8, 1);
        if (stage == 0) fazFxBarrier(c, f.img[0], VK_IMAGE_LAYOUT_GENERAL, VK_IMAGE_LAYOUT_GENERAL);
    }
    fazFxBarrier(c, f.depth, VK_IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL, dl, ds);
    fazFxBarrier(c, f.img[1], VK_IMAGE_LAYOUT_GENERAL, VK_IMAGE_LAYOUT_GENERAL);
    fazFxBarrier(c, f.swap[i], VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL, VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL);
    fxCmdCopyImage(c, f.img[1], VK_IMAGE_LAYOUT_GENERAL, f.swap[i], VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL, 1, &cp);
    fazFxBarrier(c, f.swap[i], VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL, VK_IMAGE_LAYOUT_PRESENT_SRC_KHR);
    fxEndCommandBuffer(c);
    VkPipelineStageFlags stages[8];
    for (auto& s : stages) s = VK_PIPELINE_STAGE_ALL_COMMANDS_BIT;
    VkSubmitInfo si{VK_STRUCTURE_TYPE_SUBMIT_INFO};
    si.waitSemaphoreCount = info->waitSemaphoreCount; si.pWaitSemaphores = info->pWaitSemaphores; si.pWaitDstStageMask = stages;
    si.commandBufferCount = 1; si.pCommandBuffers = &c; si.signalSemaphoreCount = 1; si.pSignalSemaphores = &f.sem[i];
    fxResetFences(f.dev, 1, &f.fence[i]);
    if (fxQueueSubmit(q, 1, &si, f.fence[i]) != VK_SUCCESS) { g_fxState.store(-12); return g_fazPresent(q, info); }
    VkPresentInfoKHR out = *info;
    out.waitSemaphoreCount = 1; out.pWaitSemaphores = &f.sem[i];
    return g_fazPresent(q, &out);
}
