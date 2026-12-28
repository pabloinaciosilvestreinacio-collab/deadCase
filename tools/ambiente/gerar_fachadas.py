"""Gera revestimentos e detalhes externos sem alterar os volumes de colisão."""
from pathlib import Path
import math, random
root=Path(__file__).resolve().parents[2]
out=root/"assets/environment/fachadas"
out.mkdir(parents=True,exist_ok=True)
parts={k:([],[],[]) for k in ("madeira","acabamento","vidro","telhado")}
rng=random.Random(2003)
def box(kind, center, size, angle=0):
    verts,uvs,faces=parts[kind]
    start=len(verts)
    cx,cy,cz=center
    sx,sy,sz=[v/2 for v in size]
    co,si=math.cos(angle),math.sin(angle)
    for x,y,z in ((-sx,-sy,-sz),(sx,-sy,-sz),(sx,sy,-sz),(-sx,sy,-sz),
                  (-sx,-sy,sz),(sx,-sy,sz),(sx,sy,sz),(-sx,sy,sz)):
        verts.append((cx+x*co-z*si,cy+y,cz+x*si+z*co))
    for indices,w,h in (((0,3,2,1),size[0],size[1]),((4,5,6,7),size[0],size[1]),
                        ((0,4,7,3),size[2],size[1]),((1,2,6,5),size[2],size[1]),
                        ((3,7,6,2),size[0],size[2]),((0,1,5,4),size[0],size[2])):
        ui=len(uvs)
        u=rng.random()*3; v=rng.random()*3
        uvs.extend(((u,v),(u+w/2,v),(u+w/2,v+h/1.5),(u,v+h/1.5)))
        faces.append([(start+i+1,ui+j+1) for j,i in enumerate(indices)])
# center x,z, width, depth
for x,z,w,d in ((0,14,16,12),(-20,0,12,10),(18,0,12,10),(20,-20,16,12),(0,-30,14,12)):
    # Horizontal clapboards on all four elevations, leaving existing doors open.
    for row in range(16):
        y=.11+row*.20
        for side in (-1,1):
            zz=z+side*(d/2+.177)
            spans=[(-w/2,w/2)] if side<0 else [(-w/2,-1.12),(1.12,w/2)]
            for lo,hi in spans:
                box("madeira",(x+(lo+hi)/2,y,zz),(hi-lo,.188,.055))
            xx=x+side*(w/2+.177)
            box("madeira",(xx,y,z),(.055,.188,d))
    for sx in (-1,1):
        for sz in (-1,1):
            box("acabamento",(x+sx*(w/2+.18),1.62,z+sz*(d/2+.18)),(.16,3.25,.16))
    # Window frames, deep sills and divided panes on the solid wall sections.
    for side in (-1,1):
        zz=z+side*(d/2+.24)
        for dx in (-w*.29,w*.29):
            xx=x+dx
            box("vidro",(xx,1.93,zz),(1.30,1.02,.045))
            for off in (-.70,.70):
                box("acabamento",(xx+off,1.93,zz+side*.035),(.09,1.22,.10))
            for y in (1.37,2.49):
                box("acabamento",(xx,y,zz+side*.035),(1.49,.10,.12))
            box("acabamento",(xx,1.32,zz+side*.09),(1.58,.08,.24))
            box("acabamento",(xx,1.93,zz+side*.035),(.045,1.08,.07))
            box("acabamento",(xx,1.93,zz+side*.035),(1.35,.045,.07))
        xx=x+side*(w/2+.24)
        for dz in (-d*.27,d*.27):
            zz=z+dz
            box("vidro",(xx,1.93,zz),(.045,1.02,1.30))
            for off in (-.70,.70):
                box("acabamento",(xx+side*.035,1.93,zz+off),(.10,1.22,.09))
            for y in (1.37,2.49):
                box("acabamento",(xx+side*.035,y,zz),(.12,.10,1.49))
            box("acabamento",(xx+side*.04,1.93,zz),(.07,1.08,.045))
    # Gable infill, porch posts and a shallow covered entrance.
    slope=.145 if w==16 else .205
    for row in range(7):
        y=3.25+row*.16
        half=max(0,w/2-(y-3.23)/math.tan(slope))
        if half<.1: continue
        for side in (-1,1):
            box("madeira",(x,y,z+side*(d/2+.17)),(half*2,.155,.06))
    front=z+d/2
    for dx in (-w/2+.3,-1.55,1.55,w/2-.3):
        box("acabamento",(x+dx,1.44,front+1.0),(.14,2.88,.14))
        box("acabamento",(x+dx,.15,front+1.0),(.23,.30,.23))
    box("acabamento",(x,2.88,front+1.0),(w,.18,.19))
    box("telhado",(x,3.04,front+.60),(w+.5,.13,1.35))
# Revestimento interno, rodapés e vigas sob os telhados.
for x,z,w,d in ((0,14,16,12),(-20,0,12,10),(18,0,12,10),(20,-20,16,12),(0,-30,14,12)):
    for row in range(5):
        y=.12+row*.22
        for side in (-1,1):
            zz=z+side*(d/2-.18)
            spans=[(-w/2+.18,w/2-.18)] if side<0 else [(-w/2+.18,-1.12),(1.12,w/2-.18)]
            for lo,hi in spans:
                box("madeira",(x+(lo+hi)/2,y,zz),(hi-lo,.208,.04))
            box("madeira",(x+side*(w/2-.18),y,z),(.04,.208,d-.36))
    for side in (-1,1):
        box("acabamento",(x+side*(w/2-.21),.10,z),(.09,.18,d-.38))
        box("acabamento",(x+side*(w/2-.21),1.22,z),(.10,.09,d-.38))
    # Forro contínuo e vigas aparentes.
    box("madeira",(x,3.15,z),(w-.32,.065,d-.32))
    for dz in range(-int(d/2)+1,int(d/2),2):
        box("acabamento",(x,3.03,z+dz),(w-.30,.18,.15))
for kind,(verts,uvs,faces) in parts.items():
    lines=[f"v {x:.5f} {y:.5f} {z:.5f}" for x,y,z in verts]
    lines += [f"vt {u:.5f} {v:.5f}" for u,v in uvs]
    lines += ["f "+" ".join(f"{i}/{j}" for i,j in face) for face in faces]
    (out/(kind+".obj")).write_text("\n".join(lines)+"\n")

