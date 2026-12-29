"""Blender 4.3.2. Decima só as seis malhas da margem. Reutiliza material e mapas CC0."""
import bpy as b
import bmesh, json, tempfile
from pathlib import Path
folder = Path(__file__).resolve().parents[2]/'assets/models/polyhaven/rock_moss_set_01'
src = folder/'rock_moss_set_01_1k.gltf'
out = folder/'margem.gltf'
source = json.loads(src.read_text())
b.ops.wm.read_factory_settings(use_empty=True)
b.ops.import_scene.gltf(filepath=str(src))
for obj in b.context.scene.objects:
    if obj.type!='MESH':
        continue
    mesh = obj.data
    work = bmesh.new()
    work.from_mesh(mesh)
    bmesh.ops.remove_doubles(work,verts=work.verts[:],dist=.000005)
    work.to_mesh(mesh)
    work.free()
    obj.modifiers.new('Margem','DECIMATE').ratio=.22
    mesh.materials.clear()
with tempfile.TemporaryDirectory() as tmp:
    path=Path(tmp)/out.name
    b.ops.export_scene.gltf(filepath=str(path),export_format='GLTF_SEPARATE',export_apply=True)
    result=json.loads(path.read_text())
    assert len(result['meshes'])==len(source['meshes'])==6
    for key in ['materials','images','samplers','textures','extensionsUsed','extensionsRequired']:
        if key in source:
            result[key]=source[key]
    total=0
    for mesh in result['meshes']:
        for prim in mesh['primitives']:
            assert 'TEXCOORD_0' in prim['attributes']
            prim['material']=0
            total+=result['accessors'][prim['indices']]['count']//3
    print('Triângulos da margem',total)
    out.write_text(json.dumps(result,indent=2)+'\n')
    out.with_suffix('.bin').write_bytes(path.with_suffix('.bin').read_bytes())
