import bpy, math
from pathlib import Path
bpy.ops.object.select_all(action="SELECT")
bpy.ops.object.delete(use_global=False)
def material(name, color, metallic, rough):
    m=bpy.data.materials.new(name)
    m.diffuse_color=(*color,1)
    m.use_nodes=True
    b=m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value=(*color,1)
    b.inputs["Metallic"].default_value=metallic
    b.inputs["Roughness"].default_value=rough
    return m
metal=material("Aço pintado",(.12,.15,.14),.55,.72)
cloth=material("Colchão",(.43,.43,.36),0,.94)
linen=material("Linho",(.57,.55,.47),0,.95)
cover=material("Cobertor",(.16,.22,.19),0,.95)
def box(name,loc,size,mat,bevel):
    bpy.ops.mesh.primitive_cube_add(size=1,location=loc)
    o=bpy.context.object; o.name=name; o.dimensions=size
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
    m=o.modifiers.new("Bordas","BEVEL"); m.width=bevel; m.segments=3
    bpy.ops.object.modifier_apply(modifier=m.name)
    o.data.materials.append(mat)
    for p in o.data.polygons: p.use_smooth=True
    m=o.modifiers.new("Normais","WEIGHTED_NORMAL")
    bpy.ops.object.modifier_apply(modifier=m.name)
for z in (-.57,.57):
    box("Longarina",(0,z,.53),(2.98,.065,.10),metal,.025)
    for x in (-1.34,1.34):
        box("Pé",(x,z,.28),(.075,.075,.53),metal,.025)
        box("Sapata",(x,z,.045),(.13,.13,.09),metal,.04)
for x,h in ((-1.46,1.15),(1.46,.86)):
    box("Travessa",(x,0,.55),(.075,1.20,.09),metal,.02)
    box("Corrimão",(x,0,h),(.065,1.22,.065),metal,.025)
    for j in range(5):
        box("Grade",(x,-.48+j*.24,(h+.55)/2),(.035,.035,h-.55),metal,.015)
box("Colchão",(0,0,.715),(2.85,1.15,.21),cloth,.09)
box("Travesseiro",(-1.05,0,.86),(.48,.82,.15),linen,.07)
box("Dobra do cobertor",(.53,0,.837),(1.35,1.12,.055),cover,.025)
# Uma dobra estreita acompanha a borda do tecido.
box("Bainha",(-.10,0,.862),(.075,1.11,.035),cover,.015)
out=Path(__file__).resolve().parents[2]/"assets/environment/leito.glb"
bpy.ops.export_scene.gltf(filepath=str(out),export_format="GLB")
