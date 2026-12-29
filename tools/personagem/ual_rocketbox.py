"""Executar com blender -b -P tools/personagem/ual_rocketbox.py -- /tmp/rocket"""
from pathlib import Path
import bpy as b
from mathutils import Vector
import sys
sys.dont_write_bytecode=True
folder=Path(__file__).resolve().parent
# Compartilha importação FBX e materiais do piloto, sem a flexão experimental.
from importlib.util import module_from_spec, spec_from_file_location
spec=spec_from_file_location('base',folder/'piloto_rocketbox.py')
base=module_from_spec(spec)
spec.loader.exec_module(base)
rig,mesh,root=base.rig,base.mesh,base.root
model=base.fbx.stem
hero=model=='Security_Female_01'
if hero:
    # Aplicação de tecido naval e bordado na UV da jaqueta do piloto.
    import numpy as np
    material=b.data.materials['f170_body']
    img=next(n.image for n in material.node_tree.nodes if n.type=='TEX_IMAGE' and 'color' in n.image.name)
    pixels=np.array(img.pixels[:],dtype='float32').reshape(1024,1024,4)
    canvas=pixels[::-1,:,:3]
    cloth=canvas[:736]
    value=cloth.mean(axis=2,keepdims=True)
    cloth[:]=np.where(value<.4,value*[.77,1.04,1.39]+[.007,.015,.035],cloth)
    # Fonte própria em pontos. O recorte dorsal tem rotação de meia volta.
    glyphs=[[30,17,17,30,16,16,16],[14,17,17,17,17,17,14],[16,16,16,16,16,16,31],
            [31,4,4,4,4,4,31],[15,16,16,16,16,16,15],[31,16,16,30,16,16,31]]
    patch=np.full((40,142,3),[.012,.021,.048])
    patch[1:-1,1:-1]=[.4,.32,.16]
    patch[3:-3,3:-3]=[.012,.021,.048]
    for i,letter in enumerate(glyphs):
        for y,row in enumerate(letter):
            for x in range(5):
                if row & (16>>x):
                    u=10+i*21+x*3
                    patch[6+y*4:10+y*4,u:u+3]=[.83,.84,.76]
    canvas[238:278,441:583]=patch[::-1,::-1]
    for y in range(470,520):
        for x in range(370,465):
            u,v=x-416,y-495
            px,py=int(71+1.65*u+.3*v),int(20+1.65*v-.3*u)
            if 0<=px<142 and 0<=py<40:
                canvas[y,x]=patch[py,px]
    img.pixels.foreach_set(pixels.ravel())
    img.update()
b.ops.import_scene.gltf(filepath=str(folder/'fonte/ual/UAL1_Standard.glb'))
src=next(o for o in b.context.selected_objects if o.type=='ARMATURE')
for track in src.animation_data.nla_tracks:
    track.mute=True
links=[('pelvis','Pelvis'),('spine_01','Spine'),('spine_02','Spine1'),('spine_03','Spine2'),('neck_01','Neck'),('Head','Head')]
for side in 'LR':
    for a,c in [('upperarm','UpperArm'),('lowerarm','Forearm'),('hand','Hand'),('thigh','Thigh'),('calf','Calf'),('foot','Foot')]:
        links.append((a+'_'+side.lower(),side+' '+c))
def rest(obj,k):
    return (obj.matrix_world@k.bone.matrix_local).to_quaternion()
def aligned(a,c):
    q=rest(rig,c)
    child={'UpperArm':'Forearm','Forearm':'Hand','Thigh':'Calf','Calf':'Foot'}
    part=c.name.split()[-1]
    if part in child:
        dst=rig.data.bones[c.name.rsplit(' ',1)[0]+' '+child[part]]
        d=rig.matrix_world.to_3x3()@(dst.head_local-c.bone.head_local)
        v=src.matrix_world.to_3x3()@(a.bone.tail_local-a.bone.head_local)
        q=d.rotation_difference(v)@q
    return rest(src,a).inverted()@q
pairs=[(src.pose.bones[a],rig.pose.bones['Bip01 '+c]) for a,c in links]
offsets=[aligned(a,c) for a,c in pairs]
ad=rig.animation_data_create()
clips = [('Idle_Loop','idle'),('Walk_Loop','walk'),('Jog_Fwd_Loop','run'),('Crouch_Fwd_Loop','crouch'),
         ('Crouch_Idle_Loop','low_idle'),('Pistol_Reload','reload'),('Interact','interact'),
         ('PickUp_Table','pickup'),('Hit_Chest','hit'),('Punch_Cross','cross'),('Punch_Jab','jab'),
         ('Roll','roll'),('Death01','death'),('Sprint_Loop','sprint'),('Push_Loop','push')]
# Pilotos fora do jogo. Os três últimos perfis simulam a leitura de classes.
infected={'Male_Adult_02':(.18,.11),'Medical_Male_01':(.41,-.21),'Police_Male_02':(.10,.06)}
if not hero:
    clips=[pair for pair in clips if pair[1] in ('idle','walk','run','interact','hit','jab','death')]
if model=="Male_Adult_03":
    clips.append(("Sitting_Idle_Loop","seated"))
from mathutils import Quaternion
from math import sin,pi
for clip,label in clips:
    action=b.data.actions[clip+'_Armature']
    src.animation_data.action=action
    ad.action=b.data.actions.new(label)
    first,last=map(round,action.frame_range)
    prior={}
    for f in range(first,last+1):
        b.context.scene.frame_set(f)
        desired={}
        for (a,c),offset in zip(pairs,offsets):
            target=(src.matrix_world@a.matrix).to_quaternion()@offset
            rel=rest(rig,c)
            if c.parent:
                rel=desired.get(c.parent.name,rest(rig,c.parent))@rest(rig,c.parent).inverted()@rel
            if c.name.endswith('Hand'):
                target=rel
            if model in infected and label in ('walk','idle','run','jab'):
                lean,tilt=infected[model]
                phase=2*pi*(f-first)/max(1,last-first)
                if c.name.endswith(('Spine2','Head','Neck','Spine1','Clavicle')):
                    target=Quaternion((0,1,0),tilt+.045*sin(phase))@Quaternion((1,0,0),lean)@target
                if 'UpperArm' in c.name or 'Forearm' in c.name:
                    target=Quaternion((1,0,0),lean+(.27 if ' L ' in c.name else -.12))@target
            desired[c.name]=target
            local=rel.inverted()@target
            if c.name in prior and local.dot(prior[c.name])<0:
                local.negate()
            prior[c.name]=local
            c.rotation_quaternion=local
            c.keyframe_insert('rotation_quaternion',frame=f-first+1)
        pelvis=rig.pose.bones['Bip01 Pelvis']
        height=(src.matrix_world@src.pose.bones['pelvis'].head).z
        pelvis.location=(rig.matrix_world@pelvis.bone.matrix_local).to_3x3().inverted()@Vector((0,0,height-.92))
        b.context.view_layer.update()
        posed=mesh.evaluated_get(b.context.evaluated_depsgraph_get())
        floor=min((posed.matrix_world@v.co).z for v in posed.data.vertices)
        # Preservar a fase aérea da corrida.
        clearance=max(0,min(.085,floor)) if label in ('run','sprint') else 0
        pelvis.location+=(rig.matrix_world@pelvis.bone.matrix_local).to_3x3().inverted()@Vector((0,0,clearance-floor))
        pelvis.keyframe_insert('location',frame=f-first+1)
    track=ad.nla_tracks.new()
    track.name=label
    track.strips.new(label,1,ad.action)
    track.mute=True
    ad.action=None
for source_action in list(b.data.actions):
    if source_action.name not in {name for _,name in clips}:
        b.data.actions.remove(source_action)
b.ops.object.select_all(action='DESELECT')
for obj in [rig,mesh]:
    obj.select_set(True)
b.ops.export_scene.gltf(filepath=str(root/('patrulha.glb' if hero else model+'.glb')),export_format='GLB',use_selection=True,export_animation_mode='ACTIONS')
