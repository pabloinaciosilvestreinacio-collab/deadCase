"""Gera abetos com troncos cônicos e cartões de ramos texturizados."""
from pathlib import Path
import math, random
root=Path(__file__).resolve().parents[2]/"assets/environment"
r=random.Random(42)
class Mesh:
    def __init__(self):
        self.v=[]; self.uv=[]; self.f=[]
    def face(self, points, uv):
        n=len(self.v)+1
        self.v.extend(points); self.uv.extend(uv)
        self.f.append(list(range(n,n+len(points))))
    def save(self,name):
        lines=[f"v {x:.5f} {y:.5f} {z:.5f}" for x,y,z in self.v]
        lines += [f"vt {u:.5f} {v:.5f}" for u,v in self.uv]
        lines += ["f "+" ".join(f"{i}/{i}" for i in f) for f in self.f]
        (root/name).write_text("\n".join(lines)+"\n")
wood=Mesh(); leaves=Mesh()
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(a,s): return tuple(x*s for x in a)
def tube(a,b,r1,r2,n=6):
    # Trunks and limbs follow the branch axis.
    axis=tuple(y-x for x,y in zip(a,b))
    length=math.sqrt(sum(x*x for x in axis))
    d=tuple(x/length for x in axis)
    ref=(0,0,1) if abs(d[2])<.9 else (1,0,0)
    u=(d[1]*ref[2]-d[2]*ref[1],d[2]*ref[0]-d[0]*ref[2],d[0]*ref[1]-d[1]*ref[0])
    l=math.sqrt(sum(x*x for x in u)); u=mul(u,1/l)
    v=(d[1]*u[2]-d[2]*u[1],d[2]*u[0]-d[0]*u[2],d[0]*u[1]-d[1]*u[0])
    def point(c,rad,t): return add(c,add(mul(u,rad*math.cos(t)),mul(v,rad*math.sin(t))))
    for i in range(n):
        t=2*math.pi*i/n; q=2*math.pi*(i+1)/n
        wood.face([point(a,r1,t),point(a,r1,q),point(b,r2,q),point(b,r2,t)],
                  [(i/n,0),((i+1)/n,0),((i+1)/n,length),(i/n,length)])
def frond(base,tip,width,roll):
    d=tuple(y-x for x,y in zip(base,tip))
    horiz=math.sqrt(d[0]**2+d[2]**2) or 1
    side=(-d[2]/horiz,0,d[0]/horiz)
    side=add(mul(side,math.cos(roll)),(0,math.sin(roll),0))
    left=mul(side,width/2)
    mid=add(base,mul(d,.52)); mid=add(mid,(0,.08,0))
    end=tip
    leaves.face([add(base,mul(left,-.65)),add(base,mul(left,.65)),add(mid,left),add(mid,mul(left,-1))],
                [(0,0),(1,0),(1,.52),(0,.52)])
    leaves.face([add(mid,mul(left,-1)),add(mid,left),add(end,mul(left,.35)),add(end,mul(left,-.35))],
                [(0,.52),(1,.52),(1,1),(0,1)])
tube((0,0,0),(0,3.5,0),.27,.13,9)
tube((0,3.5,0),(0,7.15,0),.13,.008,8)
for level in range(10):
    y=1.35+level*.55
    radius=2.3*(1-level/11)**.82
    count=6 if level<6 else 5
    for j in range(count):
        a=2*math.pi*j/count+level*1.47+r.uniform(-.16,.16)
        dx,dz=math.cos(a),math.sin(a)
        reach=radius*r.uniform(.82,1.14)
        base=(0,y,0)
        tip=(dx*reach,y+r.uniform(-.13,.17),dz*reach)
        tube(base,tip,.055*(1-level/12),.008,5)
        for t in (.28,.50,.74,1.0):
            p=add(base,mul(tuple(y-x for x,y in zip(base,tip)),t))
            length=max(.32,reach*.48)*r.uniform(.85,1.16)
            for sign in (-1,1):
                aa=a+sign*.64
                end=(p[0]+math.cos(aa)*length,p[1]+-length*.12,p[2]+math.sin(aa)*length)
                frond(p,end,length*1.42,r.uniform(-.65,.65))
        frond(tip,(tip[0]*1.10,tip[1]+.33,tip[2]*1.10),.32,0)
frond((0,6.4,0),(0,7.4,0),.55,0)
wood.save("abeto_tronco.obj"); leaves.save("abeto_ramos.obj")
