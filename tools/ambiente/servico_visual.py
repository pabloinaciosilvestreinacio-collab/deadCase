"""Blender 4.3.2. Converter apenas a silhueta externa A da cena CC0 em um prop estático."""
from pathlib import Path
import bpy as b
from math import pi
import sys

source=Path(sys.argv[-1])
root=Path(__file__).resolve().parents[2]
b.ops.wm.read_factory_settings(use_empty=True)
b.ops.import_scene.gltf(filepath=str(source))
b.ops.object.select_all(action='DESELECT')
parts=[o for o in b.context.scene.objects if o.type=='MESH' and o.name.endswith('_a')]
assert len(parts)==4
for obj in parts:
    obj.select_set(True)
b.context.view_layer.objects.active=parts[0]
b.ops.object.join()
prop=b.context.object
prop.name='ServicoVisual'
b.ops.object.transform_apply(location=True,rotation=True,scale=True)
prop.rotation_mode='XYZ'
prop.rotation_euler.z=pi/2
prop.location.z=-.023
b.ops.object.transform_apply(location=True,rotation=True,scale=True)
mod=prop.modifiers.new("TPS","DECIMATE")
mod.ratio=.54
b.ops.object.modifier_apply(modifier=mod.name)
for image in b.data.images:
    if image.size[0]>512:
        image.scale(512,512)
b.ops.export_scene.gltf(filepath=str(root/'assets/environment/servico_visual.glb'),export_format='GLB',use_selection=True,export_animations=False)
