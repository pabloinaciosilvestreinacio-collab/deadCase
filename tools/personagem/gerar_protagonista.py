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
if VARIANT not in ("protagonista", "sobrevivente", "infectado"):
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
    if VARIANT == "infectado":
        x = v.x * (0.92 + 0.15*head)
        z = v.z * (0.97 + 0.05*head)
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
    "Pele": material("Pele", (0.31, 0.27, 0.22) if VARIANT == "infectado" else (0.49, 0.30, 0.22), 0.78),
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
    if g != "body":
        layer = "Olhos" if "eye" in g and "lash" not in g else ("Cabelo" if "lash" in g else "Dentes")
    else:
        if (-0.65 < y < 5.88 and abs(x) < 2.5) or y <= -0.65:
            continue
        if y > 6.7 and y > 7.78 - max(0, 0.8-z) * 0.65:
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
    in_verts = False
    for line in mhclo.read_text(encoding="utf-8-sig").splitlines():
        fields = line.split()
        if not fields or fields[0].startswith("#"):
            continue
        if fields[0] == "verts":
            in_verts = True
            continue
        if in_verts:
            if not fields[0].lstrip("-").isdigit():
                break
            if len(fields) >= 9:
                mappings.append(([int(v) for v in fields[:3]], [float(v) for v in fields[3:6]]))
            else:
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
    image.pack()
    nodes = surface.node_tree.nodes
    tex = nodes.new("ShaderNodeTexImage")
    tex.image = image
    surface.node_tree.links.new(tex.outputs["Color"], nodes.get("Principled BSDF").inputs["Base Color"])
    obj.data.materials.append(surface)
    groups = {n: obj.vertex_groups.new(name=n) for n in sorted(keep)}
    for i, (indices, bary) in enumerate(mappings):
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

shirt = {"protagonista": "Polo_Verde.png", "sobrevivente": "Polo_Sobrevivente.png", "infectado": "Polo_Infectado.png"}[VARIANT]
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
    head_detail("Iris", eye, (.0067, .0025, .0067), iris)
    head_detail("Pupila", eye + Vector((0, -.002, 0)), (.003, .0015, .003), pupil)
for key, scale, strength in (("Pele", 170, .12), ("Cabelo", 190, .35)):
    mat = materials[key]
    nodes = mat.node_tree.nodes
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
                q = Quaternion((1, 0, 0), -0.8 + phase*.3) @ Quaternion((0, 1, 0), sign*.65)
                pb.rotation_quaternion = basis.inverted() @ q @ basis
                pb.keyframe_insert(data_path="rotation_quaternion", frame=frame+1)
            rotate_world("lowerarm01"+side, (1, 0, 0), -0.16 + phase * 0.20, frame+1)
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
    action = bpy.data.actions.new(clip)
    action.use_fake_user = True
    arm.animation_data.action = action
    for frame, swing, twist in poses:
        rotate_world("spine01", (0, 0, 1), twist, frame+1)
        rotate_world("head", (0, 0, 1), -twist*.35, frame+1)
        for side, sign in ((".L", 1), (".R", -1)):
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
        src_action = bpy.data.actions.get(source_name)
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
