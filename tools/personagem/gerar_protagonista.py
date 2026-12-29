"""Gera o GLB da protagonista com Blender 4.5 e fontes MakeHuman CC0.

Execute com blender -b -P tools/personagem/gerar_protagonista.py.
"""
import json
import math
import os
from pathlib import Path

import bpy
from mathutils import Quaternion, Vector

ROOT = Path(__file__).resolve().parents[2]
SOURCE = Path(__file__).resolve().parent / "fonte"
VARIANT = os.environ.get("DEADCASE_VARIANT", "protagonista")
SUITS = {"stalker":"male_casualsuit03", "brute":"male_casualsuit05"}
CAST = {"paciente": ("seated",), "parceiro": ("idle","walk")}
if VARIANT not in ("protagonista", "sobrevivente", "infectado", *SUITS, *CAST):
    raise ValueError(VARIANT)
OUTPUT = ROOT / f"assets/characters/{VARIANT}/{VARIANT}.glb"
SCALE = 1.85 / 16.9455
FLOOR = -8.4488

bpy.ops.object.select_all(action="SELECT")
bpy.ops.object.delete(use_global=False)

vertices, uv, faces = [], [], []
group = ""
for line in (SOURCE / "base.obj").read_text(encoding="utf-8").splitlines():
    parts = line.split()
    if not parts:
        continue
    if parts[0] == "v":
        vertices.append(Vector(tuple(map(float, parts[1:4]))))
    elif parts[0] == "vt":
        uv.append(tuple(map(float, parts[1:3])))
    elif parts[0] == "g":
        group = parts[1]
    elif parts[0] == "f" and group in {
        "body", "helper-l-eye", "helper-r-eye", "helper-upper-teeth",
        "helper-lower-teeth", "helper-l-eyelashes-1", "helper-r-eyelashes-1",
        "helper-l-eyelashes-2", "helper-r-eyelashes-2",
    }:
        faces.append((group, [(int(p.split("/")[0])-1, int(p.split("/")[1])-1)
                              for p in parts[1:]]))

def convert(v):
    head = max(0.0, min(1.0, (v.y-6.3)/0.8))
    if VARIANT in SUITS:
        shoulder = max(0, 1 - abs(v.y-4.2)/4)
        robust = VARIANT == "brute"
        x = v.x * (1 + (.085 if robust else -.06)*shoulder + (.045 if robust else -.055)*head)
        z = v.z * (1 + (.14 if robust else -.08)*shoulder)
    elif VARIANT == "infectado":
        x = v.x * (0.92 + 0.15*head)
        z = v.z * (0.97 + 0.05*head)
    elif VARIANT in CAST:
        x = v.x * (1.0 + (.036 if VARIANT == "parceiro" else -.04)*head)
        z = v.z * (1.0 + (.02 if VARIANT == "parceiro" else -.03)*head)
    elif VARIANT == "sobrevivente":
        x = v.x * (1.03 - 0.10*head)
        z = v.z * (1.0 + 0.07*head)
    else:
        x, z = v.x, v.z
    return Vector((x * SCALE, -z * SCALE, (v.y - FLOOR) * SCALE))

positions = [convert(v) for v in vertices]
skel = json.loads((SOURCE / "default.mhskel").read_text(encoding="utf-8"))
weights = json.loads((SOURCE / "default_weights.mhw").read_text(encoding="utf-8"))["weights"]
bones = skel["bones"]
keep = {"root", "spine05", "spine02", "spine01", "neck01", "head"}
for side in (".L", ".R"):
    keep.update(n + side for n in ("upperleg01", "lowerleg01", "foot",
                                   "upperarm01", "lowerarm01", "wrist"))

def joint(name):
    ids = skel["joints"][name]
    return sum((positions[i] for i in ids), Vector()) / len(ids)

def parent_kept(name):
    while name and name not in keep:
        name = bones[name]["parent"]
    return name

arm_data = bpy.data.armatures.new("Esqueleto")
arm = bpy.data.objects.new("Esqueleto", arm_data)
bpy.context.collection.objects.link(arm)
bpy.context.view_layer.objects.active = arm
arm.select_set(True)
bpy.ops.object.mode_set(mode="EDIT")
for name in sorted(keep):
    b = arm_data.edit_bones.new(name)
    b.head = joint(bones[name]["head"])
    b.tail = joint(bones[name]["tail"])
    if (b.tail - b.head).length < 0.005:
        b.tail = b.head + Vector((0, 0, 0.04))
for name in sorted(keep):
    parent = parent_kept(bones[name]["parent"])
    if parent:
        arm_data.edit_bones[name].parent = arm_data.edit_bones[parent]
bpy.ops.object.mode_set(mode="OBJECT")

influences = [{} for _ in vertices]
for name, entries in weights.items():
    dest = parent_kept(name)
    if dest:
        for index, weight in entries:
            influences[index][dest] = influences[index].get(dest, 0.0) + weight
for i, entry in enumerate(influences):
    ranked = sorted(entry.items(), key=lambda item: item[1], reverse=True)[:4]
    total = sum(w for _, w in ranked)
    influences[i] = [(n, w / total) for n, w in ranked] if total else [("head", 1.0)]

def material(name, color, rough):
    mat = bpy.data.materials.new(name)
    mat.diffuse_color = (*color, 1)
    mat.use_nodes = True
    bs = mat.node_tree.nodes.get("Principled BSDF")
    bs.inputs["Base Color"].default_value = (*color, 1)
    bs.inputs["Roughness"].default_value = rough
    return mat

materials = {
    "Pele": material("Pele", (0.31, 0.27, 0.22) if VARIANT in ("infectado", *SUITS) else (0.49, 0.30, 0.22), 0.78),
    "Jaqueta": material("Algodão verde gasto", (0.115, 0.135, 0.085), 0.91),
    "Calca": material("Sarja escura", (0.075, 0.086, 0.082), 0.93),
    "Botas": material("Couro escuro", (0.055, 0.038, 0.026), 0.65),
    "Cabelo": material("Cabelo castanho", (0.045, 0.027, 0.018), 0.85),
    "Olhos": material("Esclera", (0.72, 0.67, 0.59), 0.36),
    "Dentes": material("Dentes", (0.65, 0.57, 0.44), 0.65),
    "Mochila": material("Lona da mochila", (0.12, 0.095, 0.058), 0.9),
}

# Normais da superfície para afastar tecido e cabelo da pele.
body_faces = [f for g, f in faces if g == "body"]
tmp = bpy.data.meshes.new("normais")
tmp.from_pydata(positions, [], [[i for i, _ in f] for f in body_faces])
tmp.update()
normals = [v.normal.copy() for v in tmp.vertices]
bpy.data.meshes.remove(tmp)
# Ajuste local da cabeça depois da montagem do rig para preservar pivôs.
PATROL = SOURCE / "patrulha"
if VARIANT == "protagonista":
    profile = os.environ.get("DEADCASE_FACE", "caucasian")
    rise = {"caucasian": .50, "asian": 1.505}[profile]
    for line in (PATROL / (profile + ".target")).read_text().splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        index, dx, dy, dz = line.split()
        i = int(index)
        t = max(0., min(1., (vertices[i].y-5.85)/.52))
        positions[i] += Vector((float(dx), -float(dz), float(dy)+rise))*SCALE*t*t*(3-2*t)
    skin = materials["Pele"]
    nodes = skin.node_tree.nodes
    diffuse = nodes.new("ShaderNodeTexImage")
    diffuse.image = bpy.data.images.load(str(PATROL / "Sardas.jpg"))
    diffuse.image.pack()
    bsdf = nodes.get("Principled BSDF")
    bsdf.inputs["Roughness"].default_value = .58
    skin.node_tree.links.new(diffuse.outputs["Color"], bsdf.inputs["Base Color"])

layers = {key: [] for key in materials}
arm_segments = []
for side in (".L", ".R"):
    shoulder = joint(bones["upperarm01"+side]["head"])
    elbow = joint(bones["lowerarm01"+side]["head"])
    wrist = joint(bones["wrist"+side]["head"])
    arm_segments.extend(((shoulder, elbow), (elbow, wrist)))

def in_sleeve(point):
    for start, end in arm_segments:
        axis = end - start
        t = (point - start).dot(axis) / axis.length_squared
        if 0 <= t <= 0.96 and (point - (start + axis*t)).length < 0.105:
            return True
    return False

for g, face in faces:
    center = sum((vertices[i] for i, _ in face), Vector()) / len(face)
    x, y, z = center
    if VARIANT in ("protagonista", *SUITS, *CAST) and "eye" in g and "lash" not in g:
        continue
    if g != "body":
        layer = "Olhos" if "eye" in g and "lash" not in g else ("Cabelo" if "lash" in g else "Dentes")
    else:
        if (-0.65 < y < 5.88 and abs(x) < 2.5) or y <= -0.65:
            continue
        if VARIANT not in ("protagonista", *SUITS, *CAST) and y > 6.7 and y > 7.78 - max(0, 0.8-z) * 0.65:
            layer = "Cabelo"
        else:
            layer = "Pele"
    layers[layer].append(face)

def add_layer(name, selected, offset):
    if not selected:
        return
    mesh = bpy.data.meshes.new(name)
    coords = [p + normals[i] * offset for i, p in enumerate(positions)]
    mesh.from_pydata(coords, [], [[i for i, _ in f] for f in selected])
    mesh.update()
    uv_layer = mesh.uv_layers.new(name="UVMap")
    for poly, face in zip(mesh.polygons, selected):
        poly.use_smooth = True
        for loop, (_, tex) in zip(poly.loop_indices, face):
            uv_layer.data[loop].uv = uv[tex]
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    obj.data.materials.append(materials[name])
    obj.parent = arm
    mod = obj.modifiers.new("Deformação", "ARMATURE")
    mod.object = arm
    groups = {n: obj.vertex_groups.new(name=n) for n in sorted(keep)}
    used = {i for f in selected for i, _ in f}
    for i in used:
        for n, w in influences[i]:
            groups[n].add([i], w, "REPLACE")

for name in ("Pele", "Olhos", "Dentes", "Cabelo"):
    add_layer(name, layers[name], 0.0)

def skin_surface(name, coords, polys, vertex_weights, mat):
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(coords, [], polys)
    mesh.update()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    obj.parent = arm
    obj.data.materials.append(materials[mat])
    for poly in mesh.polygons:
        poly.use_smooth = True
    groups = {}
    for i, pairs in enumerate(vertex_weights):
        for bone, weight in pairs:
            if weight <= 0:
                continue
            if bone not in groups:
                groups[bone] = obj.vertex_groups.new(name=bone)
            groups[bone].add([i], weight, "REPLACE")
    mod = obj.modifiers.new("Deformação", "ARMATURE")
    mod.object = arm
    return obj

def add_garment(folder, name, texture, mat):
    directory = SOURCE / "vestuario" / folder
    obj_file = next(directory.glob("*.obj"))
    mhclo = next(directory.glob("*.mhclo"))
    mappings = []
    offsets = []
    in_verts = False
    for line in mhclo.read_text(encoding="utf-8-sig").splitlines():
        fields = line.split()
        if not fields or fields[0].startswith("#"):
            continue
        if fields[0] == "verts":
            in_verts = True
            continue
        if in_verts and fields[0] != "material":
            if not fields[0].lstrip("-").isdigit():
                break
            if len(fields) >= 9:
                dx,dy,dz = map(float, fields[6:9])
                offsets.append(Vector((dx,-dz,dy))*SCALE)
                mappings.append(([int(v) for v in fields[:3]], [float(v) for v in fields[3:6]]))
            else:
                offsets.append(Vector())
                mappings.append(([int(fields[0])], [1.0]))
    coords, texcoords, polygons, poly_uv = [], [], [], []
    for line in obj_file.read_text(encoding="utf-8-sig").splitlines():
        fields = line.split()
        if not fields:
            continue
        if fields[0] == "v":
            coords.append(convert(Vector(tuple(map(float, fields[1:4])))))
        elif fields[0] == "vt":
            texcoords.append(tuple(map(float, fields[1:3])))
        elif fields[0] == "f":
            corners = [v.split("/") for v in fields[1:]]
            polygons.append([int(v[0])-1 for v in corners])
            poly_uv.append([int(v[1])-1 if len(v)>1 and v[1] else 0 for v in corners])
    if len(coords) != len(mappings):
        raise ValueError(f"{name}: {len(coords)} vertices / {len(mappings)} mappings")
    facial = name in ("Curto", "Rabo", "Sobrancelha", "Olho")
    if facial:
        for i,(indices,bary) in enumerate(mappings):
            coords[i] = offsets[i] + sum((positions[k]*w for k,w in zip(indices,bary)), Vector())
            if name == "Sobrancelha":
                coords[i].z = 1.738 + (coords[i].z-1.738)*.75
            if name == "Rabo":
                # Encurtar o rabo de cavalo e afastá-lo das alças.
                pt = coords[i]
                pt.x *= 1.035
                pt.z += .004 + max(0.,1.69-pt.z)*.52
                pt.y += max(0.,1.7-pt.z)*.44
    if name == "Camisa" and VARIANT == "protagonista":
        for pt in coords:
            t = min(1.,max(0.,(abs(pt.x)-.16)/.16))
            pt.x *= 1-.076*t
            pt.z -= .014*t
            pt.y += .006*math.sin(pt.z*103+pt.x*31)*t
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(coords, [], polygons)
    mesh.update()
    uvmap = mesh.uv_layers.new(name="UVMap")
    for poly, indices in zip(mesh.polygons, poly_uv):
        poly.use_smooth = True
        for loop, index in zip(poly.loop_indices, indices):
            if texcoords:
                uvmap.data[loop].uv = texcoords[index]
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    obj.parent = arm
    surface = materials[mat]
    image = bpy.data.images.load(str(directory / texture), check_existing=True)
    if VARIANT in (*SUITS, *CAST) and name == "Botas":
        image.scale(512,512)
    elif VARIANT in CAST and max(image.size) > 1024:
        image.scale(1024,1024)
    image.pack()
    nodes = surface.node_tree.nodes
    tex = nodes.new("ShaderNodeTexImage")
    tex.image = image
    surface.node_tree.links.new(tex.outputs["Color"], nodes.get("Principled BSDF").inputs["Base Color"])
    obj.data.materials.append(surface)
    groups = {n: obj.vertex_groups.new(name=n) for n in sorted(keep)}
    if name in ("Curto","Rabo", "Sobrancelha"):
        surface.use_backface_culling = False
        threshold = nodes.new("ShaderNodeMath")
        threshold.operation = "GREATER_THAN"
        threshold.inputs[1].default_value = .18
        surface.node_tree.links.new(tex.outputs["Alpha"], threshold.inputs[0])
        surface.node_tree.links.new(threshold.outputs[0], nodes.get("Principled BSDF").inputs["Alpha"])
    for i, (indices, bary) in enumerate(mappings):
        if facial:
            groups["head"].add([i], 1., "REPLACE")
            continue
        combined = {}
        for index, factor in zip(indices, bary):
            for bone, weight in influences[index]:
                combined[bone] = combined.get(bone, 0) + max(0, factor) * weight
        ranked = sorted(combined.items(), key=lambda pair: pair[1], reverse=True)[:4]
        total = sum(w for _, w in ranked)
        for bone, weight in ranked:
            if total and weight:
                groups[bone].add([i], weight/total, "REPLACE")
    mod = obj.modifiers.new("Deformacao", "ARMATURE")
    mod.object = arm

if VARIANT in ("protagonista", *SUITS, *CAST):
    materials["Pelos"] = material("Pelos", (.04,.03,.02), .7)
    add_garment("sobrancelha","Sobrancelha","eyebrow001.png","Pelos")
    add_garment("olhos","Olho","Castanho.png","Olhos")
    materials["Fios"] = material("Fios", (.07,.04,.02), .68)
    if VARIANT == "protagonista":
        add_garment("rabo", "Rabo", "Fios.png", "Fios")
    else:
        add_garment("short01" if VARIANT in ("brute","parceiro") else "short04", "Curto", "Fios.png", "Fios")
if VARIANT in SUITS:
    add_garment(SUITS[VARIANT], "Traje", "tecido.jpg", "Jaqueta")
else:
    shirt = {"paciente":"Polo_Sobrevivente.png", "parceiro":"Polo_Patrulha.png", "protagonista": "Polo_Patrulha.png", "sobrevivente": "Polo_Sobrevivente.png", "infectado": "Polo_Infectado.png"}[VARIANT]
    add_garment("polo", "Camisa", shirt, "Jaqueta")
    add_garment("calca", "Calca", "Pants_wool.png", "Calca")
add_garment("botas", "Botas", "BootsAnkleM.png", "Botas")


# Detalhes de superfície e olhos, presos ao osso da cabeça.
def head_detail(name, location, scale, mat):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=20, ring_count=12, location=location)
    obj = bpy.context.object
    obj.name = name
    obj.scale = scale
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    obj.parent = arm
    obj.data.materials.append(mat)
    for poly in obj.data.polygons:
        poly.use_smooth = True
    vg = obj.vertex_groups.new(name="head")
    vg.add(list(range(len(obj.data.vertices))), 1.0, "REPLACE")
    mod = obj.modifiers.new("Deformacao", "ARMATURE")
    mod.object = arm

iris = material("Iris castanho", (0.055, 0.036, 0.019), 0.32)
pupil = material("Pupila", (0.008, 0.006, 0.004), 0.22)
for sign in (-1, 1):
    eye = convert(Vector((sign * .3077, 7.284, 1.390)))
    if VARIANT not in ("protagonista", *SUITS, *CAST):
        head_detail("Iris", eye, (.0067, .0025, .0067), iris)
        head_detail("Pupila", eye + Vector((0, -.002, 0)), (.003, .0015, .003), pupil)
for key, scale, strength in (("Pele", 170, .12), ("Cabelo", 190, .35)):
    mat = materials[key]
    nodes = mat.node_tree.nodes
    if key == "Pele" and VARIANT == "protagonista":
        tex = nodes.new("ShaderNodeTexImage")
        tex.image = bpy.data.images.load(str(PATROL / "Relevo.png"))
        tex.image.colorspace_settings.name = "Non-Color"
        tex.image.pack()
        normal = nodes.new("ShaderNodeNormalMap")
        normal.inputs["Strength"].default_value = .36
        mat.node_tree.links.new(tex.outputs["Color"], normal.inputs["Color"])
        mat.node_tree.links.new(normal.outputs["Normal"], nodes.get("Principled BSDF").inputs["Normal"])
        continue
    noise = nodes.new("ShaderNodeTexNoise")
    noise.inputs["Scale"].default_value = scale
    bump = nodes.new("ShaderNodeBump")
    bump.inputs["Strength"].default_value = strength
    bump.inputs["Distance"].default_value = .002
    mat.node_tree.links.new(noise.outputs["Fac"], bump.inputs["Height"])
    mat.node_tree.links.new(bump.outputs["Normal"], nodes.get("Principled BSDF").inputs["Normal"])

# Mochila e alças em lona, vinculadas ao tronco.
def pack_piece(name, loc, size, bevel):
    bpy.ops.mesh.primitive_cube_add(size=1, location=loc)
    obj = bpy.context.object
    obj.name = name
    obj.dimensions = size
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    edge = obj.modifiers.new("Bordas", "BEVEL")
    edge.width = bevel
    edge.segments = 4
    bpy.ops.object.modifier_apply(modifier=edge.name)
    obj.data.materials.append(materials["Mochila"])
    obj.parent = arm
    vg = obj.vertex_groups.new(name="spine01")
    vg.add(list(range(len(obj.data.vertices))), 1.0, "REPLACE")
    mod = obj.modifiers.new("Deformacao", "ARMATURE")
    mod.object = arm
def patrol_kit():
    # Perfis horizontais superelípticos, em mm. Uma superfície por material.
    palette = {
        "Nylon": (.047,.064,.079), "Fita": (.019,.024,.028),
        "Cordura": (.116,.128,.099), "Vivo": (.22,.209,.157),
        "Refletivo": (.85,.83,.69), "Distintivo": (.62,.39,.12),
    }
    batches = {}
    for name, color in palette.items():
        materials[name] = material(name, color, .42 if name == "Distintivo" else .82)
        batches[name] = ([], [], [])

    def loft(mat, rows, bone="spine01", power=.56, count=24):
        coords, polys, weights = batches[mat]
        start = len(coords)
        for j, (z,x,y,w,d) in enumerate(rows):
            for i in range(count):
                a = math.tau*i/count
                u,v = math.cos(a), math.sin(a)
                delta = .013*math.sin(5*a+j) if mat == "Cordura" else 0
                coords.append(((x+w*math.copysign(abs(u)**power,u))/1000,
                               (y+d*math.copysign(abs(v)**power,v)*(1+delta))/1000,z/1000))
                weights.append([(bone,1.)])
                if j:
                    k = start+(j-1)*count
                    p,q = k+i,k+(i+1)%count
                    polys.append((p,q,q+count,p+count))
        polys.extend([tuple(reversed(range(start,start+count))),
                      tuple(range(len(coords)-count,len(coords)))])

    def pad(mat,x,y,z,w,d,h,bone="spine01"):
        loft(mat,[(z+t*h,x,y,w*r,d*r) for t,r in
                  [(-1,.8),(-.84,1),(.84,1),(1,.8)]],bone,.32,8)

    # Colete, cós e porta-algemas.
    loft("Nylon",[(1120,0,-31,179,131),(1160,0,-35,186,138),
                  (1270,0,-40,179,141),(1390,0,-38,198,152),
                  (1460,0,-34,185,147),(1510,0,-32,146,123)],power=.82)
    loft("Fita",[(1040,0,-22,193,151),(1103,0,-25,192,149)],"spine05",.88)
    pad("Vivo",0,-178,1074,39,9,21,"spine05")
    for s in (-1,1):
        pad("Fita",s*151,-131,1060,41,32,73,"spine05")
        pad("Nylon",s*151,-156,1091,40,13,31,"spine05")
        pad("Vivo",s*151,-169,1085,6,3,6,"spine05")
        for side in (-1,1):
            loft("Fita",[(1080,s*163,side*100,22,12),(1300,s*139,side*155,24,14),
                         (1460,s*128,side*144,27,16),(1550,s*124,side*129,26,20),
                         (1616,s*121,side*70,25,23),(1634,s*120,0,23,25)])
        pad("Nylon",s*74,-184,1235,57,13,59)
        pad("Fita",s*74,-199,1260,58,5,18)
        pad("Vivo",s*74,-205,1258,5,2,5)
        for edge in (-1,1):
            pad("Fita",s*74+edge*49,-197,1211,1.6,2,31)
    # Rádio analógico, grade e antena.
    pad("Fita",-131,-181,1412,38,24,62)
    pad("Fita",-152,-176,1516,5,5,54)
    for z in range(1392,1444,9):
        pad("Vivo",-131,-206,z,25,2,1.6)
    loft("Distintivo",[(1350,110,-191,3,3),(1377,110,-190,32,8),
                       (1424,110,-184,34,9),(1431,110,-182,19,6)])
    pad("Nylon",110,-199,1396,16,3,15)
    # Mochila flexível, bolso frontal e fitas de compressão.
    loft("Cordura",[(1080,0,160,119,56),(1100,0,164,158,87),
                     (1160,0,168,171,96),(1285,0,171,161,98),
                     (1400,0,177,165,96),(1460,0,178,154,85),
                     (1500,0,173,129,66),(1520,0,166,83,43),(1526,0,165,46,24)])
    loft("Nylon",[(1110,0,255,103,24),(1130,0,265,136,39),
                   (1210,0,265,141,45),(1300,0,265,130,35),(1321,0,260,109,23)])
    for z in (1274,1286):
        pad("Vivo",0,305,z,119,3,2)
    pad("Fita",76,310,1250,6,4,27)
    for s in (-1,1):
        pad("Nylon",s*162,168,1191,35,71,84)
        pad("Fita",s*165,168,1244,37,73,14)
        loft("Fita",[(1102,s*91,246,15,7),(1155,s*95,305,15,6),
                     (1220,s*95,309,15,5)])
        pad("Vivo",s*95,316,1188,19,5,14)
        pad("Fita",s*95,322,1188,12,2,7)
        loft("Fita",[(1410,s*135,249,14,7),(1475,s*121,247,14,6),
                     (1516,s*83,210,14,7),(1521,s*76,146,14,7)])
    # Letras em traços, sem fonte externa.
    points = [(0,2),(1,2),(2,2),(0,1),(2,1),(0,0),(1,0),(2,0)]
    strokes = ["01243 035","01247530","03567","012 16 567","2103567","2103567 34"]
    for side,y,z,size in [(1,279,1380,14),(-1,-196,1340,8)]:
        pad("Fita",0,y,z,8.8*size,6,2.3*size)
        for i,letter in enumerate(strokes):
            for path in letter.split():
                for a,b in zip(path,path[1:]):
                    x1,z1 = points[int(a)]
                    x2,z2 = points[int(b)]
                    x = -side*((i-2.5)*2.85+(x1+x2)/2-1)*size
                    height = z+((z1+z2)/2-1)*size
                    dx = (abs(x2-x1)/2+.18)*size
                    dz = (abs(z2-z1)/2+.18)*size
                    verts, faces, groups = batches["Refletivo"]
                    k = len(verts)
                    for u,v in [(1,-1),(-1,-1),(-1,1),(1,1)]:
                        verts.append(((x+side*u*dx)/1000,(y+side*8)/1000,(height+v*dz)/1000))
                        groups.append([("spine01",1.)])
                    faces.append((k,k+1,k+2,k+3))
    for name,(verts,faces,groups) in batches.items():
        mesh = skin_surface(name,verts,faces,groups,name).data
        if name in ("Cordura", "Nylon"):
            # Projeção por face para manter o tamanho da trama em todas as peças.
            uv = mesh.uv_layers.new(name="Sarja")
            for face in mesh.polygons:
                axis = max(range(3), key=lambda j: abs(face.normal[j]))
                for loop in face.loop_indices:
                    v = mesh.vertices[mesh.loops[loop].vertex_index].co
                    uv.data[loop].uv = (v[1 if axis == 0 else 0]*3, v[1 if axis == 2 else 2]*3)
            mat = materials[name]
            nodes = mat.node_tree.nodes
            links = mat.node_tree.links
            bsdf = nodes.get("Principled BSDF")
            for file in ("Sarja" if name == "Nylon" else "Lona", "Sarja_N"):
                tex = nodes.new("ShaderNodeTexImage")
                tex.image = bpy.data.images.load(str(PATROL / (file + ".png")), check_existing=True)
                tex.image.pack()
                if file != "Sarja_N":
                    links.new(tex.outputs["Color"], bsdf.inputs["Base Color"])
                else:
                    tex.image.colorspace_settings.name = "Non-Color"
                    normal = nodes.new("ShaderNodeNormalMap")
                    normal.inputs["Strength"].default_value = .67
                    links.new(tex.outputs["Color"], normal.inputs["Color"])
                    links.new(normal.outputs["Normal"], bsdf.inputs["Normal"])
    for v in bpy.data.objects["Pele"].data.vertices:
        x,y,z = v.co
        # Curvatura progressiva nas falanges, sem mover o punho.
        if abs(x) > .47 and z < 1.14:
            bend = min(1,(1.14-z)/.085)**2
            v.co.x -= math.copysign(.032*bend,x)
            v.co.z += .012*bend

    if VARIANT == "parceiro":
        return
    # Flexão no espaço da mão para não alterar o rig nem as outras animações.
    body = bpy.data.objects["Pele"]
    body.shape_key_add(name="Basis")
    grip = body.shape_key_add(name="Empunhadura")
    for side,goal,sign in [(".R",(.12,-.9,.05),1),(".L",(-.45,-.9,.08),-1)]:
        wrist = arm_data.bones["wrist"+side]
        rest = wrist.head_local
        rotation = (wrist.tail_local-rest).rotation_difference(Vector(goal))
        for vertex in body.data.vertices:
            if not any(g.group == body.vertex_groups[wrist.name].index and g.weight > .5 for g in vertex.groups):
                continue
            x,y,z = rotation @ (vertex.co-rest)
            reach = -y
            strength = min(1., max(0., (reach-.028)/.074))
            if strength == 0:
                continue
            # O polegar permanece no lado oposto aos outros dedos.
            thumb = (sign*x > .004 and z > .025) if sign == 1 else (x < -.033 and z > .025)
            if thumb:
                z -= .044*strength
            else:
                arc = max(0., reach-.101)
                angle = min(math.pi*.86, arc/.024)
                y += arc - .024*math.sin(angle)
                x += sign*(.024*(1-math.cos(angle)) - .008*strength)
                z -= .046*strength
            grip.data[vertex.index].co = rest + rotation.inverted() @ Vector((x,y,z))

if VARIANT in ("protagonista","parceiro"):
    patrol_kit()
elif VARIANT not in (*SUITS, *CAST):
    pack_piece("Mochila", (0, .205, 1.27), (.34, .19, .44), .065)
    pack_piece("Bolso externo", (0, .315, 1.19), (.27, .08, .21), .035)
    pack_piece("Tampa", (0, .23, 1.48), (.33, .18, .085), .035)
    for sign in (-1, 1):
        path = [(sign*.14, .23, 1.43), (sign*.17, .10, 1.53),
                (sign*.17, -.015, 1.55), (sign*.16, -.13, 1.46),
                (sign*.15, -.15, 1.29), (sign*.16, -.12, 1.10),
                (sign*.17, .10, 1.05), (sign*.14, .21, 1.10)]
        coords = []
        for x, y, z in path:
            coords.extend(((x-.019,y,z),(x+.019,y,z)))
        polys = [(i*2,i*2+1,i*2+3,i*2+2) for i in range(len(path)-1)]
        skin_surface("Alca", coords, polys, [[("spine01",1.0)]]*len(coords), "Mochila")

# Clipes autorais de esqueleto, amostrados em 24 Hz.
arm.animation_data_create()
def rotate_world(name, axis, angle, frame):
    pb = arm.pose.bones[name]
    local_axis = arm_data.bones[name].matrix_local.to_3x3().inverted() @ Vector(axis)
    pb.rotation_mode = "QUATERNION"
    pb.rotation_quaternion = Quaternion(local_axis.normalized(), angle)
    pb.keyframe_insert(data_path="rotation_quaternion", frame=frame, group=name)

for clip, length in (("idle", 48), ("walk", 24), ("run", 16),
                     ("crouch_walk", 32), ("strafe", 24), ("crouch_idle", 48),
                     ("infected_idle", 48), ("infected_walk", 28), ("infected_run", 18), ("seated", 48)):
    if VARIANT in CAST and clip not in CAST[VARIANT]:
        continue
    if VARIANT in SUITS and not (clip.startswith("infected") or clip == "death"):
        continue
    action = bpy.data.actions.new(clip)
    action.use_fake_user = True
    arm.animation_data.action = action
    for frame in range(length + 1):
        t = 2 * math.pi * frame / length
        moving = clip in ("walk", "run", "crouch_walk", "strafe", "infected_walk", "infected_run")
        stride = (0.72 if clip in ("run", "infected_run") else 0.43) * math.sin(t) if moving else 0.0
        crouch = clip.startswith("crouch")
        rotate_world("spine01", (1, 0, 0), 0.20 if crouch else (0.22 if clip.startswith("infected") else 0.025 * math.sin(t)), frame+1)
        rotate_world("head", (0, 0, 1), 0.045 * math.sin(t), frame+1)
        if VARIANT in SUITS:
            lean = .41 if VARIANT == "stalker" else .14
            rotate_world("spine01", (1,0,0), lean + .04*math.sin(t), frame+1)
            rotate_world("head", (0,0,1), (.14 if VARIANT == "stalker" else -.08)*math.cos(t), frame+1)
        if VARIANT == "paciente":
            rotate_world("spine01", (1,0,0), .21 + .031*math.sin(t), frame+1)
            rotate_world("head", (1,0,.35), .19 + .066*math.cos(t), frame+1)
        elif VARIANT == "parceiro" and clip == "idle":
            rotate_world("head", (0,0,1), .19*math.sin(t), frame+1)
            rotate_world("spine01", (1,0,0), .045 + .015*math.cos(t), frame+1)
        if crouch:
            root = arm.pose.bones["root"]
            basis = arm_data.bones["root"].matrix_local.to_3x3()
            root.location = basis.inverted() @ Vector((0, 0, -.18))
            root.keyframe_insert(data_path="location", frame=frame+1)
        elif clip == "idle" or clip == "walk" or clip == "run" or clip == "infected_idle" or clip == "infected_walk" or clip == "strafe" or clip == "seated":
            root = arm.pose.bones["root"]
            root.location = (0, 0, 0)
            root.keyframe_insert(data_path="location", frame=frame+1)
        for side, sign in ((".L", 1), (".R", -1)):
            phase = stride * sign
            if clip == "infected_walk" and side == ".R":
                phase *= .48
            rotate_world("upperarm01"+side, (0, 1, 0), sign * 0.65, frame+1)
            if clip.startswith("infected"):
                pb = arm.pose.bones["upperarm01"+side]
                basis = arm_data.bones["upperarm01"+side].matrix_local.to_3x3().to_quaternion()
                reach = {"brute":-.32+.20*sign, "stalker":-.72-.35*sign}.get(VARIANT, -.8)
                q = Quaternion((1, 0, 0), reach + phase*.3) @ Quaternion((0, 1, 0), sign*.65)
                pb.rotation_quaternion = basis.inverted() @ q @ basis
                pb.keyframe_insert(data_path="rotation_quaternion", frame=frame+1)
            rotate_world("lowerarm01"+side, (1, 0, 0), -0.16 + phase * 0.20, frame+1)
            if VARIANT == "paciente":
                # Cotovelos próximos ao tronco, mãos convergindo para as coxas.
                parent = Quaternion((1,0,0), .21 + .031*math.sin(t))
                for part,target in zip(("upperarm01","lowerarm01","wrist"),
                                       ((.043*sign,-.066,-.235),(-.054*sign,-.208,-.12),
                                        (-.073*sign,-.205,-.057))):
                    b = arm_data.bones[part+side]
                    local = b.matrix_local.to_quaternion()
                    world = (b.tail_local-b.head_local).rotation_difference(Vector(target))
                    pose = arm.pose.bones[part+side]
                    pose.rotation_mode = "QUATERNION"
                    pose.rotation_quaternion = local.inverted() @ parent.inverted() @ world @ local
                    pose.keyframe_insert(data_path="rotation_quaternion", frame=frame+1)
                    parent = world
            rotate_world("upperleg01"+side, (1, 0, 0),
                         (-1.50 if clip == "seated" else phase + (-0.65 if crouch else 0)), frame+1)
            rotate_world("lowerleg01"+side, (1, 0, 0),
                         (1.50 if clip == "seated" else (1.30 if crouch else 0) - max(0, -phase) * 0.75), frame+1)
            rotate_world("foot"+side, (1, 0, 0), -phase * 0.35, frame+1)
    for fc in action.fcurves:
        for key in fc.keyframe_points:
            key.interpolation = "LINEAR"
    track = arm.animation_data.nla_tracks.new()
    track.name = clip
    track.strips.new(clip, 1, action)
    track.mute = True
# Ações curtas com poses próprias, usadas pelo controlador.
for clip, poses in {
    "melee_1": [(0, 0, 0), (5, -.8, .45), (10, 1.05, -.55), (19, 0, 0)],
    "melee_2": [(0, 0, 0), (5, .65, -.4), (10, -.9, .55), (19, 0, 0)],
    "melee_3": [(0, 0, 0), (6, -.7, .3), (12, 1.3, -.35), (23, 0, 0)],
    "dodge": [(0, 0, 0), (5, -.65, .4), (11, -.4, .2), (18, 0, 0)],
    "aim": [(0, 0, 0), (8, .95, -.10), (24, .95, -.10)],
    "infected_attack": [(0, 0, 0), (7, -.9, .3), (12, 1.15, -.4), (21, 0, 0)],
    "infected_hit": [(0, 0, 0), (3, -.8, .3), (8, -.45, -.2), (15, 0, 0)],
    "death": [(0, 0, 0), (8, -.25, .1), (22, -.65, .15), (30, -.65, .15)],
}.items():
    if VARIANT in CAST and clip not in CAST[VARIANT]:
        continue
    if VARIANT in SUITS and not (clip.startswith("infected") or clip == "death"):
        continue
    action = bpy.data.actions.new(clip)
    action.use_fake_user = True
    arm.animation_data.action = action
    if clip == "aim" and VARIANT == "protagonista":
        poses = [(0,0,0), (12,0,.012), (24,0,0)]
    for frame, swing, twist in poses:
        rotate_world("spine01", (0, 0, 1), twist, frame+1)
        rotate_world("head", (0, 0, 1), -twist*.35, frame+1)
        for side, sign in ((".L", 1), (".R", -1)):
            if clip == "aim" and VARIANT == "protagonista":
                # Posições relativas ao ombro, com cotovelos levemente flexionados.
                targets = ((.015,-.23,-.06),(.065,-.23,.10),(.12,-.9,.05)) if sign < 0 else (
                           (-.09,-.21,-.10),(-.16,-.20,.116),(-.45,-.9,.08))
                parent_q = Quaternion((0,0,1),twist)
                for part, target in zip(("upperarm01","lowerarm01","wrist"),targets):
                    bone = arm_data.bones[part+side]
                    basis = bone.matrix_local.to_quaternion()
                    delta = (bone.tail_local-bone.head_local).rotation_difference(Vector(target))
                    pb = arm.pose.bones[part+side]
                    pb.rotation_mode = "QUATERNION"
                    pb.rotation_quaternion = basis.inverted() @ parent_q.inverted() @ delta @ basis
                    pb.keyframe_insert(data_path="rotation_quaternion", frame=frame+1)
                    parent_q = delta
                continue
            pb = arm.pose.bones["upperarm01"+side]
            basis = arm_data.bones["upperarm01"+side].matrix_local.to_3x3().to_quaternion()
            q = Quaternion((1, 0, 0), swing if sign < 0 else swing*.45) @ Quaternion((0, 1, 0), sign*.65)
            pb.rotation_mode = "QUATERNION"
            pb.rotation_quaternion = basis.inverted() @ q @ basis
            pb.keyframe_insert(data_path="rotation_quaternion", frame=frame+1)
            rotate_world("lowerarm01"+side, (1, 0, 0), -.16, frame+1)
            rotate_world("upperleg01"+side, (1, 0, 0), .22 if clip == "dodge" else 0, frame+1)
            rotate_world("lowerleg01"+side, (1, 0, 0), -.38 if clip == "dodge" else 0, frame+1)
    for fc in action.fcurves:
        for key in fc.keyframe_points:
            key.interpolation = "BEZIER"
    track = arm.animation_data.nla_tracks.new()
    track.name = clip
    track.strips.new(clip, 1, action)
    track.mute = True
arm.animation_data.action = None
bpy.context.scene.frame_set(1)
# Transferência dos clipes CC0 de Quaternius para o esqueleto MakeHuman.
if VARIANT == "protagonista":
    target_actions = set(bpy.data.actions)
    bpy.ops.import_scene.gltf(filepath=str(SOURCE / "ual/UAL1_Standard.glb"))
    source_arm = next(o for o in bpy.context.selected_objects if o.type == "ARMATURE")
    source_objects = set(bpy.context.selected_objects)
    # A importação seleciona a hierarquia inteira.
    source_actions = set(bpy.data.actions) - target_actions
    src_anim = source_arm.animation_data_create()
    for track in src_anim.nla_tracks:
        track.mute = True
    mapping = {"pelvis":"spine05", "spine_01":"spine02", "spine_03":"spine01",
               "neck_01":"neck01", "Head":"head"}
    for side, suffix in ((".L","_l"), (".R","_r")):
        for a,b in (("upperarm","upperarm01"),("lowerarm","lowerarm01"),
                    ("hand","wrist"),("thigh","upperleg01"),("calf","lowerleg01"),("foot","foot")):
            mapping[a+suffix] = b+side
    clips = {"Idle_Loop":"ual_idle", "Walk_Loop":"ual_walk", "Jog_Fwd_Loop":"ual_run",
             "Sprint_Loop":"ual_sprint", "Crouch_Fwd_Loop":"ual_crouch_walk",
             "Crouch_Idle_Loop":"ual_crouch_idle", "Punch_Jab":"ual_jab",
             "Punch_Cross":"ual_cross", "Push_Loop":"ual_push", "Roll":"ual_roll",
             "Hit_Chest":"ual_hit", "Death01":"ual_death",
             "Interact":"ual_interact", "PickUp_Table":"ual_pickup"}
    for source_name, target_name in clips.items():
        src_action = bpy.data.actions.get(source_name) or bpy.data.actions.get(source_name + "_Armature")
        if not src_action:
            raise ValueError("Missing UAL clip: "+source_name)
        src_anim.action = src_action
        action = bpy.data.actions.new(target_name)
        action.use_fake_user = True
        arm.animation_data.action = action
        first, last = src_action.frame_range
        frames = list(range(int(first), int(last)+1, 2))
        if frames[-1] != int(last):
            frames.append(int(last))
        for frame in frames:
            bpy.context.scene.frame_set(frame)
            out_frame = frame-int(first)+1
            # A pose de repouso MakeHuman é A e a de UAL é T.
            # Reconstituir a rotação global evita acumular a diferença nos filhos.
            desired = {}
            def depth(name):
                bone = arm_data.bones[name]
                n = 0
                while bone.parent:
                    n += 1
                    bone = bone.parent
                return n
            for src_name, dst_name in sorted(mapping.items(), key=lambda pair: depth(pair[1])):
                src_pb = source_arm.pose.bones[src_name]
                src_b = source_arm.data.bones[src_name]
                dst_b = arm_data.bones[dst_name]
                dst_pb = arm.pose.bones[dst_name]
                src_rest = src_b.matrix_local.to_quaternion()
                dst_rest = dst_b.matrix_local.to_quaternion()
                src_delta = src_pb.matrix.to_quaternion() @ src_rest.inverted()
                align = (dst_b.tail_local-dst_b.head_local).rotation_difference(
                    (src_b.tail_local-src_b.head_local).normalized())
                global_delta = src_delta @ align
                if target_name == "ual_idle":
                    # Alinhar o olhar, relaxar os punhos e reduzir a abertura dos pés.
                    if dst_name == "head":
                        global_delta = Quaternion((1,0,0), -.06).slerp(global_delta,.18)
                    elif dst_name.startswith("wrist"):
                        global_delta = desired[dst_b.parent.name].slerp(global_delta,.30)
                    elif dst_name.startswith("upperleg"):
                        global_delta = Quaternion((0,1,0), .10 if dst_name.endswith(".L") else -.10) @ global_delta
                parent = dst_b.parent
                while parent and parent.name not in desired:
                    parent = parent.parent
                parent_delta = desired[parent.name] if parent else Quaternion()
                dst_pb.rotation_mode = "QUATERNION"
                dst_pb.rotation_quaternion = dst_rest.inverted() @ parent_delta.inverted() @ global_delta @ dst_rest
                dst_pb.keyframe_insert(data_path="rotation_quaternion", frame=out_frame, group=dst_name)
                desired[dst_name] = global_delta
            src_pb = source_arm.pose.bones["pelvis"]
            src_basis = source_arm.data.bones["pelvis"].matrix_local.to_quaternion()
            root_basis = arm_data.bones["root"].matrix_local.to_quaternion()
            root = arm.pose.bones["root"]
            root.location = root_basis.inverted() @ (src_basis @ src_pb.location) * 1.10
            root.keyframe_insert(data_path="location", frame=out_frame, group="root")
        track = arm.animation_data.nla_tracks.new()
        track.name = target_name
        track.strips.new(target_name, 1, action)
        track.mute = True
    src_anim.action = None
    for obj in source_objects:
        bpy.data.objects.remove(obj, do_unlink=True)
    for action in source_actions:
        if action.name in bpy.data.actions:
            bpy.data.actions.remove(action)
    arm.animation_data.action = None
    for pb in arm.pose.bones:
        pb.matrix_basis.identity()
    bpy.context.scene.frame_set(1)
bpy.ops.object.select_all(action="DESELECT")
arm.select_set(True)
bpy.context.view_layer.objects.active = arm
OUTPUT.parent.mkdir(parents=True, exist_ok=True)
bpy.ops.export_scene.gltf(filepath=str(OUTPUT), export_format="GLB",
                          export_animations=True, export_animation_mode="ACTIONS",
                          export_yup=True)
print("GLB gerado:", OUTPUT)
