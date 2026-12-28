"""Gera sarja gasta para o colete sem texturas externas (NumPy e Pillow)."""
from pathlib import Path
import numpy as np
from PIL import Image

out = Path(__file__).parent / "fonte" / "patrulha"
random = np.random.default_rng(2003)
y, x = np.mgrid[:512, :512]
grain = random.normal(size=x.shape)
fold = np.sin((x + 3*y)*np.pi/128 + 2*np.sin(x*np.pi/64))
warp = np.sin((x+y)*np.pi/2) * np.sin(y*np.pi/2)
wash = np.zeros_like(grain)
for size in (4, 16, 64):
    patch = random.normal(size=(size,size)).astype('float32')
    wash += np.asarray(Image.fromarray(patch).resize((512,512), Image.Resampling.BICUBIC))
color = 234 + 9*wash + 8*grain + 22*warp + 10*fold
for material, dye in [("Sarja", (.245,.288,.34)), ("Lona", (.38,.405,.345))]:
    rgb = color[:,:,None]*np.array(dye)
    Image.fromarray(rgb.clip(0,255).astype('uint8')).save(out / (material + ".png"))
height = .09*grain + .19*warp + .31*wash + .54*fold
dy, dx = np.gradient(height)
normals = np.stack((-dx,dy,np.ones_like(dx)), axis=-1)
normals /= np.linalg.norm(normals,axis=-1,keepdims=True)
Image.fromarray(np.uint8((1+normals)*127.5)).save(out / "Sarja_N.png")
