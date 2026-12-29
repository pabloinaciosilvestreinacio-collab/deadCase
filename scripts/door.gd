extends Node3D

@export var display_name: String = "Porta"
@export var opening_width: float = 2.20
@export_range(75.0, 115.0, 1.0) var open_angle_degrees: float = 102.0
@export var opening_speed: float = 4.6
@export var inside_latch := false
@export var locked: bool = false
@export var required_key: String = ""

@onready var hinge: Node3D = $Hinge
@onready var door_body: AnimatableBody3D = $Hinge/DoorBody
@onready var collision_shape: CollisionShape3D = $Hinge/DoorBody/CollisionShape3D
@onready var interaction_area: Area3D = $InteractionArea

const LEAF_WIDTH: float = 1.22
const LEAF_HEIGHT: float = 2.40
const WALL_HEIGHT: float = 3.24

var is_open: bool = false
var _collision_restore_pending: bool = false

func _ready() -> void:
	add_to_group("interactables")
	add_to_group("doors")
	# A folha continua opaca durante a abertura, sem bloquear o jogador.
	var occluder := AnimatableBody3D.new()
	occluder.name = "CameraLeaf"
	occluder.collision_layer = 16
	occluder.collision_mask = 0
	occluder.sync_to_physics = false
	occluder.transform = door_body.transform
	var leaf := CollisionShape3D.new()
	leaf.shape = collision_shape.shape
	leaf.transform = collision_shape.transform
	occluder.add_child(leaf)
	hinge.add_child(occluder)
	interaction_area.collision_layer = 4
	interaction_area.collision_mask = 0
	interaction_area.monitoring = true
	interaction_area.monitorable = true
	interaction_area.add_to_group("door_sensors")
	door_body.collision_layer = 1
	collision_shape.disabled = false
	_build_solid_surround()

func _build_solid_surround() -> void:
	var frame_mat := StandardMaterial3D.new()
	frame_mat.albedo_color = Color(0.11, 0.08, 0.055, 1.0)
	frame_mat.roughness = 0.88

	var wall_fill_mat := StandardMaterial3D.new()
	wall_fill_mat.albedo_color = Color(0.28, 0.25, 0.22, 1.0)
	wall_fill_mat.roughness = 0.92

	var half_leaf: float = LEAF_WIDTH * 0.5
	var half_open: float = maxf(opening_width * 0.5, half_leaf + 0.08)
	var side_w: float = half_open - half_leaf

	# Enchimentos sólidos laterais (fecham qualquer espaço entre a folha e a parede!)
	if side_w > 0.02:
		_add_static_box("SideFillLeft", Vector3(-(half_leaf + side_w * 0.5), WALL_HEIGHT * 0.5, 0.0), Vector3(side_w + 0.08, WALL_HEIGHT, 0.30), wall_fill_mat)
		_add_static_box("SideFillRight", Vector3(half_leaf + side_w * 0.5, WALL_HEIGHT * 0.5, 0.0), Vector3(side_w + 0.08, WALL_HEIGHT, 0.30), wall_fill_mat)

	# Batentes de madeira encostados exatamente na folha
	_add_static_box("FrameLeft", Vector3(-half_leaf - 0.055, LEAF_HEIGHT * 0.5, 0.0), Vector3(0.11, LEAF_HEIGHT, 0.34), frame_mat)
	_add_static_box("FrameRight", Vector3(half_leaf + 0.055, LEAF_HEIGHT * 0.5, 0.0), Vector3(0.11, LEAF_HEIGHT, 0.34), frame_mat)

	# Verga / bandeira superior (fecha completamente o vão até o teto!)
	var top_h: float = WALL_HEIGHT - LEAF_HEIGHT
	_add_static_box("HeaderWall", Vector3(0.0, LEAF_HEIGHT + top_h * 0.5, 0.0), Vector3(opening_width + 0.16, top_h + 0.04, 0.32), wall_fill_mat)
	_add_static_box("FrameTop", Vector3(0.0, LEAF_HEIGHT + 0.06, 0.0), Vector3(LEAF_WIDTH + 0.22, 0.12, 0.36), frame_mat)

	# Arandela sutil quente acima da porta
	var indicator := OmniLight3D.new()
	indicator.name = "DoorIndicatorLight"
	indicator.position = Vector3(0.0, 2.58, 0.45)
	indicator.light_color = Color(1.0, 0.66, 0.30, 1.0)
	indicator.light_energy = 0.45
	indicator.omni_range = 3.2
	indicator.shadow_enabled = false
	add_child(indicator)

func _add_static_box(node_name: String, local_position: Vector3, dimensions: Vector3, material: Material) -> void:
	var body := StaticBody3D.new()
	body.name = node_name
	body.position = local_position
	body.collision_layer = 1
	body.collision_mask = 1
	var mesh_inst := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = dimensions
	mesh_inst.mesh = box
	mesh_inst.material_override = material
	body.add_child(mesh_inst)
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = dimensions
	col.shape = shape
	body.add_child(col)
	add_child(body)

func get_interaction_prompt() -> String:
	return "E — Fechar %s" % display_name if is_open else "E — Abrir %s" % display_name

func interact(_player: Node = null) -> void:
	if locked:
		var inside: bool = inside_latch and _player is Node3D and to_local(_player.global_position).z < -0.2
		if not inside and not GameState.has_item(required_key):
			GameState.notify("Chave na recepção. Há uma entrada de serviço nos fundos." if inside_latch else "Trancada. É necessária uma chave.")
			return
		locked = false

	is_open = not is_open
	if is_open:
		collision_shape.disabled = true
		door_body.collision_layer = 0
		_collision_restore_pending = false
		GameState.notify("%s aberta." % display_name.capitalize())
	else:
		_collision_restore_pending = true
		GameState.notify("%s fechada." % display_name.capitalize())

func _physics_process(delta: float) -> void:
	var target_angle: float = deg_to_rad(open_angle_degrees) if is_open else 0.0
	hinge.rotation.y = lerp_angle(hinge.rotation.y, target_angle, minf(delta * opening_speed, 1.0))

	if _collision_restore_pending and absf(hinge.rotation.y) <= deg_to_rad(5.0):
		collision_shape.disabled = false
		door_body.collision_layer = 1
		_collision_restore_pending = false
