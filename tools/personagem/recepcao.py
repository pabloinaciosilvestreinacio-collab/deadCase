"""Blender -b -P tools/personagem/recepcao.py -- /caminho/receptionist-character.glb (Mint CC0)."""
import bpy
import sys
from pathlib import Path
from math import sin, cos, tau

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=sys.argv[-1])
body = bpy.context.object
# Livrete de controle de chaves sobre a área do aparelho.
def card(name, position, dims, color):
    bpy.ops.mesh.primitive_cube_add(size=1, location=position)
    ob = bpy.context.object
    ob.name = name
    ob.dimensions = dims
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    bevel = ob.modifiers.new('Borda', 'BEVEL')
    bevel.width = .002
    bevel.segments = 2
    bpy.ops.object.modifier_apply(modifier=bevel.name)
    mat = bpy.data.materials.new(name)
    mat.diffuse_color = (*color, 1)
    ob.data.materials.append(mat)
    ob.rotation_euler = (.14, -.39, 0)
    return ob

book = card('Capa', (-.254,-.145,.389), (.149,.057,.255), (.085,.032,.018))
paper = card('Ficha', (-.254,-.178,.389), (.124,.005,.218), (.82,.74,.55))
parts = [book, paper]
for i in range(7):
    h = .067 - .022*i
    parts.append(card('Registro', (-.254-.38*h,-.183-.14*h,.389+.925*h),
                      (.093,.003,.009 if not i else .002), (.08,.07,.045)))
# Esqueleto para atuação no balcão, com base fixa.
bpy.ops.object.armature_add(enter_editmode=True)
rig = bpy.context.object
bones = rig.data.edit_bones
base = bones[0]
base.name = 'Base'
base.head, base.tail = (0,0,-.95), (0,0,.03)
def bone(name, parent, start, end):
    b = bones.new(name)
    b.head, b.tail, b.parent = start, end, parent
    return b
spine = bone('Tronco',base,base.tail,(0,0,.615))
bone('Cabeca',spine,spine.tail,(0,0,.91))
bone('Braco',spine,(-.134,.03,.55),(-.2,0,.28))
bpy.ops.object.mode_set(mode='OBJECT')
def clamp(x):
    return max(0,min(1,x))
for ob in [body]+parts:
    mod = ob.modifiers.new('Rig','ARMATURE')
    mod.object = rig
    groups = [ob.vertex_groups.new(name=n) for n in ['Base','Tronco','Cabeca','Braco']]
    for v in ob.data.vertices:
        x,y,z = v.co
        t = clamp((z+.12)/.33)
        head = clamp((z-.59)/.095)
        arm = clamp((-x-.12)/.068)*clamp((.59-z)/.105)*clamp((z-.12)/.08)
        weights = [1-t,t*(1-head-arm),head,arm] if ob == body else [0,0,0,1]
        for g,w in zip(groups,weights):
            if w>0:
                g.add([v.index],w,'REPLACE')
bpy.context.scene.render.fps = 24
for i in range(49):
    a = tau*i/48
    for name,rot in [('Tronco',(.028+.012*sin(2*a),.023*sin(a),.018*cos(a))),
                     ('Cabeca',(.105+.046*cos(2*a),.25*sin(a),.036*sin(a))),
                     ('Braco',(.14+.06*sin(a),.02*cos(a),.04*sin(a)))]:
        b = rig.pose.bones[name]
        b.rotation_mode = 'XYZ'
        b.rotation_euler = rot
        b.keyframe_insert('rotation_euler',frame=1+4*i)
rig.animation_data.action.name = 'vigilia'
out = Path(__file__).resolve().parents[2]/'assets/characters/estudo_mint/recepcao.glb'
out.parent.mkdir(exist_ok=True)
bpy.ops.export_scene.gltf(filepath=str(out),export_format='GLB',export_animation_mode='ACTIONS')
