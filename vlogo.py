# Run once: downloads Cinzel (OFL) and renders the app icons.
import os,glob,urllib.request
from PIL import Image,ImageDraw,ImageFont
os.makedirs('fonts',exist_ok=True)
urllib.request.urlretrieve('https://github.com/google/fonts/raw/main/ofl/cinzel/Cinzel%5Bwght%5D.ttf','fonts/Cinzel.ttf')
def logo(n,scale):
    im=Image.new('RGBA',(1024,1024),(0,0,0,0))
    f=ImageFont.truetype('fonts/Cinzel.ttf',int(1000*scale))
    f.set_variation_by_axes([900])
    ImageDraw.Draw(im).text((512,512),'V',font=f,fill=(255,208,0,255),anchor='mm')
    return im.resize((n,n),Image.LANCZOS)
for p in glob.glob('icons/*/*.png'):
    logo(Image.open(p).width,0.62 if 'foreground' in p else 0.95).save(p)
print('Font dan ikon V siap')
