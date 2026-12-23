# FazTrainer (GPL-3.0-only, 2026-12-23): framegen step 1, report GPU support. Run after vkdepth.py.
p='work/libd4ext_faz.cpp'
s=open(p,encoding='utf-8').read()
def rep(a,b,n=1):
    global s
    assert s.count(a)==n,'anchor tidak cocok: '+a
    s=s.replace(a,b)

a='static PFN_vkCreateDevice                       g_origVkCreateDevice           = nullptr;\n'
rep(a,a+'static char g_fazFg[128] = "FG: device belum terdeteksi";\n')

h='static VKAPI_ATTR VkResult VKAPI_CALL hookedVkCreateDevice('
rep(h,r'''// s=GPU mendukung, a=aktif di device game. vmm=memory model, f16=shaderFloat16, fmt=storage image extended formats.
static void fazFgProbe(VkPhysicalDevice pd, const VkDeviceCreateInfo* ci) {
    if (!g_origVkGetPhysProps || !g_origVkGetPhysFeats2) return;
    VkPhysicalDeviceProperties pr{};
    g_origVkGetPhysProps(pd, &pr);
    VkPhysicalDeviceShaderFloat16Int8Features f16{};
    f16.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_FLOAT16_INT8_FEATURES;
    VkPhysicalDeviceVulkanMemoryModelFeatures vmm{};
    vmm.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES;
    vmm.pNext = &f16;
    VkPhysicalDeviceFeatures2 sup{};
    sup.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2;
    if (pr.apiVersion >= VK_API_VERSION_1_2) sup.pNext = &vmm;
    g_origVkGetPhysFeats2(pd, &sup);

    bool aVmm = false, aF16 = false;
    VkBool32 aFmt = ci && ci->pEnabledFeatures ? ci->pEnabledFeatures->shaderStorageImageExtendedFormats : VK_FALSE;
    for (auto* n = ci ? static_cast<const VkBaseInStructure*>(ci->pNext) : nullptr; n; n = n->pNext) {
        if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2)
            aFmt = reinterpret_cast<const VkPhysicalDeviceFeatures2*>(n)->features.shaderStorageImageExtendedFormats;
        else if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_FEATURES) {
            auto* v = reinterpret_cast<const VkPhysicalDeviceVulkan12Features*>(n);
            aVmm = aVmm || v->vulkanMemoryModel;
            aF16 = aF16 || v->shaderFloat16;
        } else if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES)
            aVmm = aVmm || reinterpret_cast<const VkPhysicalDeviceVulkanMemoryModelFeatures*>(n)->vulkanMemoryModel;
        else if (n->sType == VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_FLOAT16_INT8_FEATURES)
            aF16 = aF16 || reinterpret_cast<const VkPhysicalDeviceShaderFloat16Int8Features*>(n)->shaderFloat16;
    }
    std::snprintf(g_fazFg, sizeof(g_fazFg), "FG: vk%u.%u vmm s%u a%d f16 s%u a%d fmt s%u a%u",
                  VK_API_VERSION_MAJOR(pr.apiVersion), VK_API_VERSION_MINOR(pr.apiVersion),
                  vmm.vulkanMemoryModel, aVmm, f16.shaderFloat16, aF16,
                  sup.features.shaderStorageImageExtendedFormats, aFmt);
    LOGI("[FazFG] %s", g_fazFg);
}

'''+h)

# Fast path (Vulkan 1.3) and compat path both report what the device really got.
a='VkResult res = g_origVkCreateDevice(physicalDevice, pCreateInfo, pAllocator, pDevice);\n        if (res == VK_SUCCESS) {\n'
rep(a,a+'            fazFgProbe(physicalDevice, pCreateInfo);\n')
a='    if (res == VK_SUCCESS) {\n        if (pDevice && *pDevice) {\n            vkRecordDevicePhysDev(*pDevice, physicalDevice);\n        }\n        const uint32_t maxSpv'
rep(a,a.replace('{\n        if (pDevice','{\n        fazFgProbe(physicalDevice, &modCI);\n        if (pDevice',1))

a='g_fxState.load(), g_depStore.load(), g_depDiscard.load());\n'
rep(a,a+'            std::fprintf(f, " | %s", g_fazFg);\n')
open(p,'w',encoding='utf-8').write(s)
print('Cek framegen siap')
