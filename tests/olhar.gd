extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	RenderingServer.render_loop_enabled = false
	var main = load("res://scenes/Main.tscn").instantiate()
	root.add_child(main)
	current_scene = main
	main.get_node("GameUI")._begin_mission()
	main.get_node("GameUI").hide()
	var clerk = main.get_node("Cabana07/Employee")
	var player = main.get_node("Player")
	player.set_physics_process(false)
	player.hide()
	var camera := Camera3D.new()
	main.add_child(camera)
	camera.current = true
	camera.global_position = clerk.global_position + Vector3(0,1.5,1.45)
	camera.look_at(clerk.global_position+Vector3.UP*1.45)
	for x in [-1.3,1.3,5.0]:
		player.global_position = clerk.global_position + Vector3(x,0,1.45)
		for i in 32:
			await process_frame
		var expected = 0.0 if x>4 else signf(x)*.48
		print(x," yaw ",clerk.glance.yaw," head ",clerk.glance.head," altura ",clerk.visual.position.y)
		if abs(clerk.glance.yaw-expected)>.01 or clerk.glance.head<0 or abs(clerk.visual.position.y)>.001:
			quit(1)
			return
		if DisplayServer.get_name()!="headless":
			RenderingServer.render_loop_enabled = true
			await RenderingServer.frame_post_draw
			root.get_texture().get_image().save_jpg(OS.get_cmdline_user_args()[0].path_join("olhar"+str(x)+".jpg"))
			RenderingServer.render_loop_enabled = false
	quit()
