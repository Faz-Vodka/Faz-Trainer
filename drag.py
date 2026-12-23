import glob, re, sys
def patch(name, find, make):
    f = glob.glob('work/app/smali*/com/d4trainer/plus/' + name)
    if len(f) != 1: sys.exit('File tidak ditemukan: ' + name)
    s = open(f[0], encoding='utf-8').read()
    if 'FazResize' in s: return
    s, n = re.subn(find, make, s)
    if n != 1: sys.exit('Tidak cocok di ' + name)
    open(f[0], 'w', encoding='utf-8').write(s)
patch('TrainerHybridMenuView.smali',
      r'(\.method public static onTouchEvent\(Lc/o;Landroid/view/MotionEvent;\)Z\n\s*\.locals 13\n)',
      lambda m: m.group(1) + '''
    invoke-static {p0, p1}, Lcom/d4trainer/overlay/FazResize;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :faz_skip
    return v0
    :faz_skip
''')
patch('D4TMenuRegistrar.smali',
      r'( *invoke-static \{(v\d+)\}, Lcom/d4trainer/plus/TrainerUiStyle;->getEffectiveWidthPct\(Lc/v;\)I)',
      lambda m: '    invoke-static {%s}, Lcom/d4trainer/overlay/FazResize;->menu(Ljava/lang/Object;)V\n%s' % (m.group(2), m.group(1)))
print('Tarik sudut siap')
