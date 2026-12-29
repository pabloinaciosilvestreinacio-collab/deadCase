"""Blender 4.x background; only outputs a NEW candidate, never overwrites input.
blender -b -t 4 -P otimizar_rochas.py -- /path/to/original.gltf /path/to/candidate.glb
"""
import bpy,sys,json
from pathlib import Path
argv=sys.argv[sys.argv.index('--')+1:]
assert len(argv)==2
src,out=map(Path,argv)
assert src.resolve()!=out.resolve() and not out.exists(), "refuse overwrite"
out.parent.mkdir(parents=True,exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(src))
meshes=[o for o in bpy.context.scene.objects if o.type=='MESH']
assert len(meshes)==6, f"Expected six meshes, got {len(meshes)}"
stats=[]
for o in meshes:
 bpy.ops.object.select_all(action='DESELECT')
 o.select_set(True); bpy.context.view_layer.objects.active=o
 before=sum(len(p.vertices)-2 for p in o.data.polygons)
 # Keep object transforms, mesh positions, shared materials and UVs; weld coincident positions
 # before decimation to avoid tearing over glTF vertex duplication.
 bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT'); bpy.ops.mesh.remove_doubles(threshold=.000005); bpy.ops.object.mode_set(mode='OBJECT')
 after_weld=sum(len(p.vertices)-2 for p in o.data.polygons)
 m=o.modifiers.new('DC_RockPilot','DECIMATE');m.ratio=min(1.0,max(0.06,round(before*.22)/max(after_weld,1)))
 bpy.ops.object.modifier_apply(modifier=m.name)
 after=sum(len(p.vertices)-2 for p in o.data.polygons)
 stats.append({"name":o.name,"source_triangles":before,"pilot_triangles":after,"materials":len(o.data.materials),"uv_layers":len(o.data.uv_layers)})
bpy.ops.export_scene.gltf(filepath=str(out),export_format='GLB',export_yup=True)
print('LAB04_PILOT '+json.dumps(stats,ensure_ascii=False),flush=True)
