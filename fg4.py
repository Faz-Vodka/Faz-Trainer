# FazTrainer (GPL-3.0-only, 2026-12-23): framegen step 3. Run after fg2.py.
p='work/libd4ext_faz.cpp'
s=open(p,encoding='utf-8').read()
def rep(a,b,n=1):
    global s
    assert s.count(a)==n,'anchor tidak cocok (%d): %s'%(s.count(a),a)
    s=s.replace(a,b)

a='extern "C" void fazFgShaders(const char* path, char* msg, size_t n);\n'
rep(a,'''extern "C" void fazFgInit(const char* dir, char* msg, size_t n);
extern "C" VkResult fazFgCreateSwapchain(PFN_vkCreateSwapchainKHR, VkInstance, VkPhysicalDevice, VkDevice,
        const VkSwapchainCreateInfoKHR*, const VkAllocationCallbacks*, VkSwapchainKHR*);
extern "C" VkResult fazFgPresent(PFN_vkQueuePresentKHR, VkQueue, const VkPresentInfoKHR*);
static VkInstance g_fazInst = VK_NULL_HANDLE;
''')
rep('''    char dll[256];
    std::snprintf(dll, sizeof(dll), "/data/data/%s/files/Lossless.dll", getAppPackageName());
    fazFgShaders(dll, g_fazFgDll, sizeof(g_fazFgDll));
''','''    char dir[256];
    std::snprintf(dir, sizeof(dir), "/data/data/%s/files", getAppPackageName());
    fazFgInit(dir, g_fazFgDll, sizeof(g_fazFgDll));
''')

# Remember the instance.
a='    }\n    return res;\n}\n\nstatic VKAPI_ATTR void VKAPI_CALL hookedVkGetPhysicalDeviceProperties('
rep(a,a.replace('    return res;\n','    if (res == VK_SUCCESS && pInstance) g_fazInst = *pInstance;\n    return res;\n'))

# Storage image features the translated shaders rely on.
a='    VkDeviceCreateInfo mod = *ci;\n'
rep(a,a+'''    VkPhysicalDeviceFeatures core{};
    VkPhysicalDeviceFeatures* target = nullptr;
    for (auto* n = static_cast<const VkBaseInStructure*>(ci->pNext); n; n = n->pNext)
        if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2)
            target = &reinterpret_cast<VkPhysicalDeviceFeatures2*>(const_cast<VkBaseInStructure*>(n))->features;
    if (!target) {
        if (ci->pEnabledFeatures) core = *ci->pEnabledFeatures;
        mod.pEnabledFeatures = &core;
        target = &core;
    }
    if (q.features.shaderStorageImageExtendedFormats) target->shaderStorageImageExtendedFormats = VK_TRUE;
    if (q.features.shaderStorageImageReadWithoutFormat) target->shaderStorageImageReadWithoutFormat = VK_TRUE;
    if (q.features.shaderStorageImageWriteWithoutFormat) target->shaderStorageImageWriteWithoutFormat = VK_TRUE;
''')

# Display timing lets the two frames be spaced evenly; without it the device is created as before.
rep('''    VkResult res = g_origVkCreateDevice(pd, &mod, a, out);\n''',
    '''    const char* ext[256];
    uint32_t extCount = 0;
    while (extCount < mod.enabledExtensionCount && extCount < 255) { ext[extCount] = mod.ppEnabledExtensionNames[extCount]; extCount++; }
    VkDeviceCreateInfo timed = mod;
    bool hasTiming = false;
    for (uint32_t i = 0; i < extCount; i++) hasTiming = hasTiming || !__builtin_strcmp(ext[i], "VK_GOOGLE_display_timing");
    if (!hasTiming && extCount == mod.enabledExtensionCount) {
        ext[extCount++] = "VK_GOOGLE_display_timing";
        timed.enabledExtensionCount = extCount;
        timed.ppEnabledExtensionNames = ext;
    }
    VkResult res = g_origVkCreateDevice(pd, &timed, a, out);
    if (res == VK_ERROR_EXTENSION_NOT_PRESENT) res = g_origVkCreateDevice(pd, &mod, a, out);\n''')

# Present: route through framegen (a no-op while it is off).
h='static VKAPI_ATTR VkResult VKAPI_CALL fazPresent('
rep(h,'''static PFN_vkQueuePresentKHR g_fazReal = nullptr;
static VKAPI_ATTR VkResult VKAPI_CALL fazFgHop(VkQueue q, const VkPresentInfoKHR* info) {
    return fazFgPresent(g_fazReal, q, info);
}
'''+h)
a='g_fazPresent = reinterpret_cast<PFN_vkQueuePresentKHR>(*reinterpret_cast<const uintptr_t*>(slot));\n'
rep(a,a+'    if (g_fazPresent) { g_fazReal = g_fazPresent; g_fazPresent = &fazFgHop; }\n')
rep('g_fazPresent = real;\n','g_fazReal = real; g_fazPresent = &fazFgHop;\n')

# Swapchain: every create call goes through framegen.
rep('g_origVkCreateSwapchainKHR(device, ','fazFgSwap(device, ',4)
h='static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateSwapchainKHR(\n        VkDevice device,'
rep(h,'''static VkResult fazFgSwap(VkDevice d, const VkSwapchainCreateInfoKHR* ci,
                          const VkAllocationCallbacks* a, VkSwapchainKHR* out) {
    return fazFgCreateSwapchain(g_origVkCreateSwapchainKHR, g_fazInst, vkLookupDevicePhysDev(d), d, ci, a, out);
}

'''+h)
open(p,'w',encoding='utf-8').write(s)
print('Framegen tahap 3 siap')
