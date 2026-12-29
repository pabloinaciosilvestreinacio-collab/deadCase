"""Rocketbox MIT derivative; rebuild materials at 1K; discard digital prop geometry from police mesh; no rig retarget claimed."""
import bpy,bmesh,sys,json,math
from pathlib import Path
from mathutils import Vector,Matrix
root=Path(sys.argv[sys.argv.index('--')+1]); out=Path(sys.argv[sys.argv.index('--')+2]);out.mkdir(parents=True,exist_ok=True)
summary=[]
for f in sorted(root.rglob('*.fbx')):
 bpy.ops.wm.read_factory_settings(use_empty=True)
 bpy.ops.import_scene.fbx(filepath=str(f),use_image_search=False)
 meshes=[o for o in bpy.context.scene.objects if o.type=='MESH']; rigs=[o for o in bpy.context.scene.objects if o.type=='ARMATURE'];assert len(meshes)==1 and len(rigs)==1
 o=meshes[0];rig=rigs[0];orig=sum(len(p.vertices)-2 for p in o.data.polygons);removed=[]
 if f.stem in ['Police_Female_01','Security_Female_01','Police_Male_02']:
  bm=bmesh.new();bm.from_mesh(o.data)
  idx=[i for i,m in enumerate(o.data.materials) if any(m.name.endswith('_'+x) for x in ['pistol','shotgun','machinegun'])]
  faces=[face for face in bm.faces if face.material_index in idx]
  removed=[o.data.materials[i].name for i in idx];bmesh.ops.delete(bm,geom=faces,context='FACES')
  bm.to_mesh(o.data);bm.free()
  bpy.context.view_layer.objects.active=o
  bpy.ops.object.material_slot_remove_unused()
 matstats=[]
 for m in o.data.materials:
  m.use_nodes=True;n=m.node_tree.nodes;n.clear();links=m.node_tree.links
  bs=n.new('ShaderNodeBsdfPrincipled');dest=n.new('ShaderNodeOutputMaterial');links.new(bs.outputs['BSDF'],dest.inputs['Surface'])
  bs.inputs['Metallic'].default_value=0;bs.inputs['Roughness'].default_value=.8
  textures=f.parent.parent/'Textures'
  for suffix in ['color','normal']:
   path=textures/(m.name+'_'+suffix+'.tga')
   if not path.exists():
    if suffix=='color':raise RuntimeError(str(path))
    continue
   img=bpy.data.images.load(str(path),check_existing=False)
   img.name=m.name+'_'+suffix
   if suffix=='normal':img.colorspace_settings.name='Non-Color'
   w,h=img.size;scale=min(1,1024/max(w,h));img.scale(max(1,round(w*scale)),max(1,round(h*scale)))
   # convert TGA to PNG for glTF; pack final image.
   img.file_format='PNG';img.filepath_raw=str(out/(img.name+'.png'));img.save();img.pack()
   tex=n.new('ShaderNodeTexImage');tex.image=img
   if suffix=='color':
    links.new(tex.outputs['Color'],bs.inputs['Base Color'])
    if m.name.endswith('_opacity'):
     links.new(tex.outputs['Alpha'],bs.inputs['Alpha']);m.surface_render_method='DITHERED'
   else:
    normal=n.new('ShaderNodeNormalMap');normal.inputs['Strength'].default_value=.75
    links.new(tex.outputs['Color'],normal.inputs['Color']);links.new(normal.outputs['Normal'],bs.inputs['Normal'])
  matstats.append(m.name)
 # Normalize the FBX centimetre rig: bake original world transforms into rest bones and mesh.
 # This fixes the first Godot run's incorrect 0.01-scaled MeshInstance bounds.
 bpy.context.view_layer.update()
 rw=rig.matrix_world.copy();mw=o.matrix_world.copy()
 rig.data.transform(rw)
 rig.matrix_world=Matrix.Identity(4)
 o.data.transform(mw)
 o.parent=rig;o.matrix_parent_inverse=Matrix.Identity(4);o.matrix_basis=Matrix.Identity(4)
 for e in list(bpy.context.scene.objects):
  if e not in [rig,o] and e.type=='EMPTY':bpy.data.objects.remove(e,do_unlink=True)
 bpy.context.view_layer.update()
 # Drop unused imported images/materials to prevent external missing pointers.
 for im in list(bpy.data.images):
  if not im.packed_file and im.users==0:bpy.data.images.remove(im)
 # Preserve rest skeleton and weighted geometry. No synthetic animation in exports.
 rig.animation_data_clear();o.animation_data_clear()
 dst=out/(f.stem+'.glb')
 bpy.ops.export_scene.gltf(filepath=str(dst),export_format='GLB',export_animations=False,export_yup=True,export_image_format='AUTO',export_all_influences=False,export_apply=False)
 summary.append({'model':f.stem,'source_tris':orig,'export_tris':sum(len(p.vertices)-2 for p in o.data.polygons),'bones':len(rig.data.bones),'height_m':o.dimensions.z,'materials':matstats,'removed_prop_materials':removed,'bone_names':[b.name for b in rig.data.bones]})
 print('CONVERTED',summary[-1],flush=True)
(out/'conversion.json').write_text(json.dumps(summary,indent=2))
