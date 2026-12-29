extends CharacterBody3D

enum AIState { IDLE, INVESTIGATE, PURSUE, ATTACK, SEARCH, STUNNED, DEAD }

@export_enum("common", "stalker", "brute") var variant: String = "common"
## Aparência (arquétipo da bíblia de referências), independente da variante de
## combate: "auto" segue a variante (common→policial, stalker→paciente,
## brute→tático). Assim dá para usar o visual de paciente/tático sem alterar
## vida, velocidade ou dano.
@export_enum("auto", "police", "patient", "tactical") var archetype: String = "auto"
@export var health: int = 100
@export var move_speed: float = 1.9
@export var detection_distance: float = 18.0
@export var hearing_multiplier: float = 1.0
@export var attack_distance: float = 1.4
@export var damage: int = 18
@export var attack_interval: float = 1.45

@onready var visual: Node3D = $Visual
@onready var alert_label: Label3D = $AlertLabel
@onready var anim_player: AnimationPlayer = $AnimationPlayer

var animation_clock: float = 0.0
var dead: bool = false
var attack_timer: float = 0.0
var stun_timer: float = 0.0
var state: AIState = AIState.IDLE
var last_known_pos: Vector3 = Vector3.ZERO
var search_timer: float = 0.0
var current_anim: String = ""
var knockback_velocity: Vector3 = Vector3.ZERO
var _hit_flash_timer: float = 0.0

func _ready() -> void:
	add_to_group("infected")
	collision_layer = 1
	collision_mask = 3
	_apply_variant_stats()
	_build_animations()
	_play_anim("idle")

const INFECTED_CLIPS: Dictionary = {
	"idle": ["ual2", "Zombie_Idle", true],
	"walk": ["ual2", "Zombie_Walk_Fwd", true],
	"attack": ["ual2", "Zombie_Scratch", false],
	"hit": ["ual1", "Hit_Chest", false],
	"death": ["ual1", "Death01", false],
}
const MALE_BASE: PackedScene = preload("res://assets/characters/base/Superhero_Male_FullBody.gltf")
const FEMALE_BASE: PackedScene = preload("res://assets/characters/base/Superhero_Female_FullBody.gltf")
const TEX_PATIENT: Texture2D = preload("res://assets/characters/variants/body_infected_patient_f.png")
const TEX_TACTICAL: Texture2D = preload("res://assets/characters/variants/body_infected_tactical.png")
const NORMAL_M: Texture2D = preload("res://assets/characters/variants/body_male_normal.png")
const ROUGH_M: Texture2D = preload("res://assets/characters/variants/body_male_roughness.png")
const NORMAL_F: Texture2D = preload("res://assets/characters/variants/body_female_normal.png")
const ROUGH_F: Texture2D = preload("res://assets/characters/variants/body_female_roughness.png")
const HAIR_PATIENT: PackedScene = preload("res://assets/characters/hair/Hair_Long.gltf")
const HAIR_TACTICAL: PackedScene = preload("res://assets/characters/hair/Hair_Buzzed.gltf")
const SKELETON_PATH: String = "Visual/Model/Body/Armature/Skeleton3D"


## Aplica os números da variante de combate e, em seguida, o arquétipo visual.
func _apply_variant_stats() -> void:
	match variant:
		"stalker":
			health = 70
			move_speed = 3.35
			detection_distance = 22.0
			hearing_multiplier = 1.65
			damage = 14
			attack_interval = 1.05
		"brute":
			health = 185
			move_speed = 1.4
			detection_distance = 14.5
			hearing_multiplier = 0.85
			damage = 28
			attack_interval = 1.85
		_:
			pass
	_apply_archetype()


## Arquétipos da bíblia de referências:
## - police: policial infectado (uniforme azul-marinho e equipamento de serviço);
## - patient: paciente de camisola clara da enfermaria (base feminina);
## - tactical: sobrevivente tático infectado, colete escuro marcado POLICE.
func _apply_archetype() -> void:
	var model := visual.get_node_or_null("Model")
	if model == null:
		return
	var chosen: String = archetype
	if chosen == "auto":
		match variant:
			"stalker":
				chosen = "patient"
			"brute":
				chosen = "tactical"
			_:
				chosen = "police"
	match chosen:
		"patient":
			visual.scale = Vector3(0.92, 0.99, 0.92)
			model.call("configure", FEMALE_BASE, TEX_PATIENT, HAIR_PATIENT, Color(0.21, 0.16, 0.12), "none", null, NORMAL_F, ROUGH_F)
			model.call("set_eye_material", _make_eye_material(Color(1.0, 0.48, 0.15, 1.0), Color(1.0, 0.35, 0.08, 1.0), 2.8))
		"tactical":
			visual.scale = Vector3(1.20, 1.13, 1.20)
			model.call("configure", MALE_BASE, TEX_TACTICAL, HAIR_TACTICAL, Color(0.16, 0.15, 0.14), "tactical", null, NORMAL_M, ROUGH_M)
			model.call("set_eye_material", _make_eye_material(Color(0.95, 0.55, 0.20, 1.0), Color(0.90, 0.40, 0.10, 1.0), 2.4))
		_:
			# police: o próprio Infected.tscn já traz o policial infectado.
			pass


func _make_eye_material(albedo: Color, emission: Color, energy: float) -> StandardMaterial3D:
	var em := StandardMaterial3D.new()
	em.albedo_color = albedo
	em.emission_enabled = true
	em.emission = emission
	em.emission_energy_multiplier = energy
	return em


func _build_animations() -> void:
	if anim_player == null:
		return
	if anim_player.has_animation_library(&""):
		anim_player.remove_animation_library(&"")
	anim_player.add_animation_library(&"", CharacterAnimations.build_library(SKELETON_PATH, INFECTED_CLIPS))


func _play_anim(name: String) -> void:
	if anim_player != null and current_anim != name and anim_player.has_animation(name):
		current_anim = name
		anim_player.play(name, 0.16)

func hear_noise(noise_pos: Vector3, noise_radius: float) -> void:
	if dead or state == AIState.PURSUE or state == AIState.ATTACK:
		return
	var dist := global_position.distance_to(noise_pos)
	if dist <= noise_radius * hearing_multiplier:
		last_known_pos = noise_pos
		state = AIState.INVESTIGATE
		search_timer = 5.0

func _can_see_player(player: CharacterBody3D) -> bool:
	var origin: Vector3 = global_position + Vector3(0, 1.25, 0)
	var target: Vector3 = player.global_position + Vector3(0, 1.2, 0)
	var query := PhysicsRayQueryParameters3D.create(origin, target, 3)
	query.collide_with_areas = false
	query.collide_with_bodies = true
	query.exclude = [get_rid()]
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	return not hit.is_empty() and hit.get("collider") == player

func _physics_process(delta: float) -> void:
	if dead:
		return
	attack_timer = maxf(attack_timer - delta, 0.0)
	stun_timer = maxf(stun_timer - delta, 0.0)
	if _hit_flash_timer > 0.0:
		_hit_flash_timer = maxf(_hit_flash_timer - delta, 0.0)
		visual.position.x = sin(_hit_flash_timer * 65.0) * 0.045
		if _hit_flash_timer <= 0.0:
			visual.position.x = 0.0
	if knockback_velocity.length_squared() > 0.01:
		knockback_velocity = knockback_velocity.move_toward(Vector3.ZERO, 22.0 * delta)
	var player := get_tree().get_first_node_in_group("player") as CharacterBody3D
	if player == null:
		return
	var to_player: Vector3 = player.global_position - global_position
	to_player.y = 0.0
	var distance: float = to_player.length()
	var effective_detect: float = detection_distance * (0.65 if bool(player.get("crouching")) else 1.0)
	var visible_to_player: bool = distance <= effective_detect and _can_see_player(player)

	if stun_timer > 0.0:
		state = AIState.STUNNED
		velocity.x = knockback_velocity.x
		velocity.z = knockback_velocity.z
	elif visible_to_player and distance > attack_distance:
		state = AIState.PURSUE
		last_known_pos = player.global_position
		search_timer = 4.5
		var direction: Vector3 = to_player.normalized()
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed
		look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z), Vector3.UP)
	elif visible_to_player and distance <= attack_distance:
		state = AIState.ATTACK
		last_known_pos = player.global_position
		search_timer = 4.5
		velocity.x = move_toward(velocity.x, 0.0, 10.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 10.0 * delta)
		look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z), Vector3.UP)
		if attack_timer <= 0.0:
			player.call("take_damage", damage)
			attack_timer = attack_interval
			current_anim = ""
			_play_anim("attack")
	elif state == AIState.PURSUE or state == AIState.INVESTIGATE or state == AIState.SEARCH:
		search_timer = maxf(search_timer - delta, 0.0)
		var to_last: Vector3 = last_known_pos - global_position
		to_last.y = 0.0
		if to_last.length() > 1.2 and search_timer > 0.0:
			state = AIState.INVESTIGATE
			var dir: Vector3 = to_last.normalized()
			velocity.x = dir.x * (move_speed * 0.78)
			velocity.z = dir.z * (move_speed * 0.78)
			look_at(Vector3(last_known_pos.x, global_position.y, last_known_pos.z), Vector3.UP)
		elif search_timer > 0.0:
			state = AIState.SEARCH
			velocity.x = move_toward(velocity.x, 0.0, 5.0 * delta)
			velocity.z = move_toward(velocity.z, 0.0, 5.0 * delta)
			rotation.y += sin(animation_clock * 2.0) * delta * 0.8
		else:
			state = AIState.IDLE
			velocity.x = move_toward(velocity.x, 0.0, 5.0 * delta)
			velocity.z = move_toward(velocity.z, 0.0, 5.0 * delta)
	else:
		state = AIState.IDLE
		velocity.x = move_toward(velocity.x, 0.0, 5.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 5.0 * delta)

	if not is_on_floor():
		velocity.y -= 24.0 * delta
	elif velocity.y < 0.0:
		velocity.y = 0.0
	move_and_slide()

	animation_clock += delta
	var horiz_speed := Vector2(velocity.x, velocity.z).length()
	if state != AIState.ATTACK and state != AIState.STUNNED:
		if horiz_speed > 0.25:
			_play_anim("walk")
			anim_player.speed_scale = clampf(horiz_speed / 1.8, 0.75, 1.85)
		else:
			_play_anim("idle")
			anim_player.speed_scale = 1.0

	# Indicador sutil de alerta estilo TLOU (? / !)
	if alert_label != null:
		match state:
			AIState.PURSUE, AIState.ATTACK:
				alert_label.text = "!"
				alert_label.modulate = Color(0.96, 0.24, 0.16, 1)
			AIState.INVESTIGATE, AIState.SEARCH:
				alert_label.text = "?"
				alert_label.modulate = Color(0.98, 0.78, 0.22, 1)
			_:
				alert_label.text = ""

func is_stealth_vulnerable() -> bool:
	return not dead and state != AIState.PURSUE and state != AIState.ATTACK

func apply_melee_hit(amount: int, push_dir: Vector3, knockback_force: float, stun_duration: float) -> void:
	if dead:
		return
	health -= amount
	var mult: float = 0.45 if variant == "brute" else 1.0
	var dir := Vector3(push_dir.x, 0.0, push_dir.z).normalized()
	knockback_velocity = dir * (knockback_force * mult)
	stun_timer = maxf(stun_timer, stun_duration * (0.6 if variant == "brute" else 1.0))
	_hit_flash_timer = 0.22
	if alert_label != null:
		alert_label.text = "!"
		alert_label.modulate = Color(1.0, 0.35, 0.2, 1)
	if health <= 0:
		dead = true
		state = AIState.DEAD
		collision_layer = 0
		collision_mask = 0
		if alert_label != null:
			alert_label.text = ""
		_play_anim("death")
		GameState.notify("Infectado (%s) eliminado no corpo a corpo." % variant)
	else:
		current_anim = ""
		_play_anim("hit")
		anim_player.speed_scale = 1.0
		state = AIState.STUNNED
		last_known_pos = global_position - dir * 1.5
		search_timer = 4.0

func take_damage(amount: int) -> void:
	if dead:
		return
	health -= amount
	stun_timer = 0.12 if variant == "brute" else 0.28
	_hit_flash_timer = 0.16
	if alert_label != null:
		alert_label.text = "!"
		alert_label.modulate = Color(1.0, 0.35, 0.2, 1)
	if health <= 0:
		dead = true
		state = AIState.DEAD
		collision_layer = 0
		collision_mask = 0
		if alert_label != null:
			alert_label.text = ""
		_play_anim("death")
		GameState.notify("Infectado (%s) neutralizado." % variant)
	else:
		current_anim = ""
		_play_anim("hit")
