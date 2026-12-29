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
