# FazTrainer (GPL-3.0-only, 2026-12-22): probe whether vkQueuePresentKHR can be intercepted (step 1 of sharpen/bloom).
p='work/libd4ext_faz.cpp'
s=open(p,encoding='utf-8').read()
def rep(a,b):
    global s
    assert s.count(a)==1,'anchor tidak cocok: '+a
    s=s.replace(a,b)
rep('static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateSwapchainKHR(', r'''static std::atomic<int> g_fazFmt{0}, g_fazUsage{0};
static PFN_vkQueuePresentKHR g_fazPresent = nullptr;
static VKAPI_ATTR VkResult VKAPI_CALL fazPresent(VkQueue q, const VkPresentInfoKHR* info) {
    static std::atomic<unsigned> count{0};
    const unsigned n = ++count;
    if (n % 60U == 1U) {
        char path[256];
        std::snprintf(path, sizeof(path), "/data/data/%s/files/faz_vk.txt", getAppPackageName());
        if (FILE* f = std::fopen(path, "w")) {
            std::fprintf(f, "present=%u format=%d usage=0x%x", n, g_fazFmt.load(), g_fazUsage.load());
            std::fclose(f);
        }
    }
    return g_fazPresent(q, info);
}

static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateSwapchainKHR(''')
rep('    const uint32_t extW = pCreateInfo->imageExtent.width;\n','''    g_fazFmt.store(static_cast<int>(pCreateInfo->imageFormat));
    g_fazUsage.store(static_cast<int>(pCreateInfo->imageUsage));
    const uint32_t extW = pCreateInfo->imageExtent.width;
''')
rep('    if (pName) {\n        if (g_origVkCreateSwapchainKHR &&','''    if (pName) {
        if (std::strcmp(pName, "vkQueuePresentKHR") == 0) {
            auto real = reinterpret_cast<PFN_vkQueuePresentKHR>(g_origVkGetDevProcAddr(device, pName));
            if (real) {
                g_fazPresent = real;
                return reinterpret_cast<PFN_vkVoidFunction>(&fazPresent);
            }
        }
        if (g_origVkCreateSwapchainKHR &&''')
# keep vkGetDeviceProcAddr hooked after device creation
rep('''        if (g_origVkGetDevProcAddr) {
            patchRelroSlot(base + OFF_GOT_VK_GET_DEV_PROC_ADDR, reinterpret_cast<uintptr_t>(g_origVkGetDevProcAddr), nullptr);
        }
''','')
# The game imports vkQueuePresentKHR directly: patch its GOT slot (0x1E8 below vkCreateSwapchainKHR in both game builds).
rep('static void fazFrame(int frame) {', 'static void fazHookPresent();\nstatic void fazFrame(int frame) {')
rep('    if (frame == prev) return;\n', '    fazHookPresent();\n    if (frame == prev) return;\n')
rep('static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateSwapchainKHR(\n        VkDevice device,', r'''static void fazHookPresent() {
    static bool done = false;
    if (done) return;
    const uintptr_t base = g_gtavBase.load(std::memory_order_acquire);
    if (!base) return;
    done = true;
    const uintptr_t slot = base + OFF_GOT_VK_CREATE_SWAPCHAIN - 0x1E8;
    g_fazPresent = reinterpret_cast<PFN_vkQueuePresentKHR>(*reinterpret_cast<const uintptr_t*>(slot));
    const bool ok = g_fazPresent && patchRelroSlot(slot, reinterpret_cast<uintptr_t>(&fazPresent), nullptr);
    char path[256];
    std::snprintf(path, sizeof(path), "/data/data/%s/files/faz_vk.txt", getAppPackageName());
    if (FILE* f = std::fopen(path, "w")) {
        std::fprintf(f, "slot=%d, menunggu present", ok ? 1 : 0);
        std::fclose(f);
    }
}

static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateSwapchainKHR(
        VkDevice device,''')
open(p,'w',encoding='utf-8').write(s)
print('Probe Vulkan siap')
