import bpy, sys
from mathutils import Vector
from pathlib import Path
src,dst,pilot=map(Path,sys.argv[sys.argv.index('--')+1:])
camera_pos=None
target=None
ortho=None
for file,name in [(src,'base'),(pilot,'piloto')]:
 bpy.ops.wm.read_factory_settings(use_empty=True)
 bpy.ops.import_scene.gltf(filepath=str(file))
 objs=[o for o in bpy.context.scene.objects if o.type=='MESH']
 bounds=[o.matrix_world@Vector(c) for o in objs for c in o.bound_box]
 if target is None:
  lo=Vector(tuple(min(v[i] for v in bounds) for i in range(3)));hi=Vector(tuple(max(v[i] for v in bounds) for i in range(3)))
  target=(lo+hi)*.5
  diam=max(hi-lo)
  camera_pos=target+Vector((.35,-1.25,1.25))*diam
  ortho=diam*1.35
 sc=bpy.context.scene
 sc.render.engine='CYCLES';sc.cycles.samples=32;sc.cycles.use_denoising=False;sc.render.resolution_x=1000;sc.render.resolution_y=620;sc.render.resolution_percentage=100
 sc.world=bpy.data.worlds.new('Ambient');sc.world.use_nodes=True;sc.world.node_tree.nodes['Background'].inputs[0].default_value=(.18,.2,.22,1);sc.world.node_tree.nodes['Background'].inputs[1].default_value=.65
 sc.view_settings.view_transform='AgX'
 def area(n,pos,power,size):
  l=bpy.data.lights.new(n,'AREA');l.energy=power;l.shape='DISK';l.size=size;o=bpy.data.objects.new(n,l);sc.collection.objects.link(o);o.location=target+Vector(pos)*diam;o.rotation_euler=(target-o.location).to_track_quat('-Z','Y').to_euler()
 area('Key',(-.2,-.7,1.4),diam*diam*65,diam*.85);area('Fill',(.7,.4,.9),diam*diam*30,diam*.8)
 cam=bpy.data.cameras.new('Cam');o=bpy.data.objects.new('Cam',cam);sc.collection.objects.link(o);o.location=camera_pos;o.rotation_euler=(target-o.location).to_track_quat('-Z','Y').to_euler();cam.type='ORTHO';cam.ortho_scale=ortho;sc.camera=o
 sc.render.filepath=str(dst/(name+'.png'));bpy.ops.render.render(write_still=True)
