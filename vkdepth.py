# FazTrainer (GPL-3.0-only, 2026-12-22): probe the game's depth buffers. Run after vkfx.py.
p='work/libd4ext_faz.cpp'
s=open(p,encoding='utf-8').read()
def rep(a,b):
    global s
    assert s.count(a)==1,'anchor tidak cocok: '+a
    s=s.replace(a,b)
rep('static VKAPI_ATTR VkResult VKAPI_CALL fazPresent(', r'''struct FazDepth { uint32_t w, h, fmt, samples, usage, n; };
static FazDepth g_dep[3] = {};
static std::atomic<int> g_depStore{0}, g_depDiscard{0};
static std::mutex g_depMu;
static PFN_vkCreateImage g_fazImage = nullptr;
static PFN_vkCreateRenderPass g_fazPass = nullptr;
static bool fazIsDepth(VkFormat f) { return f >= VK_FORMAT_D16_UNORM && f <= VK_FORMAT_D32_SFLOAT_S8_UINT && f != VK_FORMAT_S8_UINT; }

static VKAPI_ATTR VkResult VKAPI_CALL fazCreateImage(VkDevice d, const VkImageCreateInfo* ci, const VkAllocationCallbacks* a, VkImage* out) {
    if (ci && fazIsDepth(ci->format) && ci->extent.width >= 640) {
        const FazDepth x{ci->extent.width, ci->extent.height, static_cast<uint32_t>(ci->format),
                         static_cast<uint32_t>(ci->samples), static_cast<uint32_t>(ci->usage), 1};
        std::lock_guard<std::mutex> lk(g_depMu);
        for (auto& e : g_dep) {
            if (e.n && e.w == x.w && e.h == x.h && e.fmt == x.fmt && e.samples == x.samples && e.usage == x.usage) { e.n++; break; }
            if (!e.n) { e = x; break; }
        }
    }
    const VkResult res = g_fazImage(d, ci, a, out);
    if (res == VK_SUCCESS && ci && ci->format == VK_FORMAT_D32_SFLOAT_S8_UINT && ci->extent.width >= 1000 &&
        ci->samples == VK_SAMPLE_COUNT_1_BIT && (ci->usage & VK_IMAGE_USAGE_SAMPLED_BIT)) {
        std::lock_guard<std::mutex> lk(g_depListMu);
        const int n = g_depCount.load();
        if (n < 8) { g_depList[n] = *out; g_depCount.store(n + 1); }
    }
    return res;
}

static PFN_vkDestroyImage g_fazKill = nullptr;
static VKAPI_ATTR void VKAPI_CALL fazDestroyImage(VkDevice d, VkImage img, const VkAllocationCallbacks* a) {
    {
        std::lock_guard<std::mutex> lk(g_depListMu);
        int n = g_depCount.load();
        for (int i = 0; i < n; i++)
            if (g_depList[i] == img) {
                for (int k = i; k + 1 < n; k++) g_depList[k] = g_depList[k + 1];
                g_depCount.store(n - 1);
                g_fxDirty.store(true);
                break;
            }
    }
    g_fazKill(d, img, a);
}

static VKAPI_ATTR VkResult VKAPI_CALL fazCreatePass(VkDevice d, const VkRenderPassCreateInfo* ci, const VkAllocationCallbacks* a, VkRenderPass* out) {
    for (uint32_t i = 0; ci && i < ci->attachmentCount; i++) {
        if (!fazIsDepth(ci->pAttachments[i].format)) continue;
        if (ci->pAttachments[i].format == VK_FORMAT_D32_SFLOAT_S8_UINT) g_depLayout.store(ci->pAttachments[i].finalLayout);
        if (ci->pAttachments[i].storeOp == VK_ATTACHMENT_STORE_OP_STORE) ++g_depStore; else ++g_depDiscard;
    }
    return g_fazPass(d, ci, a, out);
}

static void fazHookDepth() {
    static bool done = false;
    const uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (done || !base) return;
    done = true;
    const uintptr_t image = base + OFF_GOT_VK_CREATE_SWAPCHAIN - 0x1B8, pass = base + OFF_GOT_VK_CREATE_SWAPCHAIN + 0xA0;
    g_fazImage = reinterpret_cast<PFN_vkCreateImage>(*reinterpret_cast<const uintptr_t*>(image));
    g_fazPass = reinterpret_cast<PFN_vkCreateRenderPass>(*reinterpret_cast<const uintptr_t*>(pass));
    const uintptr_t kill = base + OFF_GOT_VK_CREATE_SWAPCHAIN + 0x50;
    g_fazKill = reinterpret_cast<PFN_vkDestroyImage>(*reinterpret_cast<const uintptr_t*>(kill));
    if (g_fazKill) patchRelroSlot(kill, reinterpret_cast<uintptr_t>(&fazDestroyImage), nullptr);
    if (g_fazImage) patchRelroSlot(image, reinterpret_cast<uintptr_t>(&fazCreateImage), nullptr);
    if (g_fazPass) patchRelroSlot(pass, reinterpret_cast<uintptr_t>(&fazCreatePass), nullptr);
}

static VKAPI_ATTR VkResult VKAPI_CALL fazPresent(''')
rep('std::fprintf(f, "present=%u fx=%d", n, g_fxState.load());','''std::fprintf(f, "fx=%d D: store=%d buang=%d", g_fxState.load(), g_depStore.load(), g_depDiscard.load());
            std::lock_guard<std::mutex> lk(g_depMu);
            for (const auto& e : g_dep)
                if (e.n) std::fprintf(f, " | %ux%u f%u s%u u%x n%u", e.w, e.h, e.fmt, e.samples, e.usage, e.n);''')
rep('    g_fxDev = device;','    fazHookDepth();\n    g_fxDev = device;')
open(p,'w',encoding='utf-8').write(s)
print('Probe kedalaman siap')
