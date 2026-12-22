# FazTrainer (GPL-3.0-only, 2026-12-22): run after vkprobe.py.
import shutil
p='work/libd4ext_faz.cpp'
s=open(p,encoding='utf-8').read()
def rep(a,b):
    global s
    assert s.count(a)==1,'anchor tidak cocok: '+a
    s=s.replace(a,b)
a='static VKAPI_ATTR VkResult VKAPI_CALL fazPresent('
rep(a,'#include "faz_vkfx.h"\n'+a)
rep('return g_fazPresent(q, info);\n}','return fazFxPresent(q, info);\n}')
rep('std::fprintf(f, "present=%u format=%d usage=0x%x", n, g_fazFmt.load(), g_fazUsage.load());','std::fprintf(f, "present=%u fx=%d", n, g_fxState.load());')
rep('    const uint32_t extW = pCreateInfo->imageExtent.width;\n','    g_fxDev = device; g_fxW = pCreateInfo->imageExtent.width; g_fxH = pCreateInfo->imageExtent.height; g_fxDirty.store(true);\n    const uint32_t extW = pCreateInfo->imageExtent.width;\n')
open(p,'w',encoding='utf-8').write(s)
shutil.copy('faz_vkfx.h','work/')
print('Penajaman dan bloom siap')
