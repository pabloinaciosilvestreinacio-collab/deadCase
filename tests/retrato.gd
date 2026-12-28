extends SceneTree

func _initialize() -> void:
	call_deferred("capture")

func capture() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI").call("_begin_mission")
	var player := scene.get_node("Player") as Node3D
	var prefix := OS.get_cmdline_user_args()[0]
	var camera := Camera3D.new()
	scene.add_child(camera)
	for view in ["tps", "frente", "costas"]:
		if view != "tps":
			scene.get_node("GameUI").visible = false
			player.rotation.y = PI if view == "frente" else 0.0
			camera.global_position = player.global_position + Vector3(.28, 1.53, 1.76)
			camera.look_at(player.global_position + Vector3.UP * 1.24)
			camera.fov = 44
			camera.current = true
		for frame in range(5):
			await RenderingServer.frame_post_draw
		if root.get_texture().get_image().save_png(prefix + view + ".png") != OK:
			quit(1)
			return
	quit()
