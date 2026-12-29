import bpy
from mathutils import Vector
from pathlib import Path
root=Path(__file__).resolve().parents[1]
(root/'assets/opt').mkdir(parents=True, exist_ok=True)
jobs=[('camping-first-aid-kit',0.29,6000),('elastic-bandage-roll',0.13,5000)]
for name,target,tris in jobs:
 bpy.ops.wm.read_factory_settings(use_empty=True)
 bpy.ops.import_scene.gltf(filepath=str(root/'assets/mint'/f'{name}.glb'))
 objs=[o for o in bpy.context.scene.objects if o.type=='MESH']
 assert len(objs)==1
 o=objs[0];bpy.context.view_layer.objects.active=o;o.select_set(True)
 bpy.ops.object.transform_apply(location=False,rotation=True,scale=True)
 source_tris=sum(len(p.vertices)-2 for p in o.data.polygons)
 # Weld coincident vertices before reducing, for imported glTF split UVs. Preserve corner UVs.
 bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT'); bpy.ops.mesh.remove_doubles(threshold=0.00001); bpy.ops.object.mode_set(mode='OBJECT')
 m=o.modifiers.new('DC_Lod1','DECIMATE');m.ratio=tris/source_tris
 bpy.ops.object.modifier_apply(modifier=m.name)
 bounds=[o.matrix_world@Vector(c) for c in o.bound_box];lo=Vector(tuple(min(v[i] for v in bounds) for i in range(3)));hi=Vector(tuple(max(v[i] for v in bounds) for i in range(3)))
 scale=target/max(hi-lo)
 # x,y bottom-centered, z up in Blender; glTF exporter Y-up.
 base=Vector(((lo.x+hi.x)*.5,(lo.y+hi.y)*.5,lo.z))
 o.location=(o.location-base)*scale;o.scale*=scale
 bpy.ops.object.transform_apply(location=True,rotation=False,scale=True)
 for img in bpy.data.images:
  if img.size[0]>1024 or img.size[1]>1024:
   f=1024/max(img.size);img.scale(max(1,int(img.size[0]*f)),max(1,int(img.size[1]*f)));img.pack()
 bpy.ops.export_scene.gltf(filepath=str(root/'assets/opt'/f'dc-{name}-pilot.glb'),export_format='GLB',export_yup=True,use_selection=True)
 print('OPT',name,source_tris,'->',sum(len(p.vertices)-2 for p in o.data.polygons), 'longest', target,flush=True)
