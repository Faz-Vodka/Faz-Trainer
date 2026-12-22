# FazTrainer (GPL-3.0-only, 2026-12-22): copy libd4ext source and add a frame-time writer.
src=open('d4-source/maintenance/native/libd4ext_dual.cpp',encoding='utf-8',newline='').read().replace('\r\n','\n')
def after(anchor,code):
    global src
    assert src.count(anchor)==1, 'anchor tidak cocok: '+anchor
    src=src.replace(anchor,anchor+code)
after('std::snprintf(s_pkg, sizeof(s_pkg), "com.d4trainer.gtav");\n    return s_pkg;\n}\n', r'''
static void fazFrame(int frame) {
    static int prev = 0, len = 0;
    static int64_t prevNs = 0, flushNs = 0;
    static char buf[2048];
    if (frame == prev) return;
    timespec ts{};
    clock_gettime(CLOCK_MONOTONIC, &ts);
    const int64_t now = ts.tv_sec * 1000000000LL + ts.tv_nsec;
    const int n = frame - prev;
    if (prevNs && n > 0 && n < 120) {
        const double ms = (now - prevNs) / 1e6 / n;
        for (int i = 0; i < n && len < 2000; i++) len += std::snprintf(buf + len, sizeof(buf) - len, "%.2f ", ms);
    }
    prev = frame;
    prevNs = now;
    if (now - flushNs < 500000000LL || len == 0) return;
    flushNs = now;
    char tmp[256], dst[256];
    std::snprintf(tmp, sizeof(tmp), "/data/data/%s/files/faz_fps.tmp", getAppPackageName());
    std::snprintf(dst, sizeof(dst), "/data/data/%s/files/faz_fps.txt", getAppPackageName());
    const int fd = open(tmp, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0600);
    if (fd >= 0) {
        const bool ok = write(fd, buf, len) == len;
        close(fd);
        if (ok) rename(tmp, dst);
    }
    len = 0;
}
''')
after('void* handler = *reinterpret_cast<void**>(reinterpret_cast<char*>(gtaThread) + 0x118);\n    if (!handler) return ret;\n',
      '    if (isMain) fazFrame(callInt(d4off::GET_FRAME_COUNT));\n')
# The hook returns early when no trainer option is active; FPS must still be counted.
i=src.index('if (isMain) fazFrame(')
head=src[:i]
for gate in ('if (pending == 0 && !cont) return ret;\n',):
    assert head.count(gate)>=1
    k=head.rindex(gate); head=head[:k]+'if (pending == 0 && !cont && !isMain) return ret;\n'+head[k+len(gate):]
tail=src[i:]
tail=tail.replace('if (frame <= 0) return ret;\n','if (frame <= 0) return ret;\n    if (pending == 0 && !cont) return ret;\n',1)
open('work/libd4ext_faz.cpp','w',encoding='utf-8').write(head+tail)
import shutil,glob
for f in glob.glob('d4-source/maintenance/native/*.h'): shutil.copy(f,'work/')
print('Source FPS siap')
