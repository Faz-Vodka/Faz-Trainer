# Ukuran menu trainer lebih bebas: 5% - 100%, dengan batas minimum piksel yang lebih kecil
import glob, re, sys
def file(name):
    f = glob.glob('work/app/smali*/com/d4trainer/plus/' + name)
    if len(f) != 1: sys.exit('File tidak ditemukan: ' + name)
    return f[0]
p = file('TrainerUiStyle.smali')
s = open(p, encoding='utf-8').read()
NEW = {'0x42a00000': '0x42be0000',  # rentang 80 -> 95
       '0x41a00000': '0x40a00000',  # dasar 20% -> 5%
       '0x435c0000': '0x430c0000',  # lebar minimum 220dp -> 140dp
       '0x430c0000': '0x42700000'}  # tinggi isi minimum 140dp -> 60dp
for name in ['getCustomWidthPct', 'getCustomLengthPct', 'setCustomWidthPct', 'setCustomLengthPct',
             'getEffectiveWidthPct', 'getEffectiveLengthPct', 'resolveMenuWidthPx',
             'computeConsistentTargetTotalHeightFormula']:
    m = re.search(r'^\.method [^\n]* %s\(.*?^\.end method' % name, s, re.M | re.S)
    if not m: sys.exit('Method tidak ditemukan: ' + name)
    body = re.sub(r'(const/16 [vp]\d+, )0x14\b', r'\g<1>0x5', m.group(0))
    body = re.sub(r'(const/high16 [vp]\d+, )(0x[0-9a-f]{8})\b', lambda x: x.group(1) + NEW.get(x.group(2), x.group(2)), body)
    if body == m.group(0): sys.exit('Tidak ada yang berubah di ' + name)
    s = s[:m.start()] + body + s[m.end():]
open(p, 'w', encoding='utf-8').write(s)

p = file('D4TMenuRegistrar.smali')
s = open(p, encoding='utf-8').read()
end = s.index('"ext_set_width"')
start = s.rindex('->getEffectiveWidthPct(', 0, end)
part, n = re.subn(r'(const-wide/high16 v7, )0x4034000000000000L[^\n]*', r'\g<1>0x4014000000000000L', s[start:end])
if n != 1: sys.exit('Slider tidak ditemukan')
s = s[:start] + part + s[end:]
s = s.replace('type exact width (20% - 100%)', 'type exact width (5% - 100%)').replace('type exact length (20% - 100%)', 'type exact length (5% - 100%)')
open(p, 'w', encoding='utf-8').write(s)
print('Ukuran menu bebas 5% - 100% siap')
