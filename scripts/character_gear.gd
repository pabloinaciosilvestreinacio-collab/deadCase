class_name CharacterGear
extends RefCounted
## Modelagem procedural dos equipamentos dos personagens.
##
## Os acessórios (cinto de serviço, coldre, porta-carregadores, rádio, distintivo,
## emblemas de ombro, colete tático) são construídos em código com malhas
## primitivas e presos aos ossos do esqueleto por BoneAttachment3D. As posições
## são calculadas a partir do repouso de cada osso, então o mesmo código serve
## para o corpo masculino e o feminino.

const MAT_LEATHER := Color(0.050, 0.044, 0.038)
const MAT_NYLON := Color(0.040, 0.043, 0.050)
const MAT_POLYMER := Color(0.030, 0.032, 0.036)
const MAT_METAL := Color(0.62, 0.63, 0.64)
const MAT_GOLD := Color(0.68, 0.55, 0.25)
const MAT_PATCH_DARK := Color(0.070, 0.080, 0.105)
const MAT_TACTICAL := Color(0.058, 0.064, 0.060)
const MAT_TACTICAL_PANEL := Color(0.040, 0.045, 0.044)

static var _materials: Dictionary = {}


## Cria e prende os equipamentos pedidos ("none", "police", "tactical").
## Retorna o nó raiz "Gear" (filho do esqueleto) ou null.
static func attach(skeleton: Skeleton3D, gear: String) -> Node3D:
	if skeleton == null or gear == "none" or gear == "":
		return null
	var root := Node3D.new()
	root.name = "Gear"
	skeleton.add_child(root)
	match gear:
		"police":
			_build_belt(skeleton, root, "pelvis", true)
			_build_chest_kit(skeleton, root)
			_build_shoulder_patches(skeleton, root)
		"tactical":
			_build_belt(skeleton, root, "pelvis", false)
			_build_tactical_vest(skeleton, root)
	return root


# --- Blocos de equipamento ---------------------------------------------------

static func _build_belt(skeleton: Skeleton3D, root: Node3D, bone: String, full_kit: bool) -> void:
	var rest: Variant = _rest(skeleton, bone)
	if rest == null:
		return
	var bc: Vector3 = rest.origin + Vector3(0.0, 0.052, -0.022)
	var belt := Node3D.new()
	belt.name = "Belt"
	_add_child(skeleton, root, bone, "GearHips", rest.origin, belt)

	# Cinto (toro achatado em volta do quadril).
	var ring := _torus(0.160, 0.198, _mat(MAT_LEATHER, 0.55, 0.05), Vector3(1.0, 1.0, 0.74))
	belt.add_child(ring)
	ring.position = bc

	# Fivela metálica frontal.
	var buckle := _box(Vector3(0.058, 0.050, 0.016), _mat(MAT_METAL, 0.32, 0.85))
	belt.add_child(buckle)
	buckle.position = bc + Vector3(0.0, 0.0, 0.150)
	var buckle_inner := _box(Vector3(0.034, 0.028, 0.010), _mat(MAT_LEATHER, 0.5, 0.05))
	belt.add_child(buckle_inner)
	buckle_inner.position = bc + Vector3(0.0, 0.0, 0.158)

	# Coldre no quadril direito (personagem olha para +Z; direita = -X).
	var holster := Node3D.new()
	holster.position = bc + Vector3(-0.198, -0.060, -0.004)
	holster.rotation_degrees = Vector3(0.0, -14.0, -6.0)
	belt.add_child(holster)
	var holster_body := _box(Vector3(0.058, 0.180, 0.082), _mat(MAT_POLYMER, 0.55, 0.05))
	holster.add_child(holster_body)
	var holster_strap := _box(Vector3(0.062, 0.030, 0.086), _mat(MAT_LEATHER, 0.55, 0.05))
	holster_strap.position = Vector3(0.0, 0.070, 0.0)
	holster.add_child(holster_strap)
	var pistol_grip := _box(Vector3(0.030, 0.090, 0.048), _mat(MAT_POLYMER, 0.45, 0.1))
	pistol_grip.position = Vector3(0.004, 0.118, 0.020)
	pistol_grip.rotation_degrees = Vector3(-14.0, 0.0, 8.0)
	holster.add_child(pistol_grip)

	# Porta-carregadores duplo no quadril esquerdo (+X).
	var mag_pouch := _box(Vector3(0.090, 0.110, 0.052), _mat(MAT_NYLON, 0.86, 0.0))
	mag_pouch.position = bc + Vector3(0.196, -0.034, 0.028)
	mag_pouch.rotation_degrees = Vector3(0.0, 18.0, 0.0)
	belt.add_child(mag_pouch)
	var mag_flap := _box(Vector3(0.094, 0.026, 0.058), _mat(MAT_LEATHER, 0.6, 0.0))
	mag_flap.position = bc + Vector3(0.193, 0.020, 0.027)
	mag_flap.rotation_degrees = Vector3(0.0, 18.0, 0.0)
	belt.add_child(mag_flap)

	# Bolsa traseira central.
	var back_pouch := _box(Vector3(0.120, 0.082, 0.048), _mat(MAT_NYLON, 0.86, 0.0))
	back_pouch.position = bc + Vector3(0.0, -0.010, -0.142)
	belt.add_child(back_pouch)

	if not full_kit:
		return
	# Bolsa frontal esquerda (rádio/algemas).
	var front_pouch := _box(Vector3(0.068, 0.078, 0.040), _mat(MAT_NYLON, 0.86, 0.0))
	front_pouch.position = bc + Vector3(0.104, -0.024, 0.132)
	front_pouch.rotation_degrees = Vector3(0.0, 32.0, 0.0)
	belt.add_child(front_pouch)
	# Bolsa pequena frontal direita (chaves).
	var key_pouch := _box(Vector3(0.056, 0.066, 0.036), _mat(MAT_NYLON, 0.86, 0.0))
	key_pouch.position = bc + Vector3(-0.108, -0.024, 0.128)
	key_pouch.rotation_degrees = Vector3(0.0, -32.0, 0.0)
	belt.add_child(key_pouch)
	# Algemas presas ao cinto na frente (argolas metálicas).
	var cuffs := _torus(0.022, 0.036, _mat(MAT_METAL, 0.35, 0.85), Vector3(1.0, 1.0, 0.45))
	cuffs.position = bc + Vector3(0.030, -0.048, 0.142)
	cuffs.rotation_degrees = Vector3(90.0, 0.0, 0.0)
	belt.add_child(cuffs)


static func _build_chest_kit(skeleton: Skeleton3D, root: Node3D) -> void:
	var rest: Variant = _rest(skeleton, "spine_03")
	if rest == null:
		return
	var c: Vector3 = rest.origin

	# Distintivo metálico no peito direito.
	var badge := Node3D.new()
	badge.name = "Badge"
	_add_child(skeleton, root, "spine_03", "GearBadge", c, badge)
	var badge_pos: Vector3 = c + Vector3(-0.088, 0.058, 0.152)
	var badge_frame := _box(Vector3(0.044, 0.050, 0.010), _mat(MAT_GOLD, 0.34, 0.85))
	badge_frame.position = badge_pos
	badge.add_child(badge_frame)
	var badge_face := _box(Vector3(0.026, 0.030, 0.007), _mat(MAT_PATCH_DARK, 0.42, 0.2))
	badge_face.position = badge_pos + Vector3(0.0, 0.001, 0.004)
	badge.add_child(badge_face)
	var badge_star := _box(Vector3(0.009, 0.012, 0.006), _mat(MAT_GOLD, 0.3, 0.85))
	badge_star.position = badge_pos + Vector3(0.0, 0.001, 0.008)
	badge.add_child(badge_star)

	# Rádio de ombro no peito esquerdo, com antena e botão PTT.
	var radio := Node3D.new()
	radio.name = "Radio"
	_add_child(skeleton, root, "spine_03", "GearRadio", c, radio)
	var radio_pos: Vector3 = c + Vector3(0.082, 0.104, 0.140)
	var radio_body := _box(Vector3(0.048, 0.086, 0.034), _mat(MAT_POLYMER, 0.55, 0.1))
	radio_body.position = radio_pos
	radio.add_child(radio_body)
	var radio_grille := _box(Vector3(0.034, 0.044, 0.008), _mat(MAT_LEATHER, 0.8, 0.0))
	radio_grille.position = radio_pos + Vector3(0.0, -0.014, 0.019)
	radio.add_child(radio_grille)
	var radio_ptt := _box(Vector3(0.012, 0.026, 0.012), _mat(MAT_METAL, 0.4, 0.6))
	radio_ptt.position = radio_pos + Vector3(-0.030, 0.018, 0.0)
	radio.add_child(radio_ptt)
	var antenna := _cyl(0.0055, 0.095, 0.006, _mat(MAT_POLYMER, 0.6, 0.0))
	antenna.position = radio_pos + Vector3(0.014, 0.086, -0.004)
	radio.add_child(antenna)
	var antenna_tip := _cyl(0.008, 0.012, 0.008, _mat(MAT_POLYMER, 0.6, 0.0))
	antenna_tip.position = radio_pos + Vector3(0.014, 0.138, -0.004)
	radio.add_child(antenna_tip)


static func _build_shoulder_patches(skeleton: Skeleton3D, root: Node3D) -> void:
	for side in [["upperarm_l", 1.0], ["upperarm_r", -1.0]]:
		var bone: String = side[0]
		var sign_x: float = side[1]
		var rest: Variant = _rest(skeleton, bone)
		if rest == null:
			continue
		# Em T-pose o topo do braço é +Y; com o braço abaixado vira a face externa.
		var pos: Vector3 = rest.origin + Vector3(sign_x * 0.105, 0.060, 0.0)
		var patch := Node3D.new()
		patch.name = "Patch"
		_add_child(skeleton, root, bone, "GearArm" + ("L" if sign_x > 0.0 else "R"), rest.origin, patch)
		var frame := _box(Vector3(0.092, 0.012, 0.082), _mat(MAT_GOLD, 0.42, 0.6))
		frame.position = pos
		patch.add_child(frame)
		var inner := _box(Vector3(0.068, 0.010, 0.058), _mat(MAT_PATCH_DARK, 0.5, 0.2))
		inner.position = pos + Vector3(0.0, 0.004, 0.0)
		patch.add_child(inner)
		var emblem := _box(Vector3(0.018, 0.008, 0.024), _mat(MAT_GOLD, 0.4, 0.7))
		emblem.position = pos + Vector3(0.0, 0.008, 0.0)
		patch.add_child(emblem)


static func _build_tactical_vest(skeleton: Skeleton3D, root: Node3D) -> void:
	var rest: Variant = _rest(skeleton, "spine_03")
	if rest == null:
		return
	var c: Vector3 = rest.origin
	var vest := Node3D.new()
	vest.name = "TacticalVest"
	_add_child(skeleton, root, "spine_03", "GearVest", c, vest)

	# Carcaça do colete: cilindro elíptico rente ao tronco (peito + costas).
	var shell := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = 0.190
	cyl.bottom_radius = 0.170
	cyl.height = 0.420
	cyl.radial_segments = 20
	cyl.rings = 1
	shell.mesh = cyl
	shell.material_override = _mat(MAT_TACTICAL, 0.88, 0.0)
	shell.position = c + Vector3(0.0, -0.030, -0.010)
	shell.scale = Vector3(1.0, 1.0, 0.74)
	vest.add_child(shell)
	# Placas frontal e traseira com leve relevo.
	var front_plate := _box(Vector3(0.250, 0.270, 0.026), _mat(MAT_TACTICAL_PANEL, 0.72, 0.05))
	front_plate.position = c + Vector3(0.0, 0.005, 0.130)
	vest.add_child(front_plate)
	var back_plate := _box(Vector3(0.250, 0.300, 0.030), _mat(MAT_TACTICAL_PANEL, 0.72, 0.05))
	back_plate.position = c + Vector3(0.0, 0.000, -0.130)
	vest.add_child(back_plate)
	# Faixas de ombro.
	for side_x in [-0.095, 0.095]:
		var strap := _box(Vector3(0.065, 0.028, 0.240), _mat(MAT_TACTICAL_PANEL, 0.8, 0.0))
		strap.position = c + Vector3(side_x, 0.168, -0.002)
		vest.add_child(strap)
	# Dois carregadores no peito (lado esquerdo de quem vê).
	for i in range(2):
		var mag := _box(Vector3(0.044, 0.130, 0.028), _mat(MAT_TACTICAL_PANEL, 0.75, 0.0))
		mag.position = c + Vector3(-0.070 + i * 0.056, -0.096, 0.152)
		vest.add_child(mag)
	# Identificação POLICE no peito, legível de frente.
	var label := Label3D.new()
	label.name = "PoliceLabel"
	label.text = "POLICE"
	label.font_size = 48
	label.pixel_size = 0.0015
	label.outline_size = 12
	label.modulate = Color(0.92, 0.92, 0.86, 1.0)
	label.outline_modulate = Color(0.02, 0.02, 0.02, 1.0)
	label.double_sided = true
	label.no_depth_test = false
	# O nó `vest` cancela o repouso do osso (rest^-1), então os filhos são
	# posicionados em coordenadas do esqueleto; frente do corpo = +Z.
	label.position = c + Vector3(0.0, 0.078, 0.158)
	vest.add_child(label)

	# Ombreiras táticas.
	for side in [["upperarm_l", 1.0], ["upperarm_r", -1.0]]:
		var bone: String = side[0]
		var sign_x: float = side[1]
		var arm_rest: Variant = _rest(skeleton, bone)
		if arm_rest == null:
			continue
		var pad_holder := Node3D.new()
		_add_child(skeleton, root, bone, "GearArm" + ("L" if sign_x > 0.0 else "R"), arm_rest.origin, pad_holder)
		var pad := _box(Vector3(0.140, 0.048, 0.135), _mat(MAT_TACTICAL_PANEL, 0.8, 0.0))
		pad.position = arm_rest.origin + Vector3(sign_x * 0.090, 0.056, 0.0)
		pad_holder.add_child(pad)


# --- Utilidades ---------------------------------------------------------------

static func _rest(skeleton: Skeleton3D, bone: String) -> Variant:
	var idx := skeleton.find_bone(bone)
	if idx < 0:
		return null
	return skeleton.get_bone_global_rest(idx)


## Prende `node` ao osso; `anchor` é o repouso global do osso e `desired` a
## posição desejada em espaço do esqueleto (usada só para alinhar o pai).
static func _add_child(_skeleton: Skeleton3D, root: Node3D, bone: String, attach_name: String, _anchor: Vector3, node: Node3D) -> void:
	var skel := _skeleton_of(root)
	var idx := skel.find_bone(bone)
	if idx < 0:
		return
	var rest := skel.get_bone_global_rest(idx)
	var parent := BoneAttachment3D.new()
	parent.name = attach_name
	root.add_child(parent)
	# O nó fica sob "Gear" (filho do esqueleto), então o esqueleto precisa ser
	# apontado explicitamente (o pai direto não é o Skeleton3D). O bone_name só
	# é definido depois disso, quando o nó já está na árvore e consegue resolver
	# o índice do osso.
	parent.use_external_skeleton = true
	parent.external_skeleton = parent.get_path_to(skel)
	parent.bone_name = bone
	# O BoneAttachment3D acompanha o repouso do osso (espaço do esqueleto); o
	# filho cancela esse repouso para que seus filhos sejam posicionados em
	# coordenadas do esqueleto e acompanhem o osso em qualquer animação.
	parent.add_child(node)
	# Os filhos de `node` são posicionados em coordenadas de repouso do
	# esqueleto; anular o repouso do osso faz o nó acompanhar o movimento do
	# osso a partir do estado de repouso.
	node.transform = rest.affine_inverse()


static func _skeleton_of(node: Node) -> Skeleton3D:
	var cur: Node = node
	while cur != null:
		if cur is Skeleton3D:
			return cur as Skeleton3D
		cur = cur.get_parent()
	return null


static func _mat(color: Color, roughness: float, metallic: float) -> StandardMaterial3D:
	var key := "%s|%.2f|%.2f" % [color.to_html(), roughness, metallic]
	if _materials.has(key):
		return _materials[key]
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = roughness
	m.metallic = metallic
	m.metallic_specular = 0.35
	_materials[key] = m
	return m


static func _box(size: Vector3, material: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mi.mesh = mesh
	mi.material_override = material
	return mi


static func _cyl(radius: float, height: float, top_radius: float, material: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.bottom_radius = radius
	mesh.top_radius = top_radius if top_radius > 0.0 else radius
	mesh.height = height
	mesh.radial_segments = 10
	mesh.rings = 1
	mi.mesh = mesh
	mi.material_override = material
	return mi


static func _torus(inner_radius: float, outer_radius: float, material: Material, scale_v: Vector3) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := TorusMesh.new()
	mesh.inner_radius = inner_radius
	mesh.outer_radius = outer_radius
	mesh.rings = 24
	mesh.ring_segments = 8
	mi.mesh = mesh
	mi.material_override = material
	mi.scale = scale_v
	return mi
