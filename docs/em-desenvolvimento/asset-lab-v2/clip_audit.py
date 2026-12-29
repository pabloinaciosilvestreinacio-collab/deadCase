"""Sample deformation extents of retargeted candidate using evaluated skin; no gameplay acceptance."""
import bpy,sys,json,math
from pathlib import Path
root=Path(sys.argv[sys.argv.index('--')+1]);out=Path(sys.argv[sys.argv.index('--')+2]);rows=[]
for f in sorted(root.glob('Infectado_*.glb')):
 bpy.ops.wm.read_factory_settings(use_empty=True);bpy.ops.import_scene.gltf(filepath=str(f));rig=next(o for o in bpy.context.scene.objects if o.type=='ARMATURE');objs=[o for o in bpy.context.scene.objects if o.type=='MESH' and any(m.type=='ARMATURE' for m in o.modifiers)]
 rig.animation_data_create()
 for track in rig.animation_data.nla_tracks:track.mute=True
 clips=[]
 for a in bpy.data.actions:
  rig.animation_data.action=a
  frames=[round(a.frame_range[0]+i*(a.frame_range[1]-a.frame_range[0])/8) for i in range(9)]
  samples=[]
  for fr in frames:
   bpy.context.scene.frame_set(fr);dg=bpy.context.evaluated_depsgraph_get();verts=[]
   for obj in objs:
    ev=obj.evaluated_get(dg);me=ev.to_mesh()
    verts.extend(ev.matrix_world@v.co for v in me.vertices);ev.to_mesh_clear()
   bounds=[[min(v[i] for v in verts) for i in range(3)],[max(v[i] for v in verts) for i in range(3)]]
   extent=[bounds[1][i]-bounds[0][i] for i in range(3)]
   assert all(math.isfinite(x) for item in bounds for x in item)
   samples.append({'frame':fr,'floor_m':bounds[0][2],'height_m':extent[2],'width_m':extent[0],'depth_m':extent[1]})
  clips.append({'name':a.name,'samples':samples,'min_floor_m':min(s['floor_m'] for s in samples),'max_floor_m':max(s['floor_m'] for s in samples),'min_height_m':min(s['height_m'] for s in samples),'max_height_m':max(s['height_m'] for s in samples)})
 rows.append({'asset':f.name,'clips':clips})
 print('AUDIT',f.name,[(a['name'],round(a['min_floor_m'],3),round(a['max_floor_m'],3),round(a['min_height_m'],3),round(a['max_height_m'],3)) for a in clips],flush=True)
out.write_text(json.dumps(rows,indent=2))
