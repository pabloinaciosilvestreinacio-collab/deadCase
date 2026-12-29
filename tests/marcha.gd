extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var main = load("res://scenes/Main.tscn").instantiate()
	root.add_child(main)
	current_scene = main
	main.get_node("GameUI")._begin_mission()
	main.get_node("GameUI").hide()
	var stalker = main.get_node("Cabana07/Infected_Cabin_Second")
	var player = main.get_node("Player")
	player.set_physics_process(false)
	var cam := Camera3D.new()
	main.add_child(cam)
	cam.current = true
	RenderingServer.render_loop_enabled=false
	for i in 4:
		await physics_frame
	stalker.hear_noise(stalker.global_position+Vector3(2.6,0,1.2),6)
	for clip in ["infected_walk","infected_run"]:
		if clip=="infected_run":
			player.global_position = stalker.global_position + Vector3(2.9,0,1.4)
		for i in 10:
			await physics_frame
		print(stalker.state," ",stalker.human_anim.current_animation," ",stalker.human_anim.speed_scale)
		if stalker.human_anim.current_animation!=clip:
			quit(1)
			return
		if DisplayServer.get_name()!="headless":
			paused=true
			cam.global_position=stalker.global_position+Vector3(1.3,1.5,2.2)
			cam.look_at(stalker.global_position+Vector3.UP)
			RenderingServer.render_loop_enabled=true
			await RenderingServer.frame_post_draw
			root.get_texture().get_image().save_jpg(OS.get_cmdline_user_args()[0].path_join(clip+".jpg"))
			RenderingServer.render_loop_enabled=false
			paused=false
	quit()
