extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene: Node = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI")._begin_mission()
	await physics_frame
	var world: Node = scene.get_node("Cabana07")
	var enemy: Node = world.get_node("Infected_Cabin")
	var radio: Node = world.get_node("ReceptionRadioDistraction")
	var player: Node = scene.get_node("Player")
	for other in get_nodes_in_group("infected"):
		if other != enemy:
			other.set_physics_process(false)
	player.position = Vector3(1.65, .03, 17.75)
	enemy.position = Vector3(0, .05, 27.45)
	radio.call("interact", player)
	var start: Vector3 = enemy.global_position
	for i in 120:
		await physics_frame
	var moved: bool = enemy.global_position.distance_to(start) > 0.75
	var still_searching: bool = enemy.state in [enemy.AIState.INVESTIGATE, enemy.AIState.SEARCH]
	# Discriminant for C06: an attack loses line of sight after the player moves
	# away; contact must cancel and the existing search window must remain active.
	enemy.position = Vector3(0,.05,28.3)
	enemy.velocity = Vector3.ZERO
	player.position = Vector3(0,.05,29.47)
	player.velocity = Vector3.ZERO
	for i in 18:
		await physics_frame
		if enemy.contact_delay>0:
			break
	var attacking: bool = enemy.state==enemy.AIState.ATTACK and enemy.contact_delay>0
	var health: int = player.health
	player.position = Vector3(0,.05,16.5)
	for i in 12:
		await physics_frame
	var recovered: bool = enemy.state in [enemy.AIState.INVESTIGATE, enemy.AIState.SEARCH]
	var safe: bool = int(player.get("health")) == health and enemy.contact_delay == 0.0
	print("P0-IA ", "PASS" if moved and still_searching and attacking and recovered and safe else "FAIL", " moved=", moved, " state=", enemy.state, " attacking=",attacking," recovered=", recovered, " safe=", safe)
	var deadline: int = Time.get_ticks_msec() + 1500
	while radio.get("_radio_audio").playing and Time.get_ticks_msec() < deadline:
		OS.delay_msec(10)
		await process_frame
	radio.get("_radio_audio").stop()
	scene.queue_free()
	await process_frame
	await create_timer(.25, true, false, true).timeout
	quit(0 if moved and still_searching and attacking and recovered and safe else 1)
