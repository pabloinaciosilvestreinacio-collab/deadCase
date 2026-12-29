"""blender -b -t 2 -P tools/ambiente/resgate.py. Eixos e medidas em metros do Godot."""
import bpy as b
from pathlib import Path
from math import pi
out = Path(__file__).resolve().parents[2]/"assets/environment"
b.ops.wm.read_factory_settings(use_empty=True)
palette = {}
for name, rgb in dict(ink="191d21", steel="707779", enamel="e2ddc9", red="a72818",
                      glass="253944", lamp="ffb442", olive="53594f", brass="be8325").items():
    mat = palette[name] = b.data.materials.new(name)
    mat.use_nodes = True
    node = mat.node_tree.nodes["Principled BSDF"]
    color = [pow(v/255,2.2) for v in bytes.fromhex(rgb)] + [1]
    node.inputs["Base Color"].default_value = color
    node.inputs["Roughness"].default_value = .19 if name=="glass" else .54
    if name=="lamp":
        node.inputs["Emission Color"].default_value = color
        node.inputs["Emission Strength"].default_value = 2

def part(m,x,y,z,w,h,d,r=.015,angle=0,round_axis=None):
    loc=(x,-z,y)
    if round_axis:
        b.ops.mesh.primitive_cylinder_add(vertices=20,radius=w,depth=h,location=loc)
    else:
        b.ops.mesh.primitive_cube_add(size=1,location=loc)
    ob=b.context.object
    if not round_axis:
        ob.scale=(w,d,h)
        b.ops.object.transform_apply(location=False,rotation=False,scale=True)
    ob.rotation_euler=(pi/2 if round_axis=='z' else 0,-angle,0)
    ob.data.materials.append(palette[m])
    if r:
        mod=ob.modifiers.new("Borda","BEVEL")
        mod.width=r
        mod.segments=2

def lettering(word,x,y,z,size,m):
    b.ops.object.text_add(location=(x,-z,y),rotation=(pi/2,0,0))
    ob=b.context.object
    ob.data.body=word
    ob.data.align_x='CENTER'
    ob.data.align_y='CENTER'
    ob.data.size=size
    ob.data.materials.append(palette[m])

def export(name):
    b.ops.object.select_all(action='SELECT')
    b.ops.object.convert(target='MESH')
    b.ops.object.join()
    b.ops.object.transform_apply(location=True,rotation=True,scale=True)
    b.ops.export_scene.gltf(filepath=str(out/(name+'.glb')),export_format='GLB')
    b.ops.object.delete()

# Utilitário de socorro com baú alto e cabine de para-brisa inclinado.
part('ink',0,.51,0,4.91,.32,1.72,.07)
part('enamel',1,1.48,0,3.12,1.88,2.12,.09)
part('red',-1.54,.96,0,1.98,.77,1.93,.1)
part('glass',-1.07,1.59,0,.98,.72,1.86,.05)
part('glass',-1.71,1.61,0,.08,.77,1.83,.025,-.48)
part('enamel',-1.07,1.98,0,1.21,.12,2,.05)
part('ink',-2.5,.91,0,.1,.48,1.25)
for i in range(5):
    part('steel',-2.56,.78+i*.068,0,.04,.02,1.18,0)
for s in [-1,1]:
    part('steel',2.55*s,.56,0,.16,.19,2,.04)
    part('lamp',-2.51,1.03,s*.77,.08,.19,.32)
    part('red',-1.7,1.61,s*.94,.083,.82,.08,.018,-.48)
    part('red',-.65,1.62,s*.94,.1,.78,.08)
    part('steel',-1.59,1.34,s*1.04,.06,.06,.36)
    part('ink',-1.59,1.48,s*1.2,.15,.28,.08)
    part('enamel',-1.1,1.18,s*.967,1.16,.105,.02,0)
    part('ink',-.8,1.07,s*.97,.18,.05,.035)
    part('red',1,1.28,s*1.06,3.07,.3,.022,0)
    for x in [-1.81,1.66]:
        for mat,rad,z in [('ink',.453,.91),('steel',.28,1.08),('ink',.2,1.1),('steel',.115,1.12)]:
            part(mat,x,.53,z*s,rad,.42 if mat=='ink' and rad>.4 else .04,0,.025,0,'z')
    for x in [-.23,2.23]:
        part('lamp',x,2.22,s*1.06,.26,.105,.05)
    part('lamp',-1.18,2.11,s*.52,.26,.15,.65,.04)
    for x in [-.36,.36,1.21,2.42]:
        part('steel',x,1.51,s*1.078,.018,1.55,.016,0)
    part('glass',0,1.79,s*1.08,.53,.45,.04,.06)
    part('ink',.23,1.23,s*1.09,.075,.19,.06)
    for i in range(3):
        part('olive',.78,1.69+i*.11,s*1.09,.49-.13*i,.085,.035)
    part('olive',.78,1.59,s*1.09,.065,.15,.035)
lettering('RESCUE',1.81,1.77,1.09,.254,'ink')
lettering('PINEWOOD',1.81,1.28,1.09,.145,'enamel')
export('resgate')
# Baliza portátil com bateria, alça, proteção e lente âmbar.
part('ink',0,.17,0,.46,.2,.4,.045)
part('red',0,.33,0,.4,.18,.35)
for y,r,m,h in [(.48,.15,'steel',.12),(.68,.123,'lamp',.32),(.86,.155,'ink',.06)]:
    part(m,0,y,0,r,h,0,.012,0,'y')
for s in [-1,1]:
    part('ink',s*.15,.7,0,.02,.42,.02)
    part('steel',s*.25,.31,0,.024,.35,.024)
    part('steel',s*.22,.47,0,.08,.024,.024)
lettering('SIGNAL',0,.33,.18,.068,'enamel')
export('baliza')
# Painel de operação fictício, origem no centro do sensor.
part('olive',0,-.42,-.1,1.14,1.68,.17,.055)
part('ink',0,-.05,0,1,.53,.06)
lettering('PINEWOOD   /   AUX',0,.289,.006,.087,'enamel')
for i,m in enumerate(['lamp','brass','red']):
    x=(i-1)*.31
    for r,z,c in [(.123,.03,'steel'),(.102,.06,'enamel')]:
        part(c,x,.015,z,r,.045,0,.005,0,'z')
    part('ink',x,.027,.09,.012,.129,.01,0,(i-1)*.67)
    part(m,x,-.207,.05,.04,.044,0,.004,0,'z')
for i in range(9):
    part('ink',0,-.81-i*.042,0,.8,.023,.04,.006)
for s in [-1,1]:
    part('steel',s*.48,-.58,0,.045,.29,.05)
    part('red',s*.48,-.56,.04,.06,.17,.06)
part('brass',0,-.52,0,.64,.22,.03)
lettering('1 AUX    2 MAIN',0,-.52,.019,.078,'ink')
# Venezianas, presilhas e filtros junto ao motor a diesel.
part("ink",-2.6,-.8,-.22,2.48,1.04,.11)
for i in range(14):
    part("olive",-3.05,-1.21+i*.064,-.15,1.42,.035,.09,.005)
for x in [-2.26,-1.9,-1.54]:
    part("steel",x,-.69,-.115,.122,.68,0,.018,0,'y')
    for y in [-.41,-.97]:
        part("ink",x,y,-.115,.134,.065,0,.012,0,'y')
    part("brass",x,-.72,-.115,.126,.12,0,.008,0,'y')
part("red",-2.6,-.12,-.24,2.48,.34,.25,.045)
lettering("PINEWOOD    /    STANDBY   03",-2.6,-.12,-.105,.115,"enamel")
for x in [-3.7,-1.51]:
    part("steel",x,-.16,-.095,.065,.24,.06)
export('quadro_aux')

# Mesa do posto de rádio. Origem no nodo EmergencyRadio, superfícies 1,25 e 1,08 m.
part('olive',0,-.09,0,.79,.31,.49,.037)
part('ink',0,-.08,.248,.746,.252,.025)
for i in range(9):
    part('steel',-.244,-.16+i*.019,.264,.17,.007,.01,.002)
for x in [.15,.287]:
    part('steel',x,-.096,.29,.058,.08,0,.01,0,'z')
    part('ink',x,-.096,.335,.047,.035,0,.007,0,'z')
    part('enamel',x,-.073,.356,.005,.03,.008,0)
part('glass',-.03,-.055,.269,.19,.09,.01)
for i in range(4):
    part('red' if not i else 'olive',-.099+i*.049,-.154,.28,.035,.034,.028,.004)
lettering('PINEWOOD',-.24,.017,.27,.033,'enamel')
part('ink',-.46,-.17,.14,.117,.153,.088,.032)
for i in range(4):
    part('steel',-.46,-.195+i*.017,.186,.075,.006,.01,.002)
for x in [-.51,.51]:
    part('steel',x,-.85,.414,.041,1.11,.037)
for y in [-.5,-.82,-1.14]:
    part('olive',0,y,.424,.953,.285,.054,.029)
    part('steel',0,y+.051,.47,.25,.038,.052)
part('steel',0,-.253,0,1.334,.044,.84)
part('olive',1.9,-.44,-.1,2.06,.079,1.136)
for x in [1.235,1.9,2.565]:
    part('olive',x,-.98,.466,.635,.91,.047,.029)
    part('ink',x,-.766,.496,.123,.037,.036)
    for i in range(4):
        part('ink',x,-1.32+i*.041,.495,.348,.012,.016,.003)
for i in range(4):
    part('red' if i==0 else 'olive',1.206+i*.079,-.217,-.415,.074,.364,.249)
    part('enamel',1.206+i*.079,-.183,-.286,.056,.11,.016,.003)
part('ink',2.6,-.29,-.28,.32,.21,.39,.025)
for y in [-.27,-.18]:
    part('steel',2.6,y,-.28,.323,.019,.411,.004)
part('brass',2.6,-.244,-.078,.061,.072,.024)
export('posto_radio')
