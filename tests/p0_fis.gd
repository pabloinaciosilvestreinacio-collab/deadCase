extends SceneTree

func _initialize():
	call_deferred("run")

func ticks(count: int) -> void:
	for i in count:
		await physics_frame

func run() -> void:
	RenderingServer.render_loop_enabled = false
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI")._begin_mission()
	var player = scene.get_node("Player")
	for actor in get_nodes_in_group("infected"):
		actor.set_physics_process(false)
	player.global_position = Vector3(-27.2, 0.1, 14)
	player.camera_pivot.global_rotation = Vector3(0, PI / 2.0, 0)
	await ticks(8)
	Input.action_press("move_forward")
	await ticks(115)
	var first_x: float = player.position.x
	Input.action_press("jump")
	await ticks(2)
	Input.action_release("jump")
	await ticks(120)
	Input.action_release("move_forward")
	var final_x: float = player.position.x
	print("Cais após andar: ", first_x, "; após salto: ", final_x)
	var ok := first_x < -34.0 and first_x > -38.2 and final_x > -38.2
	if DisplayServer.get_name() != "headless" and OS.get_cmdline_user_args().size() > 0:
		RenderingServer.render_loop_enabled = true
		await RenderingServer.frame_post_draw
		ok = root.get_texture().get_image().save_jpg(OS.get_cmdline_user_args()[0], .92) == OK and ok
		RenderingServer.render_loop_enabled = false
	player.global_position = Vector3(-28.0, 0.1, 20.0)
	player.velocity = Vector3.ZERO
	player.camera_pivot.global_rotation = Vector3(0, PI / 2.0, 0)
	await ticks(8)
	Input.action_press("move_forward")
	await ticks(110)
	Input.action_release("move_forward")
	print("Margem lateral após andar: ", player.position)
	ok = ok and player.position.x < -30.0 and player.position.x > -32.0
	quit(0 if ok else 1)
