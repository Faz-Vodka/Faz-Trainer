# Tema gaya Vodka: biru -> oranye, abu kebiruan -> hitam/abu hangat, tab & tombol miring.
import colorsys, glob, re, sys

def warm(n):
    u = n & 0xFFFFFFFF
    a, r, g, b = u >> 24, (u >> 16) & 255, (u >> 8) & 255, u & 255
    h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
    if not (180 <= h * 360 <= 270) or s < 0.04: return n
    if s >= 0.45 and v >= 0.45: h, s, v = 24 / 360, min(s + 0.2, 0.92), min(1, v)
    else: h, s = 25 / 360, min(s * 0.4, 0.18)
    r, g, b = (round(x * 255) for x in colorsys.hsv_to_rgb(h, s, v))
    u = a << 24 | r << 16 | g << 8 | b
    return u - 0x100000000 if u >= 0x80000000 else u

CONST = re.compile(r'^(\s*const(?:/4|/16)? [vp]\d+, )(-0x[0-9a-f]+)', re.M)
FIELD = re.compile(r'^(\.field [^\n]*:I = )(-0x[0-9a-f]+)', re.M)
changed = 0

def sub(m):
    global changed
    old = int(m.group(2), 16); new = warm(old)
    if new == old or -old > 0x7FFFFFFF: return m.group(0)
    changed += 1
    return m.group(1) + ('-0x%x' % -new if new < 0 else '0x%x' % new)

def recolor(block):
    if '->hashCode()I' in block: return block  # angka di sini bisa berupa hash, jangan diubah
    return CONST.sub(sub, block)

files = []
for pat in ('com/d4trainer/plus/LauncherUiTheme*', 'com/d4trainer/plus/TrainerUiStyle*',
            'com/d4trainer/plus/TrainerDesignTokens*', 'com/thegwchr/fuzzy/LauncherActivity*'):
    files += glob.glob('work/app/smali*/' + pat + '.smali')
assert files, 'file tema tidak ditemukan'
for f in files:
    s = open(f, encoding='utf-8').read()
    parts = re.split(r'(^\.method .*?^\.end method)', s, flags=re.M | re.S)
    s = ''.join(recolor(p) if p.startswith('.method ') else FIELD.sub(sub, p) for p in parts)
    open(f, 'w', encoding='utf-8').write(s)

theme = glob.glob('work/app/smali*/com/d4trainer/plus/LauncherUiTheme.smali')
assert len(theme) == 1
s = open(theme[0], encoding='utf-8').read()

def wrap(name, sig, regs, call, callsig):
    global s
    head = '.method public static %s(%s)V' % (name, sig)
    assert s.count(head) == 1, 'metode tidak ditemukan: ' + name
    orig = 'fazOrig_' + name
    s = s.replace(head, '.method public static %s(%s)V' % (orig, sig))
    s += ('\n%s\n    .locals 0\n\n    invoke-static {%s}, Lcom/d4trainer/plus/LauncherUiTheme;->%s(%s)V\n\n'
          '    invoke-static {%s}, Lcom/d4trainer/overlay/FazVodka;->%s(%s)V\n\n    return-void\n.end method\n'
          % (head, regs, orig, sig, call[0], call[1], callsig))

wrap('paintLandingTab', 'Landroid/widget/TextView;Z', 'p0, p1', ('p0, p1', 'tab'), 'Landroid/widget/TextView;Z')
wrap('styleActionPill', 'Landroid/view/View;Ljava/lang/String;ZF', 'p0, p1, p2, p3', ('p0, p1', 'pill'),
     'Landroid/view/View;Ljava/lang/String;')
wrap('styleSettingsSidebar', 'Landroid/view/View;', 'p0', ('p0', 'sidebar'), 'Landroid/view/View;')
wrap('tuneTopBarLayout', 'Landroid/view/View;Landroid/view/ViewGroup;', 'p0, p1', ('p0, p1', 'home'),
     'Landroid/view/View;Landroid/view/ViewGroup;')
wrap('styleSettingsHeaderBadge', 'Landroid/widget/TextView;', 'p0', ('p0', 'badge'), 'Landroid/view/View;')
ROW = 'Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;IIZZ'
head = '.method public static paintLauncherRow(%s)V' % ROW
assert s.count(head) == 1, 'metode baris tidak ditemukan'
s = s.replace(head, head.replace('paintLauncherRow', 'fazOrig_paintLauncherRow'))
s += ('\n%s\n    .locals 0\n\n'
      '    invoke-static/range {p0 .. p6}, Lcom/d4trainer/plus/LauncherUiTheme;->fazOrig_paintLauncherRow(%s)V\n\n'
      '    invoke-static {p0, p1, p5}, Lcom/d4trainer/overlay/FazVodka;->tabRow(Landroid/view/View;Landroid/widget/TextView;Z)V\n\n'
      '    return-void\n.end method\n' % (head, ROW))
open(theme[0], 'w', encoding='utf-8').write(s)
# Warna saat digambar: berlaku apa pun sumbernya (tema tersimpan, token, atau hitungan).
P = 'Lcom/d4trainer/overlay/FazVodka;->'
CALL = re.compile(r'invoke-virtual(/range)? (\{[^}]*\}), (L[^;]+;)->(setColor|setTextColor|setStroke|setBackgroundColor)\((I|II)\)V')
GRAD = re.compile(r'^([ \t]*)invoke-direct/range \{([vp])(\d+) \.\. [vp]\d+\}, Landroid/graphics/LinearGradient;-><init>\(FFFFIILandroid/graphics/Shader\$TileMode;\)V', re.M)

def route(m, toggle):
    rng, regs, cls, name, args = m.group(1) or '', m.group(2), m.group(3), m.group(4), m.group(5)
    paint = cls in ('Landroid/graphics/Paint;', 'Landroid/text/TextPaint;')
    if name == 'setColor' and args == 'I' and paint: t, fn = 'Landroid/graphics/Paint;', 'on' if toggle else 'color'
    elif name == 'setColor' and args == 'I' and cls == 'Landroid/graphics/drawable/GradientDrawable;': t, fn = cls, 'on' if toggle else 'color'
    elif name == 'setStroke' and args == 'II' and cls == 'Landroid/graphics/drawable/GradientDrawable;': t, fn = cls, 'stroke'
    elif name == 'setTextColor' and args == 'I' and cls.startswith('Landroid/widget/'): t, fn = 'Landroid/widget/TextView;', 'text'
    elif name == 'setBackgroundColor' and args == 'I': t, fn = 'Landroid/view/View;', 'back'
    else: return m.group(0)
    return 'invoke-static%s %s, %s%s(%s%s)V' % (rng, regs, P, fn, t, args)

def gradient(m):
    pad, kind, base = m.group(1), m.group(2), int(m.group(3))
    fix = ''.join('%sinvoke-static/range {%s%d .. %s%d}, %sc(I)I\n%smove-result %s%d\n'
                  % (pad, kind, i, kind, i, P, pad, kind, i) for i in (base + 5, base + 6))
    return fix + m.group(0)

ui = []
for d in ('c', 'd', 'com/d4trainer/plus', 'com/thegwchr/fuzzy'):
    ui += glob.glob('work/app/smali*/' + d + '/*.smali')
routed = 0
for f in ui:
    s = open(f, encoding='utf-8').read()
    parts = re.split(r'(^\.method .*?^\.end method)', s, flags=re.M | re.S)
    for i, p in enumerate(parts):
        if not p.startswith('.method '): continue
        toggle = 'drawModernToggle(' in p.split('\n', 1)[0] or 'ToggleSwitchView' in f
        parts[i] = GRAD.sub(gradient, CALL.sub(lambda m: route(m, toggle), p))
    new = ''.join(parts)
    if new != s:
        routed += 1
        open(f, 'w', encoding='utf-8').write(new)
print('Warna gambar dialihkan di %d file' % routed)
print('Tema Vodka terpasang: %d warna di %d file' % (changed, len(files)))
