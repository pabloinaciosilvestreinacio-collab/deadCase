"""Gera normal map periódico de ondas pequenas."""
from PIL import Image
from pathlib import Path
import math, random
r=random.Random(42)
waves=[(r.randint(2,24),r.randint(-20,20),r.random()*math.tau,r.uniform(.012,.028)) for _ in range(18)]
n=512
im=Image.new("RGB",(n,n))
pixels=im.load()
for y in range(n):
    for x in range(n):
        dx=dy=0
        for kx,ky,phase,amp in waves:
            q=math.cos(math.tau*(kx*x+ky*y)/n+phase)*amp
            dx+=q*kx/20
            dy+=q*ky/20
        length=math.sqrt(1+dx*dx+dy*dy)
        pixels[x,y]=tuple(round((v/length*.5+.5)*255) for v in (-dx,-dy,1))
im.save(Path(__file__).resolve().parents[2]/"assets/environment/ondas.png",optimize=True)
