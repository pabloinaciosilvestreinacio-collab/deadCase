"""Render actual GLBs in Blender isolated, using uploaded source geometry. No game integration."""
import bpy,sys,math,json
from pathlib import Path
from mathutils import Vector,Matrix
root=Path(sys.argv[sys.argv.index('--')+1]);out=Path(sys.argv[sys.argv.index('--')+2]);out.mkdir(parents=True,exist_ok=True)
files=[p for p in sorted(root.glob('*.glb')) if not p.stem.startswith('zombie_') or p.stem in ['zombie_cop','zombie_runner','zombie_brute','zombie_bathrobe','zombie_green_sweater','zombie_office_clerk']]
for f in files:
 bpy.ops.wm.read_factory_settings(use_empty=True)
 bpy.ops.import_scene.gltf(filepath=str(f))
 sc=bpy.context.scene
 objs=[o for o in sc.objects if o.type=='MESH' and any(m.type=='ARMATURE' for m in o.modifiers)]
 rig=next((o for o in sc.objects if o.type=='ARMATURE'),None)
 if rig and not f.stem.startswith(('zombie_','Infectado_')):
  # non-production neutral pose for evaluating silhouette and shoulder deformation
  for side in ['L','R']:
   pb=rig.pose.bones.get('Bip01 '+side+' UpperArm');el=rig.pose.bones.get('Bip01 '+side+' Forearm')
   if pb and el:
    cur=(el.head-pb.head).normalized()
    # lower to a relaxed arm, respecting each character's original side.
    world=rig.matrix_world.to_3x3()@cur
    sign=1 if world.x>0 else -1
    target_world=Vector((sign*.26,world.y*.15,-.97)).normalized()
    target=(rig.matrix_world.to_3x3().inverted()@target_world).normalized()
    q=cur.rotation_difference(target)
    pb.matrix=Matrix.Translation(pb.head)@q.to_matrix().to_4x4()@Matrix.Translation(-pb.head)@pb.matrix
    bpy.context.view_layer.update()
 elif rig:
  # use the file's Shamble action, if available.
  action=next((a for a in bpy.data.actions if 'shamble' in a.name.lower()),None)
  if action:
   rig.animation_data_create()
   for track in rig.animation_data.nla_tracks:track.mute=True
   rig.animation_data.action=action
   sc.frame_set(int(action.frame_range[0]+0.35*(action.frame_range[1]-action.frame_range[0])))
   bpy.context.view_layer.update()
 dg=bpy.context.evaluated_depsgraph_get()
 bounds=[]
 for o in objs:
  ev=o.evaluated_get(dg); me=ev.to_mesh()
  bounds.extend(ev.matrix_world@v.co for v in me.vertices)
  ev.to_mesh_clear()
 lo=Vector(tuple(min(v[i] for v in bounds) for i in range(3)));hi=Vector(tuple(max(v[i] for v in bounds) for i in range(3)))
 target=(lo+hi)*.5; h=max(hi.z-lo.z,1)
 sc.render.engine='CYCLES';sc.cycles.samples=16;sc.cycles.use_denoising=False;sc.render.resolution_x=520;sc.render.resolution_y=680;sc.render.resolution_percentage=100
 sc.world=bpy.data.worlds.new('Ambient');sc.world.use_nodes=True;sc.world.node_tree.nodes['Background'].inputs[0].default_value=(.13,.16,.17,1);sc.world.node_tree.nodes['Background'].inputs[1].default_value=.5
 sc.view_settings.view_transform='AgX'
 def area(n,d,power,size):
  l=bpy.data.lights.new(n,'AREA');l.energy=power;l.shape='DISK';l.size=size;o=bpy.data.objects.new(n,l);sc.collection.objects.link(o);o.location=target+Vector(d)*h;o.rotation_euler=(target-o.location).to_track_quat('-Z','Y').to_euler()
 area('Key',(-.3,-1.6,1.6),h*h*125,h*1.15);area('Fill',(1.2,-.1,.9),h*h*65,h*.9);area('Back',(-.4,1.3,.9),h*h*65,h*.8)
 cam=bpy.data.cameras.new('Cam');o=bpy.data.objects.new('Cam',cam);sc.collection.objects.link(o);cam.type='ORTHO';cam.ortho_scale=h*1.12;sc.camera=o
 # Rocketbox importer direction verified in the thumbnails; take BOTH opposite views.
 for name,d in [('a',(.18,-2.5,.09)),('b',(.2,2.5,.09))]:
  if name=='b' and f.stem.startswith('zombie_'):continue
  o.location=target+Vector(d)*h;o.rotation_euler=(target-o.location).to_track_quat('-Z','Y').to_euler()
  sc.render.filepath=str(out/(f.stem+'-'+name+'.png'));bpy.ops.render.render(write_still=True)
 print('RENDER',f.stem,'height',h,'clips',[a.name for a in bpy.data.actions],flush=True)
