extends Node3D
## Modelo humanoide reutilizável (jogador, NPCs e infectados).
##
## Envolve uma cena importada da Quaternius (assets/characters/base), aplica a
## textura de corpo da variante, anexa cabelo/barba opcionais ao próprio
## esqueleto e monta os equipamentos procedurais (CharacterGear). O nó "HandR"
## (BoneAttachment3D no osso hand_r) fica disponível para prender a arma do
## jogador.

@export var body_texture: Texture2D
@export var normal_texture: Texture2D
@export var roughness_texture: Texture2D
@export var body_roughness: float = 0.9
@export var body_tint: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var hair_scene: PackedScene
@export var hair_tint: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var facial_hair_scene: PackedScene
@export var facial_hair_tint: Color = Color(1.0, 1.0, 1.0, 1.0)
@export_enum("none", "police", "tactical") var gear: String = "none"
@export var eye_material: Material

var skeleton: Skeleton3D
var body_mesh: MeshInstance3D
var eyes_mesh: MeshInstance3D
var hair_mesh: MeshInstance3D
var beard_mesh: MeshInstance3D
var gear_root: Node3D


func _ready() -> void:
	_setup()


## Reconfigura o modelo em tempo de execução (ex.: variante de infectado).
## Troca opcionalmente a cena base (corpo masculino/feminino), textura, cabelo,
## barba, equipamento e tom do cabelo.
func configure(
	base_scene: PackedScene,
	texture: Texture2D,
	hair: PackedScene,
	hair_color: Color = Color(1.0, 1.0, 1.0, 1.0),
	gear_name: String = "none",
	facial_hair: PackedScene = null,
	normal_tex: Texture2D = null,
	roughness_tex: Texture2D = null
) -> void:
	if base_scene != null:
		var old_body := get_node_or_null("Body")
		if old_body != null:
			remove_child(old_body)
			old_body.queue_free()
		var new_body := base_scene.instantiate()
		new_body.name = "Body"
		add_child(new_body)
		move_child(new_body, 0)
	if texture != null:
		body_texture = texture
	if normal_tex != null:
		normal_texture = normal_tex
	if roughness_tex != null:
		roughness_texture = roughness_tex
	hair_scene = hair
	hair_tint = hair_color
	facial_hair_scene = facial_hair
	gear = gear_name
	_setup()


func _setup() -> void:
	body_mesh = null
	eyes_mesh = null
	_free_attached(hair_mesh)
	_free_attached(beard_mesh)
	_free_attached(gear_root)
	hair_mesh = null
	beard_mesh = null
	gear_root = null
	skeleton = get_node_or_null("Body/Armature/Skeleton3D") as Skeleton3D
	if skeleton == null:
		push_warning("CharacterModel: esqueleto não encontrado em %s" % get_path())
		return
	for child in skeleton.get_children():
		if child is MeshInstance3D:
			var mi := child as MeshInstance3D
			var lower := String(mi.name).to_lower()
			if lower.begins_with("eyebrow"):
				continue
			elif lower.begins_with("eye"):
				eyes_mesh = mi
			elif body_mesh == null:
				body_mesh = mi
	_apply_body_material()
	if eye_material != null and eyes_mesh != null:
		eyes_mesh.material_override = eye_material
	_attach_hair()
	_attach_gear()


func _free_attached(node: Node) -> void:
	if node != null and is_instance_valid(node):
		if node.get_parent() != null:
			node.get_parent().remove_child(node)
		node.queue_free()


func _apply_body_material() -> void:
	if body_mesh == null or body_mesh.mesh == null or body_mesh.mesh.get_surface_count() == 0:
		return
	var base_mat := body_mesh.mesh.surface_get_material(0) as BaseMaterial3D
	var mat: BaseMaterial3D = base_mat.duplicate() if base_mat != null else StandardMaterial3D.new()
	if body_texture != null:
		mat.albedo_texture = body_texture
	mat.albedo_color = body_tint
	if normal_texture != null:
		mat.normal_enabled = true
		mat.normal_texture = normal_texture
	if roughness_texture != null:
		mat.roughness_texture = roughness_texture
		mat.roughness = 1.0
	else:
		mat.roughness = body_roughness
	mat.metallic = 0.0
	mat.metallic_specular = 0.3
	body_mesh.material_override = mat


func _attach_hair() -> void:
	if hair_scene != null:
		hair_mesh = _attach_mesh_scene(hair_scene, "Hair", hair_tint)
	if facial_hair_scene != null:
		var tint: Color = facial_hair_tint
		if tint == Color(1.0, 1.0, 1.0, 1.0):
			tint = hair_tint
		beard_mesh = _attach_mesh_scene(facial_hair_scene, "Beard", tint)


## Pega a malha da cena de cabelo/barba importada e reparenta sob o esqueleto
## do personagem (os ossos têm os mesmos nomes do manequim Quaternius).
func _attach_mesh_scene(scene: PackedScene, node_name: String, tint: Color) -> MeshInstance3D:
	var hair_root := scene.instantiate()
	var source := _find_mesh(hair_root)
	if source == null:
		hair_root.free()
		return null
	source.owner = null
	source.get_parent().remove_child(source)
	hair_root.free()
	skeleton.add_child(source)
	source.skeleton = NodePath("..")
	source.name = node_name
	var base_mat := source.mesh.surface_get_material(0) as BaseMaterial3D
	if base_mat != null:
		var mat: BaseMaterial3D = base_mat.duplicate()
		mat.albedo_color = tint
		mat.roughness = 0.72
		mat.metallic = 0.0
		source.material_override = mat
	return source


func _attach_gear() -> void:
	if gear == "none" or gear == "":
		return
	gear_root = CharacterGear.attach(skeleton, gear)


func _find_mesh(node: Node) -> MeshInstance3D:
	if node is MeshInstance3D:
		return node as MeshInstance3D
	for child in node.get_children():
		var found := _find_mesh(child)
		if found != null:
			return found
	return null


## Multiplica a cor do corpo (usado nas variantes de infectado).
func tint_body(color: Color) -> void:
	if body_mesh == null:
		return
	if body_mesh.material_override == null:
		return
	var mat := body_mesh.material_override.duplicate() as BaseMaterial3D
	mat.albedo_color = color
	body_mesh.material_override = mat


## Substitui o material dos olhos (olhos brilhantes dos infectados).
func set_eye_material(material: Material) -> void:
	if eyes_mesh != null:
		eye_material = material
		eyes_mesh.material_override = material


## Ajusta o tom do cabelo (ex.: cabelo grisalho em NPCs).
func set_hair_material(material: Material) -> void:
	if hair_mesh != null:
		hair_mesh.material_override = material
