"""Optional art pilot: alter original Microsoft textures into cold, stained infected variants.
No new geometry or external images, preserve texture alpha/UV, retain MIT notice."""
from pathlib import Path
import sys,numpy as np
from PIL import Image,ImageFilter
root=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(exist_ok=True)
for identity in ['m003','m152','m158']:
 for p in root.glob(identity+'*_color.png'):
  im=Image.open(p).convert('RGBA');a=np.array(im).astype(np.float32);rgb=a[:,:,:3];lum=rgb@np.array([.2126,.7152,.0722])
  rng=np.random.default_rng(663+(1 if identity=='m152' else 0))
  noise=Image.fromarray(rng.integers(0,255,(20,20),dtype=np.uint8)).resize(im.size,Image.Resampling.BICUBIC).filter(ImageFilter.GaussianBlur(9))
  n=np.asarray(noise,dtype=np.float32)/255
  # muted blue-green skin, grey cloth and organic dirt, not a fantasy monster.
  labels=p.stem.split('_')
  if 'head' in labels:
   tinted=np.stack([lum*.86+8,lum*.91+9,lum*.90+11],axis=2)
   strength=np.clip((rgb[:,:,0]-rgb[:,:,2])/40,.15,.83)[:,:,None]
   altered=(rgb*(1-strength)+tinted*strength)*(.70+.30*n[:,:,None])
  elif 'opacity' in labels: altered=rgb*(.82+.14*n[:,:,None])
  else:
   tinted=np.stack([lum*.86,lum*.89,lum*.88],axis=2)
   altered=(rgb*.45+tinted*.55)*(.74+.25*n[:,:,None])
   dirt=np.clip((n-.62)*2.4,0,.55)[:,:,None]
   altered=altered*(1-dirt)+np.array([63,48,36])*dirt
  a[:,:,:3]=np.clip(altered,0,255)
  Image.fromarray(a.astype(np.uint8)).save(out/p.name)
