import glob, re, sys
def edit(name, find, make, done):
    f = glob.glob('work/app/smali*/' + name)
    if len(f) != 1: sys.exit('File tidak ditemukan: ' + name)
    s = open(f[0], encoding='utf-8').read()
    if done in s: return
    s, n = re.subn(find, make, s, flags=re.M | re.S)
    if n != 1: sys.exit('Tidak cocok di ' + name)
    open(f[0], 'w', encoding='utf-8').write(s)
edit('c/m.smali', r'(^\.method public final onDraw\(Landroid/graphics/Canvas;\)V\n\s*\.locals \d+\n)',
     lambda m: m.group(1) + '\n    invoke-static {p0}, Lcom/d4trainer/overlay/FazResize;->keep(Landroid/view/View;)V\n',
     'FazResize;->keep')
edit('com/d4trainer/plus/TrainerUiStyle.smali',
     r'^\.method private static resolveEffectiveScreenHeightPx\(Landroid/content/Context;\)I.*?^\.end method',
     lambda m: '''.method private static resolveEffectiveScreenHeightPx(Landroid/content/Context;)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    return v0  # faz-full
.end method''', 'faz-full')
print('Posisi menetap dan batas tinggi siap')
