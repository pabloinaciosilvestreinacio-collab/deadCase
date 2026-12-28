"""Gera uma touceira de samambaias para instâncias de fundo."""
from pathlib import Path
import random, math
r=random.Random(41)
v=[]; f=[]
def face(points):
    start=len(v)+1
    v.extend(points)
    f.append(list(range(start,start+len(points))))
for j in range(11):
    angle=j*math.tau/11+r.uniform(-.16,.16)
    dx,dz=math.cos(angle),math.sin(angle)
    length=r.uniform(.55,.95)
    height=r.uniform(.35,.65)
    def center(t):
        return (dx*length*t, height*math.sin(t*2.1), dz*length*t)
    for i in range(9):
        t=i/9; u=(i+1)/9
        x,y,z=center(t); xx,yy,zz=center(u)
        face([(x-dz*.008,y,z+dx*.008),(x+dz*.008,y,z-dx*.008),
              (xx+dz*.006,yy,zz-dx*.006),(xx-dz*.006,yy,zz+dx*.006)])
    for i in range(2,10):
        t=i/11
        x,y,z=center(t)
        w=.20*(1-t)*length+.025
        for side in (-1,1):
            tx=x+dx*w*.58-side*dz*w
            tz=z+dz*w*.58+side*dx*w
            mx=(x+tx)*.5; mz=(z+tz)*.5
            face([(x,y,z),(mx-dx*w*.20,y+.024,mz-dz*w*.20),
                  (tx,y+.015,tz),(mx+dx*w*.18,y+.012,mz+dz*w*.18)])
p=Path(__file__).resolve().parents[2]/"assets/environment/samambaia.obj"
p.write_text("\n".join([f"v {x:.5f} {y:.5f} {z:.5f}" for x,y,z in v]+
    ["f "+" ".join(map(str,face)) for face in f])+"\n")
