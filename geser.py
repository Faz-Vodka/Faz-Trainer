import glob, re, sys
def patch(name, head, code):
    f = glob.glob('work/app/smali*/c/' + name)
    if len(f) != 1: sys.exit('File tidak ditemukan: ' + name)
    s = open(f[0], encoding='utf-8').read()
    if 'FazResize' in s: return
    s, n = re.subn('(' + head + r'\n\s*\.locals \d+\n)', lambda m: m.group(1) + code, s)
    if n != 1: sys.exit('Tidak cocok di ' + name)
    open(f[0], 'w', encoding='utf-8').write(s)
patch('m.smali', re.escape('.method public final onTouchEvent(Landroid/view/MotionEvent;)Z'), '''
    invoke-static {p0, p1}, Lcom/d4trainer/overlay/FazResize;->header(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :faz_skip
    return v0
    :faz_skip
''')
patch('v.smali', re.escape('.method public final E()V'), '''
    invoke-static {p0}, Lcom/d4trainer/overlay/FazResize;->position(Ljava/lang/Object;)V
''')
print('Geser menu siap')
