# FazTrainer (GPL-3.0-only, 2026-12-23): framegen step 2. Run after fgcek.py.
p='work/libd4ext_faz.cpp'
s=open(p,encoding='utf-8').read()
def rep(a,b):
    global s
    assert s.count(a)==1,'anchor tidak cocok: '+a
    s=s.replace(a,b)

a='static char g_fazFg[128] = "FG: device belum terdeteksi";\n'
rep(a,a+'static char g_fazFgDll[96] = "dll: belum dicek";\nextern "C" void fazFgShaders(const char* path, char* msg, size_t n);\n')

a='    LOGI("[FazFG] %s", g_fazFg);\n'
rep(a,a+'''    char dll[256];
    std::snprintf(dll, sizeof(dll), "/data/data/%s/files/Lossless.dll", getAppPackageName());
    fazFgShaders(dll, g_fazFgDll, sizeof(g_fazFgDll));
''')

h='static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateDevice('
rep(h,r'''// Turns on vulkanMemoryModel (needed by the translated shaders); falls back to the game's own request.
static VkResult fazFgCreateDevice(VkPhysicalDevice pd, const VkDeviceCreateInfo* ci,
                                  const VkAllocationCallbacks* a, VkDevice* out) {
    VkPhysicalDeviceVulkanMemoryModelFeatures sup{};
    sup.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES;
    VkPhysicalDeviceFeatures2 q{};
    q.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2;
    q.pNext = &sup;
    if (ci && g_origVkGetPhysFeats2) g_origVkGetPhysFeats2(pd, &q);
    if (!ci || !sup.vulkanMemoryModel) return g_origVkCreateDevice(pd, ci, a, out);

    VkPhysicalDeviceVulkan12Features* v12 = nullptr;
    VkPhysicalDeviceVulkanMemoryModelFeatures* vm = nullptr;
    for (auto* n = static_cast<const VkBaseInStructure*>(ci->pNext); n; n = n->pNext) {
        auto* m = const_cast<VkBaseInStructure*>(n);
        if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_FEATURES)
            v12 = reinterpret_cast<VkPhysicalDeviceVulkan12Features*>(m);
        if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES)
            vm = reinterpret_cast<VkPhysicalDeviceVulkanMemoryModelFeatures*>(m);
    }
    VkDeviceCreateInfo mod = *ci;
    VkBool32 old = VK_FALSE, oldScope = VK_FALSE;
    VkBool32* flag; VkBool32* scope;
    if (v12) { flag = &v12->vulkanMemoryModel; scope = &v12->vulkanMemoryModelDeviceScope; }
    else if (vm) { flag = &vm->vulkanMemoryModel; scope = &vm->vulkanMemoryModelDeviceScope; }
    else {
        sup.pNext = const_cast<void*>(ci->pNext);
        sup.vulkanMemoryModel = sup.vulkanMemoryModelAvailabilityVisibilityChains = VK_FALSE;
        sup.vulkanMemoryModelDeviceScope = VK_FALSE;
        mod.pNext = &sup;
        flag = &sup.vulkanMemoryModel; scope = &sup.vulkanMemoryModelDeviceScope;
    }
    old = *flag; oldScope = *scope;
    VkPhysicalDeviceVulkanMemoryModelFeatures has{};
    has.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES;
    q.pNext = &has;
    g_origVkGetPhysFeats2(pd, &q);
    *flag = VK_TRUE; *scope = has.vulkanMemoryModelDeviceScope;
    VkResult res = g_origVkCreateDevice(pd, &mod, a, out);
    if (res == VK_SUCCESS) fazFgProbe(pd, &mod);
    *flag = old; *scope = oldScope;
    if (res != VK_SUCCESS) {
        res = g_origVkCreateDevice(pd, ci, a, out);
        if (res == VK_SUCCESS) fazFgProbe(pd, ci);
    }
    return res;
}

'''+h)

rep('''VkResult res = g_origVkCreateDevice(physicalDevice, pCreateInfo, pAllocator, pDevice);
        if (res == VK_SUCCESS) {
            fazFgProbe(physicalDevice, pCreateInfo);
''','''VkResult res = fazFgCreateDevice(physicalDevice, pCreateInfo, pAllocator, pDevice);
        if (res == VK_SUCCESS) {
''')
# sup is not queried when pCreateInfo is null or vmm unsupported: still report.
rep('    if (!ci || !sup.vulkanMemoryModel) return g_origVkCreateDevice(pd, ci, a, out);\n',
    '''    if (!ci || !sup.vulkanMemoryModel) {
        const VkResult r = g_origVkCreateDevice(pd, ci, a, out);
        if (r == VK_SUCCESS) fazFgProbe(pd, ci);
        return r;
    }
''')
rep('std::fprintf(f, " | %s", g_fazFg);','std::fprintf(f, " | %s | %s", g_fazFg, g_fazFgDll);')
open(p,'w',encoding='utf-8').write(s)
print('Framegen tahap 2 siap')
