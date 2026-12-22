# Hooks FazMenu.register into the trainer menu (run after apktool decode).
import glob
f=glob.glob('work/app/smali*/com/d4trainer/plus/D4TMenuRegistrar.smali'); assert len(f)==1,'registrar tidak ditemukan'
s=open(f[0]).read()
a='invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V'
assert s.count(a)==1,'titik sambung tidak ditemukan'
open(f[0],'w').write(s.replace(a,a+'\n\n    invoke-static {p0}, Lcom/d4trainer/overlay/FazMenu;->register(Lc/v;)V\n\n    invoke-static {p0}, Lcom/d4trainer/overlay/FazEnb;->register(Lc/v;)V'))
print('Menu HUD tersambung')
