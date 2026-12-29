"""Build low-poly candidates from CC0 props, preserving object partitions and materials, render originals vs candidates."""
import bpy,sys,json
from pathlib import Path
from mathutils import Vector
root=Path(sys.argv[sys.argv.index('--')+1]);out=Path(sys.argv[sys.argv.index('--')+2]);out.mkdir(parents=True,exist_ok=True)
stats=[]
targets={'old_bed_frame':12000,'wheelchair_01':14000,'vintage_radio_transceiver':10000}
def tris(o):return sum(len(p.vertices)-2 for p in o.data.polygons)
def render(file):
 sc=bpy.context.scene;objs=[o for o in sc.objects if o.type=='MESH']
 bs=[o.matrix_world@Vector(c) for o in objs for c in o.bound_box]
 lo=Vector(tuple(min(v[i] for v in bs) for i in range(3)));hi=Vector(tuple(max(v[i] for v in bs) for i in range(3)));target=(lo+hi)*.5;size=max(hi-lo)
 sc.render.engine='CYCLES';sc.cycles.samples=16;sc.cycles.use_denoising=False;sc.render.resolution_x=560;sc.render.resolution_y=420;sc.render.resolution_percentage=100
 sc.world=bpy.data.worlds.new('Ambient');sc.world.use_nodes=True;sc.world.node_tree.nodes['Background'].inputs[0].default_value=(.15,.18,.19,1);sc.world.node_tree.nodes['Background'].inputs[1].default_value=.65;sc.view_settings.view_transform='AgX'
 def area(n,d,power,s):
  l=bpy.data.lights.new(n,'AREA');l.energy=power;l.shape='DISK';l.size=s;ob=bpy.data.objects.new(n,l);sc.collection.objects.link(ob);ob.location=target+Vector(d)*size;ob.rotation_euler=(target-ob.location).to_track_quat('-Z','Y').to_euler()
 area('Key',(-.5,-1.2,1.6),size**2*100,size);area('Fill',(1.2,.3,.8),size**2*70,size*.9)
 cam=bpy.data.cameras.new('Cam');ob=bpy.data.objects.new('Cam',cam);sc.collection.objects.link(ob);ob.location=target+Vector((1.2,-2.2,1.5))*size;ob.rotation_euler=(target-ob.location).to_track_quat('-Z','Y').to_euler();cam.type='ORTHO';cam.ortho_scale=size*1.5;sc.camera=ob
 sc.render.filepath=str(file);bpy.ops.render.render(write_still=True)
for f in sorted(root.rglob('*.gltf')):
 key=f.parent.name
 bpy.ops.wm.read_factory_settings(use_empty=True);bpy.ops.import_scene.gltf(filepath=str(f))
 meshes=[o for o in bpy.context.scene.objects if o.type=='MESH'];before=sum(map(tris,meshes));names=[o.name for o in meshes]
 render(out/(key+'-base.png'))
 for o in list(bpy.context.scene.objects):
  if o.type in ['LIGHT','CAMERA']:bpy.data.objects.remove(o,do_unlink=True)
 if key not in targets:stats.append({'asset':key,'source':before,'candidate':None,'meshes':names});continue
 ratio=targets[key]/before
 for o in meshes:
  orig=tris(o)
  if orig<250:continue
  bpy.ops.object.select_all(action='DESELECT');o.select_set(True);bpy.context.view_layer.objects.active=o
  bpy.ops.object.mode_set(mode='EDIT');bpy.ops.mesh.select_all(action='SELECT');bpy.ops.mesh.remove_doubles(threshold=.000005);bpy.ops.object.mode_set(mode='OBJECT')
  mod=o.modifiers.new('LabV2_Candidate','DECIMATE');mod.ratio=min(1,max(.08,orig*ratio/max(tris(o),1)));bpy.ops.object.modifier_apply(modifier=mod.name)
 candidate=sum(map(tris,meshes));bpy.ops.export_scene.gltf(filepath=str(out/(key+'-pilot.glb')),export_format='GLB',export_yup=True)
 render(out/(key+'-pilot.png'))
 stats.append({'asset':key,'source':before,'candidate':candidate,'meshes':names});print('PROP',stats[-1],flush=True)
(out/'prop_conversion.json').write_text(json.dumps(stats,indent=2))
