# Menu trainer: Menu Length 100% boleh setinggi layar (jarak sisa tidak lagi dipotong)
import glob, re, sys
f = glob.glob('work/app/smali*/com/d4trainer/plus/TrainerUiStyle.smali')
if len(f) != 1: sys.exit('TrainerUiStyle.smali tidak ditemukan')
s = open(f[0], encoding='utf-8').read()
m = re.search(r'^\.method [^\n]* computeConsistentTargetTotalHeightFormula\(.*?^\.end method', s, re.M | re.S)
if not m: sys.exit('Method tinggi tidak ditemukan')
body, n = re.subn(r'sub-int p5, p0, p6\b', 'move p5, p0', m.group(0))
if n == 1:
    open(f[0], 'w', encoding='utf-8').write(s[:m.start()] + body + s[m.end():])
elif 'move p5, p0' not in m.group(0):
    sys.exit('Rumus tinggi tidak cocok')
print('Menu bisa lebih tinggi')
