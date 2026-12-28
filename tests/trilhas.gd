extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var ui := scene.get_node("GameUI") as CanvasLayer
	ui.call("_begin_mission")
	var player := scene.get_node("Player") as CharacterBody3D
	var state := root.get_node("GameState")
	var map := ui.get("minimap_control") as Control
	var camera := Camera3D.new()
	scene.add_child(camera)
	var graphical := DisplayServer.get_name() != "headless"
	if graphical:
		var prefix := OS.get_cmdline_user_args()[0]
		for name in ["chegada","placas","cais"]:
			if name != "chegada":
				ui.visible = false
				camera.make_current()
				camera.position = Vector3(-3.6,1.64,27.65) if name == "placas" else Vector3(-27,3.1,17.3)
				camera.look_at(Vector3(-3.8,1.61,24.4) if name == "placas" else Vector3(-35,0,14))
			for frame in range(3):
				await RenderingServer.frame_post_draw
			if root.get_texture().get_image().save_png(prefix+name+".png") != OK:
				quit(1)
				return
	RenderingServer.render_loop_enabled = false
	player.position = Vector3(-27.2,.1,14)
	player.velocity = Vector3.ZERO
	Input.action_press("move_left")
	for i in range(150):
		await physics_frame
		if player.position.x < -34:
			break
	Input.action_release("move_left")
	map.call("_discover")
	print("Cais ",player.position," visitas ",state.get("visited_sectors"))
	var crossed := player.position.x < -34 and player.position.y > .17 and bool(state.get("visited_sectors").has("CAIS"))
	state.call("reset_for_new_run")
	quit(0 if crossed and state.get("visited_sectors").is_empty() else 1)
