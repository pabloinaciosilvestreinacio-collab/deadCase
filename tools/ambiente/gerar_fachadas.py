"""Gera revestimentos e detalhes externos sem alterar os volumes de colisão."""
from pathlib import Path
import math, random
root=Path(__file__).resolve().parents[2]
out=root/"assets/environment/fachadas"
out.mkdir(parents=True,exist_ok=True)
parts={k:([],[],[]) for k in ("madeira","acabamento","vidro","telhado","vitrais","metal","luz","papel","tecido")}
rng=random.Random(2003)
def box(kind, center, size, angle=0):
    verts,uvs,faces=parts[kind]
    start=len(verts)
    cx,cy,cz=center
    sx,sy,sz=[v/2 for v in size]
    co,si=math.cos(angle),math.sin(angle)
    for x,y,z in ((-sx,-sy,-sz),(sx,-sy,-sz),(sx,sy,-sz),(-sx,sy,-sz),
                  (-sx,-sy,sz),(sx,-sy,sz),(sx,sy,sz),(-sx,sy,sz)):
        verts.append((cx+x*co-y*si,cy+x*si+y*co,cz+z))
    for indices,w,h in (((0,3,2,1),size[0],size[1]),((4,5,6,7),size[0],size[1]),
                        ((0,4,7,3),size[2],size[1]),((1,2,6,5),size[2],size[1]),
                        ((3,7,6,2),size[0],size[2]),((0,1,5,4),size[0],size[2])):
        ui=len(uvs)
        u=rng.random()*3; v=rng.random()*3
        uvs.extend(((u,v),(u+w/2,v),(u+w/2,v+h/1.5),(u,v+h/1.5)))
        faces.append([(start+i+1,ui+j+1) for j,i in enumerate(indices)])
def roundwood(kind,start,end,radius,tip=None,n=10):
    verts,uvs,faces=parts[kind]
    base=len(verts)
    a,b,c=(end[i]-start[i] for i in range(3))
    length=math.sqrt(a*a+b*b+c*c)
    a,b,c=a/length,b/length,c/length
    r=math.hypot(a,c)
    u=(c/r,0,-a/r) if r else (1,0,0)
    v=(b*u[2]-c*u[1],c*u[0]-a*u[2],a*u[1]-b*u[0])
    for center,rad in ((start,radius),(end,tip if tip is not None else radius)):
        for i in range(n):
            t=math.tau*i/n
            verts.append(tuple(center[j]+rad*(math.cos(t)*u[j]+math.sin(t)*v[j]) for j in range(3)))
    for i in range(n):
        j=(i+1)%n
        k=len(uvs)
        uvs.extend(((0,i/n), (0,(i+1)/n),(length/2,(i+1)/n),(length/2,i/n)))
        faces.append([(base+p+1,k+l+1) for l,p in enumerate((i,j,j+n,i+n))])
    for side in range(2):
        cap=[]
        for i in range(n):
            t=math.tau*i/n
            uvs.append((.5+.25*math.cos(t),.5+.25*math.sin(t)))
            cap.append((base+side*n+i+1,len(uvs)))
        faces.append(cap if side else cap[::-1])

def interiors():
    # Luminárias suspensas, com fundo emissivo e cúpula de metal.
    for x,z in [(-1.7,16.55),(1.7,16.55),(-22.6,1.48),(2.2,-28.2),(-3.9,20.92),(3.9,20.92)]:
        roundwood("telhado",(x,2.66,z),(x,3.13,z),.017)
        roundwood("telhado",(x,2.47,z),(x,2.72,z),.31,.085,16)
        roundwood("luz",(x,2.45,z),(x,2.48,z),.252,.26,16)
    # Painel para chaves físicas, fichas de papel, balcão com molduras.
    box("acabamento",(0,1.82,8.32),(4.62,1.84,.17))
    for i in range(6):
        box("madeira",(0,.93+i*.35,8.51),(4.6,.043,.28))
    for i in range(13):
        box("madeira",(-2.28+i*.38,1.82,8.49),(.04,1.8,.24))
    for i in range(12):
        for j in range(5):
            if rng.random() < .32: continue
            x,y=-2.09+i*.38,1.10+j*.35
            box("metal",(x,y+.04,8.48),(.023,.158,.02))
            box("papel",(x,y-.07,8.48),(.118,.106,.034))
    for i in range(11):
        box("acabamento",(-2.45+.49*i,.61,16.90),(.065,1.1,.1))
    for y in (.17,1.06):
        box("madeira",(0,y,16.92),(5.04,.11,.11))
    # Cortinas clínicas de pregas, trilho e suporte de soro.
    for x,z in [(17,-19.6),(23.5,-22)]:
        roundwood("metal",(x-1.3,2.77,z-.96),(x+1.3,2.77,z-.96),.032)
        for i in range(26):
            px=x-1.27+.1*i
            if x == 17:
                # Abrir ao centro para liberar os joelhos e o acesso ao paciente.
                px = x + (-1 if i < 13 else 1) * (.83 + .036 * abs(i - 12.5))
            pz=z-.96+.055*(-1)**i
            box("tecido",(px,1.64,pz),(.115,2.08+.025*math.sin(i),.088))
            if i%3==0:
                roundwood("metal",(px,2.61,pz),(px,2.78,z-.96),.011)
        roundwood("metal",(x+.59,.69,z),(x+.59,2.17,z),.019)
        roundwood("metal",(x+.44,2.17,z),(x+.76,2.17,z),.016)
        roundwood("papel",(x+.48,1.82,z),(x+.48,2.14,z),.055,.084)
        roundwood("metal",(x+.48,1.82,z),(x+.32,.92,z),.005)
        box("telhado",(x,2.93,z+1.1),(2.15,.12,.48))
        for gap in (-.14,.14):
            roundwood("luz",(x-.96,2.85,z+1.1+gap),(x+.96,2.85,z+1.1+gap),.025)
    # Persianas de ventilação e eletrodutos no grupo gerador.
    for i in range(15):
        box("metal",(-.4,.36+i*.058,-29.218),(2.25,.027,.068))
    for i in range(3):
        x=1.93+i*.26
        roundwood("metal",(x,1.9,-29.4),(x,2.88,-29.4),.046)
        roundwood("metal",(x,2.88,-29.4),(x,2.88,-35.8),.046)
        roundwood("papel",(x,1.39,-29.18),(x,1.39,-29.12),.085)
        box("acabamento",(x,1.38,-29.11),(.012,.1,.01),.45-i*.51)
    # Bagageiro e cabides da cabana, sem bloquear a circulação.
    for x in (-23,-17):
        box("madeira",(x,1.92,-4.61),(3.54,.16,.35))
        for dx in (-1.38,-.69,0,.69,1.38):
            roundwood("metal",(x+dx,1.91,-4.55),(x+dx,1.97,-4.36),.032)
        for i in range(6):
            box("madeira",(x,1.05+.18*i,-4.78),(3.35,.164,.09))

def rafter(kind,x1,y1,x2,y2,z,thickness,depth):
    length=math.hypot(x2-x1,y2-y1)
    box(kind,((x1+x2)/2,(y1+y2)/2,z),(length,thickness,depth),
        math.atan2(y2-y1,x2-x1))

def rail(x1,x2,y,z):
    n=math.ceil((x2-x1)/.94)
    for i in range(n+1):
        box("acabamento",(x1+i*(x2-x1)/n,y+.5,z),(.105,1,.105))
    for h in (.19,.91):
        box("madeira",((x1+x2)/2,y+h,z),(x2-x1+.18,.092,.14))

def roof(x,z,half,peak,eave,depth):
    # Duas águas e costuras metálicas sobre o plano inclinado.
    for s in (-1,1):
        end=x+s*half
        rafter("telhado",x,peak,end,eave,z,.18,depth)
        for i in range(int(depth/.68)+1):
            rafter("telhado",x,peak+.105,end,eave+.105,z-depth/2+i*.68,.06,.045)
        for edge in (-1,1):
            rafter("madeira",x,peak,end,eave,z+edge*depth/2,.30,.16)
    box("telhado",(x,peak+.1,z),(.33,.19,depth+.22))

def lodge():
    roof(0,14.5,11.3,13.55,.24,16)
    # Vitrais do mezanino, com montantes contínuos sobre o vão da porta.
    for sign in (-1,1):
        for i in range(6):
            xx=sign*(1.12+i*1.13+.565)
            box("vitrais",(xx,1.99,20.06),(1.12,2.13,.052))
            box("acabamento",(xx-sign*.565,1.99,20.12),(.11,2.3,.19))
        for h in (.94,2.48,3.06):
            box("madeira",(sign*4.58,h,20.14),(6.89,.12,.19))
        for i in range(8):
            xx=sign*(i+.5)
            top=13.4-(i+1)*1.18
            box("vitrais",(xx,(top+3.25)/2,20.06),(.99,top-3.25,.065))
            box("acabamento",(sign*i,(top+4.43)/2,20.14),(.115,top-2.07,.16))
            rafter("madeira",sign*i,top+.61,sign*(i+1),top+.61,20.04,1.24,.1)
        for y in (3.45,5.9,8.1,10.32):
            half=(13.45-y)/1.18
            box("acabamento",(sign*half/2,y,20.17),(half,.145,.18))
        for y in (3.42,6.25,9.05):
            rafter("madeira",0,y,sign*((13.5-y)/2.1),y+(13.5-y)*.43,20.27,.19,.22)
        # Varanda e escada com corredor central livre.
        for i in range(12):
            box("madeira",(sign*4.6,.245,20.12+i*.185),(6.4,.09,.18))
        for i in range(3):
            box("madeira",(sign*.68,.04+i*.065,22.82-i*.235),(1.36,.1,.235))
        rail(1.46 if sign>0 else -7.72,7.72 if sign>0 else -1.46,.28,22.14)
        for x in (1.48,4.9,7.69):
            box("acabamento",(sign*x,1.74,22.13),(.25,3.48,.25))
            rafter("madeira",sign*x,2.33,sign*(x-.81),3.16,22.13,.145,.18)
        box("acabamento",(sign*4.6,.13,22.22),(6.42,.26,.14))
        box("madeira",(sign*4.59,.42,20.06),(6.95,.84,.18))
        for i in range(12):
            box("madeira",(sign*.68,.196-i*.016,22.22-i*.18),(1.36,.1,.18))
        # Continuação opaca nos fundos.
        for i in range(43):
            y=3.34+i*.24
            span=(13.55-y)/1.18
            box("madeira",(sign*span/2,y,7.86),(span,.242,.11))
    box("acabamento",(0,3.18,21.16),(15.9,.25,2.4))
    rail(-6.8,6.8,3.3,22.22)
    for i in range(7):
        rafter("madeira",-6.75+i*2.25,3.51,-4.5+i*2.25,4.14,22.21,.072,.08)
    box("acabamento",(0,3.04,22.39),(7.3,.58,.16))
    for z in (9,13,17):
        box("madeira",(0,6.12,z),(12.2,.22,.26))
        rafter("acabamento",-8,3.5,0,13.2,z,.25,.18)
        rafter("acabamento",0,13.2,8,3.5,z,.25,.18)

def rustic(x,z,w,d):
    peak={-20:6.84,20:6.18,0:5.67}[x]
    half=w/2+.77
    front=z+d/2
    roof(x,z+.35,half,peak,3.19,d+2.32)
    for i in range(22):
        y=3.27+i*.18
        span=half*(peak-y)/(peak-3.19)
        if span <= 0: break
        for s in (-1,1):
            box("madeira",(x,y,z+s*(d/2+.16)),(2*span,.185,.11))
    for sign in (-1,1):
        dx=sign*(half-.6)
        rafter("acabamento",x+dx,3.33,x,peak-.07,front+1.33,.21,.24)
        rafter("madeira",x,3.38,x+dx*.48,(peak+3.3)/2,front+1.33,.155,.17)
        for px in (sign*1.58,sign*(w/2-.36)):
            box("acabamento",(x+px,1.63,front+1.25),(.22,3.26,.22))
            rafter("madeira",x+px,2.25,x+px-sign*.76,3.2,front+1.25,.16,.18)
    box("acabamento",(x,3.28,front+1.3),(w+.6,.23,.22))
    box("acabamento",(x,(peak+3.3)/2,front+1.3),(.18,peak-3.3,.22))
    if x==0:
        for dx in (3.28,3.47,3.66):
            box("telhado",(dx,1.7,front+.29),(.08,3.35,.08))
        for y in range(8):
            box("telhado",(-3.25,1.15+.14*y,front+.42),(1.85,.09,.15))
    if x==-20:
        box("telhado",(-23.4,5.1,-2.6),(.51,3.6,.59))
        box("acabamento",(-23.4,6.94,-2.6),(.69,.15,.76))
    if x==20:
        for dx in (-4.6,4.6):
            box("acabamento",(x+dx,2.79,front+.4),(2.75,.16,.92))


for x,z,w,d in ((0,14,16,12),(-20,0,12,10),(18,0,12,10),(20,-20,16,12),(0,-30,14,12)):
    # Horizontal clapboards on all four elevations, leaving existing doors open.
    for row in range(16):
        y=.11+row*.20
        for side in (-1,1):
            zz=z+side*(d/2+.177)
            spans=[(-w/2,w/2)] if side<0 and x!=-20 else [(-w/2,-1.12),(1.12,w/2)]
            for lo,hi in spans:
                if z in (0,-20,-30) and x != 18:
                    extra=.22 if row%2 else .04
                    left=lo-extra if lo < -2 else lo
                    right=hi+extra if hi > 2 else hi
                    roundwood("madeira",(x+left,y,zz),(x+right,y,zz),.106,n=8)
                elif z!=14 or side<0 or row<5:
                    box("madeira",(x+(lo+hi)/2,y,zz),(hi-lo,.188,.055))
            xx=x+side*(w/2+.177)
            box("madeira",(xx,y,z),(.055,.188,d))
    for sx in (-1,1):
        for sz in (-1,1):
            box("acabamento",(x+sx*(w/2+.18),1.62,z+sz*(d/2+.18)),(.16,3.25,.16))
    # Window frames, deep sills and divided panes on the solid wall sections.
    for side in (-1,1):
        zz=z+side*(d/2+.24)
        for dx in (() if z==14 and side>0 else (-w*.29,w*.29)):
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
    if z==14:
        lodge()
        continue
    if x!=18:
        rustic(x,z,w,d)
        continue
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
interiors()
def wayfinding():
    # Os textos são lidos de frente, voltados para quem vem do sul.
    markers=[
        (-3.8,24.4,"RECEPTION   >","<   CABIN 07"),
        (3.8,24.4,"<   RECEPTION","STORAGE   >"),
        (-16.4,8.5,"<   CABIN 07","<   LAKE DOCK"),
        (15,8.5,"STORAGE   >","FIRST AID   >"),
        (15.4,-10.7,"FIRST AID   >","<   GENERATOR"),
        (-3.3,-20.5,"GENERATOR   >","<   EVACUATION"),
        (-27.5,12.3,"<   LAKE DOCK","CABIN 07   >"),
    ]
    scene=['[gd_scene load_steps=3 format=3]', '',
           '[sub_resource type="CylinderShape3D" id="Post"]','height = 2.4','radius = 0.12',
           '[sub_resource type="BoxShape3D" id="Deck"]','size = Vector3(8.4,0.12,2.25)',
           '[node name="Trilhas" type="StaticBody3D"]']
    for i,(x,z,a,b) in enumerate(markers):
        s=1 if x<0 else -1
        px=x-s*1.15
        roundwood("madeira",(px,-.05,z),(px,2.54,z),.127,.105)
        box("madeira",(x,2.27,z),(2.99,.16,.17))
        rafter("acabamento",px,1.72,px+.54*s,2.26,z-.08,.13,.12)
        scene.extend([f'[node name="Poste{i}" type="CollisionShape3D" parent="."]',
                      f'position = Vector3({px},1.18,{z})','shape = SubResource("Post")'])
        for dx in (-.70,.70):
            roundwood("papel",(x+dx,1.07,z),(x+dx,2.38,z),.019,n=6)
            for j in range(3):
                xx=x+dx+j*.034
                roundwood("papel",(xx,2.26,z),(xx+.024,2.26,z),.125,n=8)
        for j,title in enumerate((a,b)):
            height=1.83-.5*j
            box("madeira",(x,height,z),(1.99,.38,.095))
            for dy in (-.162,.162):
                box("acabamento",(x,height+dy,z+.049),(1.92,.018,.015))
            for dx in (-.91,.91):
                roundwood("metal",(x+dx,height,z+.043),(x+dx,height,z+.064),.029,n=8)
            scene.extend([f'[node name="Seta{i}_{j}" type="Label3D" parent="."]',
                          f'position = Vector3({x},{height},{z+.065})',f'text = "{title}"',
                          'font_size = 48','pixel_size = 0.0041','outline_size = 4',
                          'modulate = Color(0.99,0.87,0.65,1)','visibility_range_end = 24.0'])
    # Cais baixo de madeira com acesso inclinado do lado leste.
    for i in range(42):
        box("madeira",(-37.9+i*.2,.161,14),(.191,.09,2.26))
    for side in (-1,1):
        box("acabamento",(-33.8,.086,14+side*.93),(8.4,.14,.15))
        for j in range(5):
            x=-37.86+2*j
            roundwood("madeira",(x,-.45,14+side*1.03),(x,.52,14+side*1.03),.098)
            scene.extend([f'[node name="Amarra{j}_{side+1}" type="CollisionShape3D" parent="."]',
                          f'position = Vector3({x},-0.68,{14+side*1.03})','shape = SubResource("Post")'])
    rafter("madeira",-29.63,.16,-28.45,-.02,14,.09,2.22)
    scene.extend(['[node name="Cais" type="CollisionShape3D" parent="."]',
                  'position = Vector3(-33.8,0.145,14)','shape = SubResource("Deck")',
                  '[node name="Acesso" type="CollisionShape3D" parent="."]',
                  'position = Vector3(-29.04,0.055,14)','rotation = Vector3(0,0,-0.151)',
                  'scale = Vector3(0.143,1,1)','shape = SubResource("Deck")'])
    (root/"scenes/world/Trilhas.tscn").write_text("\n".join(scene)+"\n")

wayfinding()
for kind,(verts,uvs,faces) in parts.items():
    lines=[f"v {x:.5f} {y:.5f} {z:.5f}" for x,y,z in verts]
    lines += [f"vt {u:.5f} {v:.5f}" for u,v in uvs]
    lines += ["f "+" ".join(f"{i}/{j}" for i,j in face) for face in faces]
    (out/(kind+".obj")).write_text("\n".join(lines)+"\n")

