extends CharacterBody3D

signal health_changed(current: int, maximum: int)
signal ammunition_changed(magazine: int, reserve: int)
signal died

@export var walk_speed: float = 4.0
@export var run_speed: float = 6.3
@export var crouch_speed: float = 2.0
@export var aim_speed: float = 2.4
@export var acceleration: float = 16.0
@export var deceleration: float = 20.0
@export var turn_speed: float = 10.0
@export var jump_strength: float = 5.6
@export var mouse_sensitivity: float = 0.0022
@export var interaction_distance: float = 3.2
@export var weapon_damage: int = 44

var health: int = 100
var maximum_health: int = 100
var stamina: float = 100.0
var max_stamina: float = 100.0
var magazine: int = 12
var magazine_size: int = 12
var active: bool = true
var dead: bool = false
var aiming: bool = false
var crouching: bool = false
var flashlight_on: bool = true
var shot_cooldown: float = 0.0
var muzzle_timer: float = 0.0
var reload_timer: float = 0.0
var hit_reaction_timer: float = 0.0
var shake_strength: float = 0.0
var melee_timer: float = 0.0
var melee_combo: int = 0
var melee_combo_reset: float = 0.0
var melee_hit_pending: bool = false
var melee_pending_dmg: int = 0
var melee_pending_kb: float = 0.0
var melee_pending_stun: float = 0.0
var melee_stealth_strike: bool = false
var dodge_timer: float = 0.0
var dodge_dir: Vector3 = Vector3.ZERO
var _hitstop_timer: float = 0.0
var current_interactable: Node = null
var animation_clock: float = 0.0
var current_shoulder_offset: float = 0.62
var current_cam_height: float = 1.66
var current_anim_name: String = "idle"
var _last_sector: String = ""
var _sector_timer: float = 0.0
var _step_noise_timer: float = 0.0

const PLAYER_CLIPS: Dictionary = {
	"idle": ["ual1", "Idle", true],
	"walk": ["ual1", "Walk", true],
	"run": ["ual1", "Sprint", true],
	"crouch_walk": ["ual1", "Crouch_Fwd", true],
	"crouch_idle": ["ual1", "Crouch_Idle", true],
	"aim": ["ual1", "Pistol_Aim_Neutral", true],
	"shoot": ["ual1", "Pistol_Shoot", false],
	"reload": ["ual1", "Pistol_Reload", false],
	"jump": ["ual1", "Jump", true],
	"melee_1": ["ual1", "Punch_Jab", false],
	"melee_2": ["ual1", "Punch_Cross", false],
	"melee_3": ["ual1", "Sword_Attack", false],
	"dodge": ["ual1", "Roll", false],
	"death": ["ual1", "Death01", false],
	"hit": ["ual1", "Hit_Chest", false],
}
const SKELETON_PATH: String = "Visual/Model/Body/Armature/Skeleton3D"
const WEAPON_ROOT: String = "Visual/Model/Body/Armature/Skeleton3D/HandR/Weapon"

@onready var collision_shape: CollisionShape3D = $CollisionShape3D
@onready var visual: Node3D = $Visual
@onready var camera_pivot: Node3D = $CameraPivot
@onready var pitch_pivot: Node3D = $CameraPivot/PitchPivot
@onready var spring_arm: SpringArm3D = $CameraPivot/PitchPivot/SpringArm3D
@onready var camera: Camera3D = $CameraPivot/PitchPivot/SpringArm3D/Camera3D
@onready var flashlight: SpotLight3D = $CameraPivot/PitchPivot/Flashlight
@onready var weapon_visual: Node3D = get_node_or_null(WEAPON_ROOT) as Node3D
@onready var muzzle_flash: MeshInstance3D = get_node_or_null(WEAPON_ROOT + "/MuzzleFlash") as MeshInstance3D
@onready var muzzle_light: OmniLight3D = get_node_or_null(WEAPON_ROOT + "/MuzzleLight") as OmniLight3D
@onready var anim_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	add_to_group("player")
	_setup_input_actions()
	if collision_shape.shape is CapsuleShape3D:
		collision_shape.shape = collision_shape.shape.duplicate()
	if spring_arm.shape is SphereShape3D:
		spring_arm.shape = spring_arm.shape.duplicate()
	spring_arm.add_excluded_object(get_rid())
	spring_arm.collision_mask = 1
	camera.current = true
	flashlight.visible = flashlight_on
	_build_animations()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	GameState.inventory_changed.connect(_on_inventory_changed)
	_on_inventory_changed(GameState.inventory)
	_emit_status()


func _build_animations() -> void:
	if anim_player == null:
		return
	if anim_player.has_animation_library(&""):
		anim_player.remove_animation_library(&"")
	var lib: AnimationLibrary = CharacterAnimations.build_library(SKELETON_PATH, PLAYER_CLIPS)
	anim_player.add_animation_library(&"", lib)
	anim_player.play(&"idle")


func _setup_input_actions() -> void:
	_add_key_action("move_forward", KEY_W)
	_add_key_action("move_back", KEY_S)
	_add_key_action("move_left", KEY_A)
	_add_key_action("move_right", KEY_D)
	_add_key_action("run", KEY_SHIFT)
	_add_key_action("crouch", KEY_CTRL)
	_add_key_action("jump", KEY_SPACE)
	_add_key_action("interact", KEY_E)
	_add_key_action("reload", KEY_R)
	_add_key_action("heal", KEY_H)
	_add_key_action("flashlight", KEY_F)
	_add_key_action("melee", KEY_V)
	_add_key_action("melee", KEY_Q)
	_add_key_action("dodge", KEY_C)
	_add_mouse_action("fire", MOUSE_BUTTON_LEFT)
	_add_mouse_action("aim", MOUSE_BUTTON_RIGHT)


func _add_key_action(action_name: StringName, key: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	var event_phys := InputEventKey.new()
	event_phys.physical_keycode = key
	if not InputMap.action_has_event(action_name, event_phys):
		InputMap.action_add_event(action_name, event_phys)
	var event_key := InputEventKey.new()
	event_key.keycode = key
	if not InputMap.action_has_event(action_name, event_key):
		InputMap.action_add_event(action_name, event_key)


func _add_mouse_action(action_name: StringName, button: MouseButton) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	var event := InputEventMouseButton.new()
	event.button_index = button
	if not InputMap.action_has_event(action_name, event):
		InputMap.action_add_event(action_name, event)


func _unhandled_input(event: InputEvent) -> void:
	if dead or GameState.modal_open:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion := event as InputEventMouseMotion
		var sens: float = mouse_sensitivity * (0.68 if aiming else 1.0)
		if aiming:
			rotation.y -= motion.relative.x * sens
			camera_pivot.rotation.y = 0.0
		else:
			camera_pivot.rotation.y -= motion.relative.x * sens
		pitch_pivot.rotation.x = clampf(
			pitch_pivot.rotation.x - motion.relative.y * sens,
			deg_to_rad(-44.0),
			deg_to_rad(56.0)
		)
	elif event.is_action_pressed("reload"):
		_reload()
	elif event.is_action_pressed("heal"):
		_use_medical_item()
	elif event.is_action_pressed("fire"):
		_fire()
	elif event.is_action_pressed("melee"):
		_perform_melee()
	elif event.is_action_pressed("dodge"):
		_perform_dodge()
	elif event.is_action_pressed("flashlight"):
		flashlight_on = not flashlight_on
		flashlight.visible = flashlight_on
		var ui := get_tree().get_first_node_in_group("game_ui")
		if ui != null and ui.has_method("set_flashlight_state"):
			ui.call("set_flashlight_state", flashlight_on)


func _physics_process(delta: float) -> void:
	if dead:
		return
	if _hitstop_timer > 0.0:
		_hitstop_timer = maxf(_hitstop_timer - delta, 0.0)
		return
	if shot_cooldown > 0.0:
		shot_cooldown = maxf(shot_cooldown - delta, 0.0)
	if reload_timer > 0.0:
		reload_timer = maxf(reload_timer - delta, 0.0)
	if hit_reaction_timer > 0.0:
		hit_reaction_timer = maxf(hit_reaction_timer - delta, 0.0)
	if melee_combo_reset > 0.0:
		melee_combo_reset = maxf(melee_combo_reset - delta, 0.0)
		if melee_combo_reset <= 0.0:
			melee_combo = 0
	if melee_timer > 0.0:
		melee_timer = maxf(melee_timer - delta, 0.0)
		if melee_hit_pending and melee_timer <= 0.24:
			melee_hit_pending = false
			_execute_melee_hit()
	if dodge_timer > 0.0:
		dodge_timer = maxf(dodge_timer - delta, 0.0)
	if muzzle_timer > 0.0:
		muzzle_timer = maxf(muzzle_timer - delta, 0.0)
		if muzzle_timer <= 0.0:
			muzzle_flash.visible = false
			muzzle_light.visible = false
	if shake_strength > 0.0:
		shake_strength = maxf(shake_strength - delta * 4.5, 0.0)

	if GameState.modal_open:
		velocity.x = move_toward(velocity.x, 0.0, deceleration * delta)
		velocity.z = move_toward(velocity.z, 0.0, deceleration * delta)
		_apply_gravity(delta)
		move_and_slide()
		return

	var aim_now: bool = Input.is_action_pressed("aim") and GameState.has_weapon
	if aim_now and not aiming:
		rotation.y = camera_pivot.global_rotation.y
		camera_pivot.rotation.y = 0.0
	aiming = aim_now
	_set_crouch(Input.is_action_pressed("crouch"))

	var input_vector: Vector2 = Input.get_vector(
		"move_left", "move_right", "move_forward", "move_back"
	)
	var camera_basis: Basis = camera_pivot.global_transform.basis
	var camera_forward: Vector3 = -camera_basis.z
	var camera_right: Vector3 = camera_basis.x
	camera_forward.y = 0.0
	camera_right.y = 0.0
	camera_forward = camera_forward.normalized()
	camera_right = camera_right.normalized()

	var direction: Vector3 = (camera_right * input_vector.x + camera_forward * -input_vector.y).normalized()
	var is_running: bool = Input.is_action_pressed("run") and input_vector.length() > 0.1 and not crouching and not aiming and stamina > 4.0 and melee_timer <= 0.0
	if dodge_timer > 0.0:
		velocity.x = dodge_dir.x * 8.4
		velocity.z = dodge_dir.z * 8.4
	elif melee_timer > 0.0:
		var fwd := -global_transform.basis.z.normalized()
		var lunge: float = 2.6 if melee_timer > 0.22 else 0.0
		velocity.x = move_toward(velocity.x, fwd.x * lunge, 22.0 * delta)
		velocity.z = move_toward(velocity.z, fwd.z * lunge, 22.0 * delta)
	else:
		var speed: float = walk_speed
		if crouching:
			speed = crouch_speed
		elif aiming:
			speed = aim_speed
		elif is_running:
			speed = run_speed
		var target_velocity: Vector3 = direction * speed
		var rate: float = acceleration if direction.length_squared() > 0.001 else deceleration
		velocity.x = move_toward(velocity.x, target_velocity.x, rate * delta)
		velocity.z = move_toward(velocity.z, target_velocity.z, rate * delta)
	if is_running:
		stamina = maxf(0.0, stamina - 10.0 * delta)
	elif melee_timer <= 0.0 and dodge_timer <= 0.0:
		stamina = minf(max_stamina, stamina + 20.0 * delta)
	var ui_stam := get_tree().get_first_node_in_group("game_ui")
	if ui_stam != null and ui_stam.has_method("set_stamina"):
		ui_stam.call("set_stamina", stamina, max_stamina)
	_apply_gravity(delta)

	if aiming:
		var camera_world_yaw: float = camera_pivot.global_rotation.y
		rotation.y = lerp_angle(rotation.y, camera_world_yaw, 18.0 * delta)
		camera_pivot.rotation.y = wrapf(camera_world_yaw - rotation.y, -PI, PI)
	elif direction.length_squared() > 0.001:
		var camera_world_yaw: float = camera_pivot.global_rotation.y
		var target_yaw: float = atan2(-direction.x, -direction.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, turn_speed * delta)
		camera_pivot.rotation.y = wrapf(camera_world_yaw - rotation.y, -PI, PI)

	if Input.is_action_just_pressed("jump") and is_on_floor() and not crouching:
		velocity.y = jump_strength
	_step_noise_timer = maxf(0.0, _step_noise_timer - delta)
	if direction.length_squared() > 0.01 and is_on_floor() and _step_noise_timer <= 0.0:
		var noise_radius: float = 11.0 if is_running else (1.8 if crouching else (3.0 if aiming else 4.5))
		_emit_noise(noise_radius)
		_step_noise_timer = 0.32 if is_running else (0.65 if crouching else 0.48)

	move_and_slide()
	_animate_player(delta, Vector2(velocity.x, velocity.z).length(), is_running)
	_update_interactable()
	if Input.is_action_just_pressed("interact"):
		_interact()
	_update_camera(delta)
	_update_sector_banner(delta, is_running)


func _animate_player(delta: float, horiz_speed: float, is_running: bool) -> void:
	animation_clock += delta
	if melee_timer > 0.0 or dodge_timer > 0.0:
		return
	var desired_anim: String = "idle"
	if reload_timer > 0.0:
		desired_anim = "reload"
	elif aiming:
		if shot_cooldown > 0.2 and horiz_speed <= 0.35:
			desired_anim = "shoot"
		else:
			desired_anim = "aim"
	elif not is_on_floor() and not crouching:
		desired_anim = "jump"
	elif horiz_speed > 0.35:
		if crouching:
			desired_anim = "crouch_walk"
		elif is_running:
			desired_anim = "run"
		else:
			desired_anim = "walk"
	elif crouching:
		desired_anim = "crouch_idle"
	if anim_player != null and desired_anim != current_anim_name and anim_player.has_animation(desired_anim):
		current_anim_name = desired_anim
		anim_player.play(desired_anim, 0.15)

	# Reação de impacto: inclinação lateral leve do conjunto visual
	var recoil_tilt: float = hit_reaction_timer * 0.25
	visual.rotation.z = lerp_angle(visual.rotation.z, recoil_tilt, delta * 12.0)


func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= float(ProjectSettings.get_setting("physics/3d/default_gravity", 24.0)) * delta
	elif velocity.y < 0.0:
		velocity.y = 0.0


func _set_crouch(value: bool) -> void:
	if crouching == value:
		return
	crouching = value
	var capsule := collision_shape.shape as CapsuleShape3D
	if capsule != null:
		capsule.height = 1.25 if crouching else 1.85
		collision_shape.position.y = capsule.height * 0.5


func _update_camera(delta: float) -> void:
	# Altura suave do pivô (agachado vs em pé)
	var target_height: float = 1.18 if crouching else 1.68
	current_cam_height = lerpf(current_cam_height, target_height, delta * 10.0)
	camera_pivot.position.y = current_cam_height

	# Distância e FOV estilo The Last of Us (câmera bem posicionada sobre o ombro direito)
	var target_length: float = 2.65 if not aiming else 1.65
	var target_fov: float = 68.0 if not aiming else 50.0
	spring_arm.spring_length = lerpf(spring_arm.spring_length, target_length, delta * 10.0)
	camera.fov = lerpf(camera.fov, target_fov, delta * 10.0)

	# --- CÂMERA SOBRE O OMBRO REAL + ANTI-CLIPPING DE PAREDES ---
	# Nota: SpringArm3D sobrescreve child.position todo frame; por isso o offset lateral DEVE ser aplicado em camera.h_offset!
	var desired_shoulder: float = 0.80 if aiming else 0.64
	var space := get_world_3d().direct_space_state
	var head_origin: Vector3 = camera_pivot.global_position
	var cam_right: Vector3 = camera_pivot.global_transform.basis.x.normalized()
	var shoulder_end: Vector3 = head_origin + cam_right * (desired_shoulder + 0.28)
	var lat_query := PhysicsRayQueryParameters3D.create(head_origin, shoulder_end, 1)
	lat_query.collide_with_areas = false
	lat_query.collide_with_bodies = true
	lat_query.exclude = [get_rid()]
	var lat_hit: Dictionary = space.intersect_ray(lat_query)
	var allowed_shoulder: float = desired_shoulder
	if not lat_hit.is_empty():
		var hit_dist: float = head_origin.distance_to(lat_hit["position"])
		allowed_shoulder = maxf(0.0, hit_dist - 0.28)
	current_shoulder_offset = lerpf(current_shoulder_offset, allowed_shoulder, delta * 14.0)

	# Shake sutil somado ao h_offset / v_offset
	var shake_x: float = randf_range(-1.0, 1.0) * shake_strength * 0.045 if shake_strength > 0.001 else 0.0
	var shake_y: float = randf_range(-1.0, 1.0) * shake_strength * 0.045 if shake_strength > 0.001 else 0.0
	camera.h_offset = current_shoulder_offset + shake_x
	camera.v_offset = (0.14 if aiming else 0.16) + shake_y

	# Oculta o boneco apenas se a câmera encostar literalmente na nuca
	visual.visible = spring_arm.get_hit_length() > 0.45

	var ui := get_tree().get_first_node_in_group("game_ui")
	if ui != null:
		ui.call("set_aiming", aiming)


func _update_sector_banner(delta: float, is_running: bool) -> void:
	var ui := get_tree().get_first_node_in_group("game_ui")
	if ui == null:
		return
	if ui.has_method("set_stance"):
		var stance: String = "EM PÉ"
		if crouching:
			stance = "AGACHADO (FURTIVO)"
		elif aiming:
			stance = "MIRANDO"
		elif is_running:
			stance = "CORRENDO"
		ui.call("set_stance", stance, crouching)

	_sector_timer += delta
	if _sector_timer < 0.35:
		return
	_sector_timer = 0.0
	var p := global_position
	var sector := ""
	if Vector2(p.x, p.z).distance_to(Vector2(0, 14)) < 9.0:
		sector = "RECEPÇÃO"
	elif Vector2(p.x, p.z).distance_to(Vector2(-20, 0)) < 7.5:
		sector = "CABANA 07"
	elif Vector2(p.x, p.z).distance_to(Vector2(18, 0)) < 7.5:
		sector = "DEPÓSITO"
	elif Vector2(p.x, p.z).distance_to(Vector2(20, -20)) < 9.0:
		sector = "ENFERMARIA"
	elif Vector2(p.x, p.z).distance_to(Vector2(0, -30)) < 8.0:
		sector = "SALA DO GERADOR"
	elif Vector2(p.x, p.z).distance_to(Vector2(-22, -31)) < 8.0:
		sector = "EXTRAÇÃO"
	if sector != "" and sector != _last_sector:
		_last_sector = sector
		if ui.has_method("show_sector_banner"):
			ui.call("show_sector_banner", sector)
	elif sector == "":
		_last_sector = ""


func _find_interactable(node: Node) -> Node:
	var current: Node = node
	while current != null:
		if current.has_method("interact") and current.has_method("get_interaction_prompt"):
			return current
		current = current.get_parent()
	return null


func _update_interactable() -> void:
	var candidate: Node = null
	var screen_center: Vector2 = get_viewport().get_visible_rect().size * 0.5
	var origin: Vector3 = camera.project_ray_origin(screen_center)
	var ray_length: float = interaction_distance + spring_arm.spring_length + 1.25
	var finish: Vector3 = origin + camera.project_ray_normal(screen_center) * ray_length
	var query := PhysicsRayQueryParameters3D.create(origin, finish, 5)
	query.collide_with_areas = true
	query.collide_with_bodies = true
	query.exclude = [get_rid()]
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		candidate = _find_interactable(hit.get("collider") as Node)

	var camera_forward: Vector3 = -camera_pivot.global_transform.basis.z
	camera_forward.y = 0.0
	camera_forward = camera_forward.normalized()
	var best_distance: float = interaction_distance + 0.25
	if is_instance_valid(candidate):
		var candidate_3d := candidate as Node3D
		if candidate_3d != null:
			best_distance = global_position.distance_to(Vector3(candidate_3d.global_position.x, global_position.y, candidate_3d.global_position.z))
			var candidate_range: float = 2.95 if candidate.is_in_group("doors") else interaction_distance + 0.25
			if best_distance > candidate_range:
				candidate = null
				best_distance = interaction_distance + 0.25

	for target in get_tree().get_nodes_in_group("interactables"):
		if not is_instance_valid(target) or not target.has_method("interact"):
			continue
		var target_3d := target as Node3D
		if target_3d == null:
			continue
		var flat_delta: Vector3 = target_3d.global_position - global_position
		flat_delta.y = 0.0
		var distance: float = flat_delta.length()
		var is_door: bool = target.is_in_group("doors")
		var allowed_distance: float = 2.95 if is_door else interaction_distance + 0.25
		if distance < 0.05 or distance > allowed_distance:
			continue
		var toward_target: Vector3 = target_3d.global_position - global_position
		toward_target.y = 0.0
		var facing: float = camera_forward.dot(toward_target.normalized())
		var minimum_facing: float = -0.15 if is_door else 0.12
		if facing < minimum_facing:
			continue
		if distance < best_distance:
			best_distance = distance
			candidate = target

	if candidate != current_interactable:
		current_interactable = candidate
		var ui := get_tree().get_first_node_in_group("game_ui")
		if ui != null:
			if is_instance_valid(current_interactable):
				ui.call("show_interaction_prompt", current_interactable.call("get_interaction_prompt"))
			else:
				ui.call("hide_interaction_prompt")


func _interact() -> void:
	_update_interactable()
	if not is_instance_valid(current_interactable):
		GameState.notify("Aproxime-se de uma porta ou objeto e pressione E.")
		return
	var target: Node = current_interactable
	if target.has_method("interact"):
		target.call("interact", self)
	if target.is_in_group("doors") and is_instance_valid(target):
		var ui := get_tree().get_first_node_in_group("game_ui")
		if ui != null:
			ui.call("show_interaction_prompt", target.call("get_interaction_prompt"))


func _fire() -> void:
	if not GameState.has_weapon:
		GameState.notify("Você ainda não encontrou uma arma. Procure no depósito.")
		return
	if not aiming or shot_cooldown > 0.0 or reload_timer > 0.0:
		return
	if magazine <= 0:
		GameState.notify("Carregador vazio. Pressione R para recarregar.")
		return
	magazine -= 1
	shot_cooldown = 0.28
	muzzle_timer = 0.06
	muzzle_flash.visible = true
	muzzle_light.visible = true
	shake_strength = 0.55
	_emit_noise(28.0)
	pitch_pivot.rotation.x = clampf(pitch_pivot.rotation.x + deg_to_rad(1.15), deg_to_rad(-44.0), deg_to_rad(56.0))
	_emit_status()

	# A câmera usa h_offset/v_offset para ficar sobre o ombro: o frustum é deslocado
	# sem mover o transform, então o raio precisa sair do centro real da tela.
	var screen_center: Vector2 = get_viewport().get_visible_rect().size * 0.5
	var origin: Vector3 = camera.project_ray_origin(screen_center)
	var direction: Vector3 = camera.project_ray_normal(screen_center)
	var finish: Vector3 = origin + direction * 70.0
	var query := PhysicsRayQueryParameters3D.create(origin, finish, 1)
	query.collide_with_areas = false
	query.collide_with_bodies = true
	query.exclude = [get_rid()]
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		var target := hit.get("collider") as Node
		while target != null:
			if target.has_method("take_damage"):
				target.call("take_damage", weapon_damage)
				var ui := get_tree().get_first_node_in_group("game_ui")
				if ui != null and ui.has_method("show_hitmarker"):
					ui.call("show_hitmarker")
				break
			target = target.get_parent()


func _use_medical_item() -> void:
	if health >= maximum_health:
		GameState.notify("Sua saúde já está cheia.")
		return
	var healing: int = GameState.use_medical_item()
	if healing <= 0:
		GameState.notify("Você não tem itens médicos.")
		return
	heal(healing)
	GameState.notify("Você recuperou %d pontos de vida." % healing)


func _reload() -> void:
	if not GameState.has_weapon or magazine >= magazine_size or reload_timer > 0.0:
		return
	var needed: int = magazine_size - magazine
	var loaded: int = GameState.take_ammo(needed)
	if loaded <= 0:
		GameState.notify("Sem munição reserva.")
		return
	reload_timer = 0.75
	magazine += loaded
	_emit_status()
	GameState.notify("Recarregado: %d/%d" % [magazine, magazine_size])


func _perform_melee() -> void:
	if melee_timer > 0.0 or dodge_timer > 0.0 or reload_timer > 0.0:
		return
	if stamina < 16.0:
		GameState.notify("Sem fôlego! Aguarde recuperar energia.")
		return
	stamina = maxf(0.0, stamina - 18.0)

	# Alinha suavemente com a direção da câmera ao golpear
	var cam_fwd := -camera_pivot.global_transform.basis.z
	cam_fwd.y = 0.0
	if cam_fwd.length_squared() > 0.001:
		cam_fwd = cam_fwd.normalized()
		rotation.y = atan2(-cam_fwd.x, -cam_fwd.z)

	# Verifica possibilidade de Ataque Furtivo (Stealth Takedown) estilo TLOU
	melee_stealth_strike = false
	if crouching:
		for enemy in get_tree().get_nodes_in_group("infected"):
			if not is_instance_valid(enemy) or not enemy.has_method("is_stealth_vulnerable"):
				continue
			if bool(enemy.call("is_stealth_vulnerable")):
				var e3 := enemy as Node3D
				if e3 != null and global_position.distance_to(e3.global_position) <= 2.35:
					melee_stealth_strike = true
					break

	melee_combo = (melee_combo % 3) + 1
	melee_combo_reset = 1.25
	melee_hit_pending = true
	if melee_stealth_strike:
		melee_pending_dmg = 120
		melee_pending_kb = 4.5
		melee_pending_stun = 1.3
		melee_timer = 0.50
		current_anim_name = "melee_3"
		anim_player.play(&"melee_3", 0.08)
		_emit_noise(4.0)
	elif melee_combo == 1:
		melee_pending_dmg = 26
		melee_pending_kb = 3.8
		melee_pending_stun = 0.45
		melee_timer = 0.42
		current_anim_name = "melee_1"
		anim_player.play(&"melee_1", 0.06)
		_emit_noise(9.0)
	elif melee_combo == 2:
		melee_pending_dmg = 32
		melee_pending_kb = 4.4
		melee_pending_stun = 0.55
		melee_timer = 0.46
		current_anim_name = "melee_2"
		anim_player.play(&"melee_2", 0.06)
		_emit_noise(10.0)
	else:
		melee_pending_dmg = 44
		melee_pending_kb = 8.2
		melee_pending_stun = 0.95
		melee_timer = 0.56
		current_anim_name = "melee_3"
		anim_player.play(&"melee_3", 0.06)
		_emit_noise(12.0)


func _execute_melee_hit() -> void:
	var fwd := -global_transform.basis.z
	fwd.y = 0.0
	fwd = fwd.normalized()
	var hit_any: bool = false
	var space := get_world_3d().direct_space_state
	var origin := global_position + Vector3(0, 1.15, 0)
	for enemy in get_tree().get_nodes_in_group("infected"):
		if not is_instance_valid(enemy):
			continue
		var e3 := enemy as Node3D
		if e3 == null:
			continue
		var to_e := e3.global_position - global_position
		to_e.y = 0.0
		var dist := to_e.length()
		if dist > 2.45:
			continue
		if dist > 0.1 and fwd.dot(to_e.normalized()) < 0.25:
			continue
		# Não atravessa paredes
		var q := PhysicsRayQueryParameters3D.create(origin, e3.global_position + Vector3(0, 1.15, 0), 1)
		q.exclude = [get_rid()]
		var ray := space.intersect_ray(q)
		if not ray.is_empty() and ray.get("collider") != enemy:
			continue
		if enemy.has_method("apply_melee_hit"):
			enemy.call("apply_melee_hit", melee_pending_dmg, fwd, melee_pending_kb, melee_pending_stun)
			hit_any = true
		elif enemy.has_method("take_damage"):
			enemy.call("take_damage", melee_pending_dmg)
			hit_any = true
	if hit_any:
		_hitstop_timer = 0.045
		shake_strength = 0.65 if melee_stealth_strike or melee_combo == 3 else 0.42
		var ui := get_tree().get_first_node_in_group("game_ui")
		if ui != null and ui.has_method("show_hitmarker"):
			ui.call("show_hitmarker")
		if melee_stealth_strike:
			GameState.notify("ELIMINAÇÃO FURTIVA!")


func _perform_dodge() -> void:
	if dodge_timer > 0.0 or melee_timer > 0.0 or crouching:
		return
	if stamina < 22.0:
		return
	stamina = maxf(0.0, stamina - 24.0)
	var input_v := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var cam_b := camera_pivot.global_transform.basis
	var fwd := -cam_b.z
	var right := cam_b.x
	fwd.y = 0.0
	right.y = 0.0
	var d := (right * input_v.x + fwd * -input_v.y)
	if d.length_squared() < 0.01:
		d = -fwd
	dodge_dir = d.normalized()
	dodge_timer = 0.34
	current_anim_name = "dodge"
	anim_player.play(&"dodge", 0.06)
	_emit_noise(6.0)


func take_damage(amount: int) -> void:
	if dead or dodge_timer > 0.10:
		return
	health = maxi(0, health - amount)
	hit_reaction_timer = 0.35
	shake_strength = 0.85
	var ui := get_tree().get_first_node_in_group("game_ui")
	if ui != null and ui.has_method("flash_damage"):
		ui.call("flash_damage")
	_emit_status()
	if health <= 0:
		dead = true
		active = false
		if anim_player != null and anim_player.has_animation("death"):
			anim_player.play(&"death")
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		died.emit()
		if ui != null:
			ui.call("show_death")


func heal(amount: int) -> void:
	if dead:
		return
	health = mini(maximum_health, health + amount)
	_emit_status()


func _emit_noise(radius: float) -> void:
	for enemy in get_tree().get_nodes_in_group("infected"):
		if is_instance_valid(enemy) and enemy.has_method("hear_noise"):
			enemy.call("hear_noise", global_position, radius)


func _on_inventory_changed(_items: Array) -> void:
	weapon_visual.visible = GameState.has_weapon
	_emit_status()


func _emit_status() -> void:
	health_changed.emit(health, maximum_health)
	ammunition_changed.emit(magazine, GameState.get_item_quantity("ammo_9mm"))
	var ui := get_tree().get_first_node_in_group("game_ui")
	if ui != null:
		ui.call("set_player_status", health, maximum_health, magazine, GameState.get_item_quantity("ammo_9mm"))
