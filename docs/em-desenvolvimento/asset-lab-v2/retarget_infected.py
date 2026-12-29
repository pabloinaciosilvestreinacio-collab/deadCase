"""Experimental direction-based retarget of five CC0 Polyy.AI clips to MIT Rocketbox.
Preserves rest leg lengths, local joint positions and rig. No IK/contact guarantee.
Outputs separate candidates; the original assets remain untouched."""
import bpy,sys,math,json
from pathlib import Path
from mathutils import Matrix,Vector
base,donor,tex,out=map(Path,sys.argv[sys.argv.index('--')+1:]);out.mkdir(exist_ok=True)
pairs=[
('Spine','Spine','Spine1','Spine1'),
('Spine1','Spine1','Spine2','Spine2'),
('Spine2','Spine2','Neck','Neck'),
('Neck','Neck','Head','Head'),
]
for side,long in [('L','Left'),('R','Right')]:
 pairs += [(side+' Clavicle',long+'Shoulder',side+' UpperArm',long+'Arm'),
 (side+' UpperArm',long+'Arm',side+' Forearm',long+'ForeArm'),
 (side+' Forearm',long+'ForeArm',side+' Hand',long+'Hand'),
 (side+' Thigh',long+'UpLeg',side+' Calf',long+'Leg'),
 (side+' Calf',long+'Leg',side+' Foot',long+'Foot'),
 (side+' Foot',long+'Foot',side+' Toe0',long+'ToeBase')]
for key,name in [('Male_Adult_02','Infectado_Civil'),('Medical_Male_01','Infectado_Medico'),('Police_Male_02','Infectado_Policial')]:
 bpy.ops.wm.read_factory_settings(use_empty=True)
 bpy.ops.import_scene.gltf(filepath=str(donor))
 src=next(o for o in bpy.context.scene.objects if o.type=='ARMATURE')
 source_objects=set(bpy.context.scene.objects)
 actions=list(bpy.data.actions)
 src.animation_data_create()
 for nt in src.animation_data.nla_tracks: nt.mute=True
 bpy.ops.import_scene.gltf(filepath=str(base/(key+'.glb')))
 target=next(o for o in bpy.context.scene.objects if o.type=='ARMATURE' and o not in source_objects)
 target.rotation_mode='QUATERNION';target.animation_data_create()
 for o in target.pose.bones:o.rotation_mode='QUATERNION'
 # Replace only existing base colour images (glTF may rename images from PNG).
 for m in bpy.data.materials:
  if not m.use_nodes:continue
  for n in m.node_tree.nodes:
   if n.type=='TEX_IMAGE' and n.image and n.image.name.split('.')[0].endswith('_color'):
    candidates=[tex/(n.image.name.split('.')[0]+'.png'),tex/(m.name.split('.')[0]+'_color.png')]
    p=next((p for p in candidates if p.is_file()),None)
    if p:
     n.image=bpy.data.images.load(str(p),check_existing=False);n.image.pack()
 # Explicit bone-pair validation; skip only toe if naming differs.
 valid=[]
 for a,b,c,d in pairs:
  p=('Bip01 '+a,'mixamorig:'+b,'Bip01 '+c,'mixamorig:'+d)
  if target.pose.bones.get(p[0]) and src.pose.bones.get(p[1]) and target.pose.bones.get(p[2]) and src.pose.bones.get(p[3]):valid.append(p)
 print('MAP',name,len(valid),'/',len(pairs),flush=True)
 for action in actions:
  src.animation_data.action=action
  target.animation_data.action=None
  for track in target.animation_data.nla_tracks:track.mute=True
  new=bpy.data.actions.new(action.name.replace('_Armature','')+'_LabV2')
  target.animation_data.action=new
  length=int(round(action.frame_range[1]-action.frame_range[0]))
  for frame in sorted(set(range(0,length+1,2))|{length}):
   bpy.context.scene.frame_set(frame)
   for p in target.pose.bones:p.matrix_basis=Matrix.Identity(4)
   bpy.context.view_layer.update()
   for t,s,tc,sc in valid:
    bone=target.pose.bones[t];child=target.pose.bones[tc]
    srcdelta=src.pose.bones[sc].head-src.pose.bones[s].head
    tdelta=child.head-bone.head
    if srcdelta.length<1e-5 or tdelta.length<1e-5:continue
    q=tdelta.normalized().rotation_difference(srcdelta.normalized())
    m=bone.matrix.copy()
    bone.matrix=Matrix.Translation(bone.head)@q.to_matrix().to_4x4()@Matrix.Translation(-bone.head)@m
    bpy.context.view_layer.update()
    bone.keyframe_insert('rotation_quaternion',frame=frame,group=bone.name)
   # all joints kept at rest position; no translated hips or root.
  new.name=action.name.replace('_Armature','')+'_LabV2'
  target.animation_data.action=None
  track=target.animation_data.nla_tracks.new();track.name=new.name;strip=track.strips.new(new.name,0,new);track.mute=True
  print('RETARGET',name,new.name,length,flush=True)
 # Remove source asset objects, keeping only target armature and its mesh.
 for o in list(source_objects):bpy.data.objects.remove(o,do_unlink=True)
 for track in target.animation_data.nla_tracks:track.mute=False
 for p in target.pose.bones:p.matrix_basis=Matrix.Identity(4)
 bpy.context.scene.frame_set(0)
 bpy.ops.export_scene.gltf(filepath=str(out/(name+'.glb')),export_format='GLB',export_animations=True,export_animation_mode='NLA_TRACKS',export_yup=True,export_all_influences=False)
