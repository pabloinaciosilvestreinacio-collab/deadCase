"""Blender 4.3.2. Gerar piloto isolado usando FBX e TGAs oficiais, fora do jogo."""
import bpy as b
from pathlib import Path
import sys
from mathutils import Matrix, Vector
root=Path(sys.argv[-1]).resolve()
b.ops.wm.read_factory_settings(use_empty=True)
fbx=root/'Security_Female_01.fbx'
if not fbx.exists():
    fbx=root/(root.name+'.fbx')
b.ops.import_scene.fbx(filepath=str(fbx),use_anim=False)
rig=b.data.objects['Bip01']
mesh=next(o for o in b.context.scene.objects if o.type=='MESH')
for mat in mesh.data.materials:
    mat.use_nodes=True
    nodes=mat.node_tree.nodes
    nodes.clear()
    link=mat.node_tree.links.new
    surface=nodes.new('ShaderNodeBsdfPrincipled')
    surface.inputs['Roughness'].default_value=.62
    link(surface.outputs[0],nodes.new('ShaderNodeOutputMaterial').inputs[0])
    for channel in ['color','normal']:
        if channel=='normal' and not (root/(mat.name+'_normal.tga')).exists():
            continue
        tex=nodes.new('ShaderNodeTexImage')
        tex.image=b.data.images.load(str(root/(mat.name+'_'+channel+'.tga')))
        side=1024 if mat.name.endswith(('head','body')) else 512
        if fbx.stem!='Security_Female_01':
            side=512
        if channel=='normal':
            tex.image.colorspace_settings.name='Non-Color'
            tex.image.scale(side,side)
            normal=nodes.new('ShaderNodeNormalMap')
            normal.inputs['Strength'].default_value=.55
            link(tex.outputs[0],normal.inputs['Color'])
            link(normal.outputs[0],surface.inputs['Normal'])
        else:
            tex.image.scale(side,side)
            link(tex.outputs[0],surface.inputs['Base Color'])
            if mat.name.endswith('opacity'):
                mat.surface_render_method='DITHERED'
                link(tex.outputs['Alpha'],surface.inputs['Alpha'])
if __name__=="__main__":
    # Teste de flexão bilateral. Preserva o repouso original do esqueleto.
    for frame,target in [(1,(.224,.044,1.13)),(21,(.244,-.125,1.21)),(41,(.224,.044,1.13))]:
        for side,sign in [('L',1),('R',-1)]:
            for part,child,end in [('UpperArm','Forearm',target),('Forearm','Hand',(.23,-.045,.91) if frame!=21 else (.215,-.355,1.325))]:
                bone=rig.pose.bones['Bip01 '+side+' '+part]
                wrist=rig.pose.bones['Bip01 '+side+' '+child]
                world=rig.matrix_world@bone.matrix
                pos=world.translation
                dest=Vector((sign*end[0],end[1],end[2]))
                rot=(rig.matrix_world@wrist.head-pos).rotation_difference(dest-pos)
                bone.matrix=rig.matrix_world.inverted()@Matrix.Translation(pos)@rot.to_matrix().to_4x4()@Matrix.Translation(-pos)@world
                bone.keyframe_insert('rotation_quaternion',frame=frame)
                b.context.view_layer.update()
    b.context.scene.frame_end=41
    b.ops.export_scene.gltf(filepath=str(root/'piloto.glb'),export_format='GLB',export_force_sampling=True)
