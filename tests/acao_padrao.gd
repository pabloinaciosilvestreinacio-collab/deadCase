extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := (load("res://scenes/Main.tscn") as PackedScene).instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var player := scene.get_node_or_null("Player")
	var ui := scene.get_node_or_null("GameUI")
	if player == null or ui == null:
		print("ACAO PADRAO HOLD: Main não instanciou Player/GameUI")
		quit(1)
		return
	ui.call("_begin_mission")
	player.global_position = Vector3(0, 0.1, 14)
	for i in range(12): await physics_frame
	var human := player.get("human_anim") as AnimationPlayer
	assert(human != null, "AnimationPlayer humano deve existir")
	Input.action_press("move_forward")
	for i in range(20): await physics_frame
	var walk_clip := human.current_animation
	assert(walk_clip in ["ual_walk", "ual_run"], "locomoção deve selecionar clipe UAL")
	var walk_phase: float = fmod(human.current_animation_position, human.get_animation(walk_clip).length)
	Input.action_press("run")
	await physics_frame
	Input.action_release("run")
	var run_clip := human.current_animation
	assert(run_clip == "ual_run", "corrida deve selecionar ual_run")
	var run_phase: float = fmod(human.current_animation_position, human.get_animation(run_clip).length)
	var normalized_walk := walk_phase / human.get_animation(walk_clip).length
	var normalized_run := run_phase / human.get_animation(run_clip).length
	var circular_error := absf(normalized_run - normalized_walk)
	if circular_error > 0.5:
		circular_error = 1.0 - circular_error
	print("Fase caminhada ",normalized_walk," corrida ",normalized_run," erro ",circular_error)
	var ok := circular_error < .18
	Input.action_release("move_forward")
	for i in range(40): await physics_frame
	ok = ok and human.current_animation == "ual_idle"
	print("ACAO PADRAO: %s→%s fase inicial %.3f, retorno=%s" % [walk_clip, run_clip, walk_phase, human.current_animation])
	quit(0 if ok else 1)
