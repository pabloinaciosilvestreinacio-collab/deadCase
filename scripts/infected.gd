extends CharacterBody3D

enum AIState { IDLE, INVESTIGATE, PURSUE, ATTACK, SEARCH, STUNNED, DEAD }

@export_enum("common", "stalker", "brute") var variant: String = "common"
@export var health: int = 100
@export var move_speed: float = 1.9
@export var detection_distance: float = 18.0
@export var hearing_multiplier: float = 1.0
@export var attack_distance: float = 1.4
@export var damage: int = 18
@export var attack_interval: float = 1.45

@onready var visual: Node3D = $Visual
@export var human_model: PackedScene
var human: Node3D
var human_anim: AnimationPlayer
@onready var left_arm: Node3D = $Visual/LeftArm
@onready var right_arm: Node3D = $Visual/RightArm
@onready var left_leg: Node3D = $Visual/LeftLeg
@onready var right_leg: Node3D = $Visual/RightLeg
@onready var head_node: Node3D = $Visual/Head
@onready var alert_label: Label3D = $AlertLabel
@onready var anim_player: AnimationPlayer = $AnimationPlayer

var animation_clock: float = 0.0
var dead: bool = false
var contact_delay := 0.0
var attack_timer: float = 0.0
var stun_timer: float = 0.0
var state: AIState = AIState.IDLE
var last_known_pos: Vector3 = Vector3.ZERO
var search_timer: float = 0.0
var current_anim: String = ""
var knockback_velocity: Vector3 = Vector3.ZERO
var _hit_flash_timer: float = 0.0

func _ready() -> void:
	human = human_model.instantiate() as Node3D
	human.name = "HumanVisual"
	human.rotation.y = PI
	visual.add_child(human)
	add_to_group("infected")
	collision_layer = 1
	collision_mask = 3
	_apply_variant_stats()
	for mesh in visual.find_children("*", "MeshInstance3D", true, false):
		if not human.is_ancestor_of(mesh):
			mesh.visible = false
	human_anim = human.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if human_anim:
		for clip in ["infected_idle", "infected_walk", "infected_run"]:
			human_anim.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
		for mesh in human.find_children("*", "MeshInstance3D", true, false):
			var instance := mesh as MeshInstance3D
			if instance:
				var part := str(instance.name).to_lower()
				if part.begins_with("mochila") or part.begins_with("bolso") or part.begins_with("tampa") or part.begins_with("alca"):
					instance.visible = false
				instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
				for surface in range(instance.get_surface_override_material_count()):
					var original := instance.get_active_material(surface) as StandardMaterial3D
					if original:
						var tinted := original.duplicate() as StandardMaterial3D
						tinted.albedo_color *= Color(0.65, 0.72, 0.62) if variant != "brute" else Color(0.62, 0.55, 0.51)
						instance.set_surface_override_material(surface, tinted)
	_build_animations()
	_play_anim("idle")

func _apply_variant_stats() -> void:
	var torso := visual.get_node_or_null("Torso") as MeshInstance3D
	var eye_l := visual.get_node_or_null("Head/EyeLeft") as MeshInstance3D
	var eye_r := visual.get_node_or_null("Head/EyeRight") as MeshInstance3D
	match variant:
		"stalker":
			health = 70
			move_speed = 3.35
			detection_distance = 22.0
			hearing_multiplier = 1.65
			damage = 14
			attack_interval = 1.05
			visual.scale = Vector3(0.99, 0.98, 0.99)
			if torso != null:
				var m := StandardMaterial3D.new()
				m.albedo_color = Color(0.24, 0.14, 0.12, 1)
				m.roughness = 0.9
				torso.material_override = m
			if eye_l != null and eye_r != null:
				var em := StandardMaterial3D.new()
				em.albedo_color = Color(1.0, 0.48, 0.15, 1)
				em.emission_enabled = true
				em.emission = Color(1.0, 0.35, 0.08, 1)
				em.emission_energy_multiplier = 2.8
				eye_l.material_override = em
				eye_r.material_override = em
		"brute":
			health = 185
			move_speed = 1.4
			detection_distance = 14.5
			hearing_multiplier = 0.85
			damage = 28
			attack_interval = 1.85
			visual.scale = Vector3(1.07, 1.06, 1.07)
			if torso != null:
				var bm := StandardMaterial3D.new()
				bm.albedo_color = Color(0.11, 0.11, 0.12, 1)
				bm.roughness = 0.85
				torso.material_override = bm
		_:
			pass

func _build_animations() -> void:
	if anim_player == null:
		return
	var lib := AnimationLibrary.new()

	var a_idle := Animation.new()
	a_idle.length = 2.2
	a_idle.loop_mode = Animation.LOOP_LINEAR
	var ti := a_idle.add_track(Animation.TYPE_VALUE)
	a_idle.track_set_path(ti, NodePath("Visual:rotation:z"))
	a_idle.track_insert_key(ti, 0.0, -0.04)
	a_idle.track_insert_key(ti, 1.1, 0.04)
	a_idle.track_insert_key(ti, 2.2, -0.04)
	var th := a_idle.add_track(Animation.TYPE_VALUE)
	a_idle.track_set_path(th, NodePath("Visual/Head:rotation:z"))
	a_idle.track_insert_key(th, 0.0, 0.09)
	a_idle.track_insert_key(th, 1.1, -0.07)
	a_idle.track_insert_key(th, 2.2, 0.09)
	lib.add_animation(&"idle", a_idle)

	var a_walk := Animation.new()
	a_walk.length = 0.96
	a_walk.loop_mode = Animation.LOOP_LINEAR
	_add_zombie_gait(a_walk, 0.56, 0.25)
	lib.add_animation(&"walk", a_walk)

	var a_attack := Animation.new()
	a_attack.length = 0.5
	a_attack.loop_mode = Animation.LOOP_NONE
	var al := a_attack.add_track(Animation.TYPE_VALUE)
	a_attack.track_set_path(al, NodePath("Visual/LeftArm:rotation:x"))
	a_attack.track_insert_key(al, 0.0, -0.6)
	a_attack.track_insert_key(al, 0.2, -1.55)
	a_attack.track_insert_key(al, 0.5, -0.5)
	var ar := a_attack.add_track(Animation.TYPE_VALUE)
	a_attack.track_set_path(ar, NodePath("Visual/RightArm:rotation:x"))
	a_attack.track_insert_key(ar, 0.0, -0.6)
	a_attack.track_insert_key(ar, 0.2, -1.65)
	a_attack.track_insert_key(ar, 0.5, -0.5)
	lib.add_animation(&"attack", a_attack)

	var a_death := Animation.new()
	a_death.length = 0.75
	a_death.loop_mode = Animation.LOOP_NONE
	var dr := a_death.add_track(Animation.TYPE_VALUE)
	a_death.track_set_path(dr, NodePath("Visual:rotation:x"))
	a_death.track_insert_key(dr, 0.0, 0.0)
	a_death.track_insert_key(dr, 0.75, deg_to_rad(88.0))
	var dp := a_death.add_track(Animation.TYPE_VALUE)
	a_death.track_set_path(dp, NodePath("Visual:position:y"))
	a_death.track_insert_key(dp, 0.0, 0.0)
	a_death.track_insert_key(dp, 0.75, 0.16)
	lib.add_animation(&"death", a_death)

	var a_hit := Animation.new()
	a_hit.length = 0.34
	a_hit.loop_mode = Animation.LOOP_NONE
	var hr := a_hit.add_track(Animation.TYPE_VALUE)
	a_hit.track_set_path(hr, NodePath("Visual:rotation:x"))
	a_hit.track_insert_key(hr, 0.0, 0.0)
	a_hit.track_insert_key(hr, 0.1, -0.34)
	a_hit.track_insert_key(hr, 0.34, 0.0)
	var hh := a_hit.add_track(Animation.TYPE_VALUE)
	a_hit.track_set_path(hh, NodePath("Visual/Head:rotation:x"))
	a_hit.track_insert_key(hh, 0.0, 0.12)
	a_hit.track_insert_key(hh, 0.1, -0.35)
	a_hit.track_insert_key(hh, 0.34, 0.12)
	lib.add_animation(&"hit", a_hit)

	anim_player.add_animation_library(&"", lib)

func _add_zombie_gait(anim: Animation, leg_amp: float, arm_amp: float) -> void:
	var h: float = anim.length * 0.5
	var f: float = anim.length
	var ll := anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(ll, NodePath("Visual/LeftLeg:rotation:x"))
	anim.track_insert_key(ll, 0.0, leg_amp)
	anim.track_insert_key(ll, h, -leg_amp)
	anim.track_insert_key(ll, f, leg_amp)
	var rl := anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(rl, NodePath("Visual/RightLeg:rotation:x"))
	anim.track_insert_key(rl, 0.0, -leg_amp)
	anim.track_insert_key(rl, h, leg_amp)
	anim.track_insert_key(rl, f, -leg_amp)
	var la := anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(la, NodePath("Visual/LeftArm:rotation:x"))
	anim.track_insert_key(la, 0.0, -1.05 - arm_amp)
	anim.track_insert_key(la, h, -1.05 + arm_amp)
	anim.track_insert_key(la, f, -1.05 - arm_amp)
	var ra := anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(ra, NodePath("Visual/RightArm:rotation:x"))
	anim.track_insert_key(ra, 0.0, -1.05 + arm_amp)
	anim.track_insert_key(ra, h, -1.05 - arm_amp)
	anim.track_insert_key(ra, f, -1.05 + arm_amp)
	var py := anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(py, NodePath("Visual:position:y"))
	anim.track_insert_key(py, 0.0, 0.0)
	anim.track_insert_key(py, h * 0.5, 0.045)
	anim.track_insert_key(py, h, 0.0)
	anim.track_insert_key(py, h * 1.5, 0.045)
	anim.track_insert_key(py, f, 0.0)

func _play_anim(name: String) -> void:
	if anim_player != null and current_anim != name and anim_player.has_animation(name):
		current_anim = name
		anim_player.speed_scale = 1.0
		anim_player.play(name, 0.16)
		if human_anim:
			var clip := {"idle": "infected_idle", "walk": "infected_run" if _rush() else "infected_walk", "attack": "infected_attack", "hit": "infected_hit", "death": "death"}.get(name, "infected_idle") as String
			if human_anim.has_animation(clip):
				human_anim.speed_scale = _attack_rate() if name == "attack" else 1.0
				human_anim.play(clip, 0.16)

func _rush() -> bool:
	return variant == "stalker" and state == AIState.PURSUE

func _attack_rate() -> float:
	match variant:
		"brute": return 0.8
		"stalker": return 1.25
		_: return 1.0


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

	# A janela de contato segue o gesto. Perder alcance ou visão cancela o golpe.
	if contact_delay > 0.0:
		if stun_timer > 0.0 or not visible_to_player or distance > attack_distance:
			contact_delay = 0.0
		else:
			contact_delay = maxf(0.0, contact_delay - delta)
			if contact_delay == 0.0:
				player.call("take_damage", damage)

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
			attack_timer = attack_interval
			current_anim = ""
			_play_anim("attack")
			contact_delay = human_anim.get_animation("infected_attack").length * (12.0 / 21.0) / _attack_rate() if human_anim else 0.3
		elif current_anim == "attack" and contact_delay == 0.0 and human_anim and not human_anim.is_playing():
			_play_anim("idle")
	elif state == AIState.ATTACK or state == AIState.PURSUE or state == AIState.INVESTIGATE or state == AIState.SEARCH:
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
	var actual := get_real_velocity()
	var horiz_speed := Vector2(actual.x,actual.z).length()
	if state != AIState.ATTACK and state != AIState.STUNNED:
		if horiz_speed > 0.25:
			if current_anim == "walk" and human_anim and variant == "stalker":
				var desired := "infected_run" if _rush() else "infected_walk"
				if human_anim.current_animation != desired:
					human_anim.play(desired,.16)
			_play_anim("walk")
			anim_player.speed_scale = clampf(horiz_speed / (3.35 if _rush() else 1.8), 0.75, 1.85)
			if human_anim:
				human_anim.speed_scale = anim_player.speed_scale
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
		contact_delay = 0.0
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
		contact_delay = 0.0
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
