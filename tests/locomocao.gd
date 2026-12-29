extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var path = OS.get_cmdline_user_args()[0]
	RenderingServer.render_loop_enabled = false
	var doc := GLTFDocument.new()
	var data := GLTFState.new()
	if doc.append_from_file(path.path_join("patrulha.glb"),data) != OK:
		quit(1)
		return
	var main = load("res://scenes/Main.tscn").instantiate()
	root.add_child(main)
	current_scene = main
	var ui = main.get_node("GameUI")
	ui._begin_mission()
	for i in 8:
		await physics_frame
	paused = true
	ui.hide()
	var player = main.get_node("Player")
	var camera := Camera3D.new()
	main.add_child(camera)
	var tps := root.get_camera_3d()
	var model = doc.generate_scene(data)
	main.add_child(model)
	model.global_position = player.global_position
	model.rotation.y = PI
	var anim = model.find_children("*","AnimationPlayer")[0]
	var bones = model.find_children("*","Skeleton3D")[0]
	print(anim.get_animation_list())
	var graph := DisplayServer.get_name() != "headless"
	model.global_position = player.global_position+Vector3(0,0,-.92)
	for label in ["idle","walk","run","crouch"]:
		if not anim.has_animation(label):
			quit(1)
			return
		var active = player.human_anim
		anim.get_animation(label).loop_mode = Animation.LOOP_LINEAR
		active.play("ual_"+label+("_walk" if label=="crouch" else ""),.14)
		anim.play(label,.14)
		var length = anim.get_animation(label).length
		var low := INF
		var high := -INF
		for i in range(24):
			anim.advance(length/24)
			active.advance(active.current_animation_length/24)
			var sole := INF
			for side in ["L","R"]:
				for part in ["Foot","Toe0"]:
					var idx = bones.find_bone("Bip01 "+side+" "+part)
					if idx<0:
						print(bones.get_bone_name(0))
						quit(1)
						return
					var point = bones.to_global(bones.get_bone_global_pose(idx).origin)
					sole = minf(sole,point.y-player.global_position.y)
			low = minf(low,sole)
			high = maxf(high,sole)
			if graph and i in [0,6,12,18]:
				camera.current = true
				camera.global_position = player.global_position+Vector3(2.6,1.1,-.8)
				camera.look_at(player.global_position+Vector3(0,.92,-.46))
				await draw_frame()
				root.get_texture().get_image().save_jpg(path.path_join(label+str(i)+".jpg"),.94)
		if graph:
			player.hide()
			model.global_position = player.global_position
			tps.current = true
			await draw_frame()
			root.get_texture().get_image().save_jpg(path.path_join(label+"-tps.jpg"),.94)
			model.global_position = player.global_position+Vector3(0,0,-.92)
			player.show()
		print(label," duração ",length," marcadores inferiores ",low," a ",high)
	# Trajeto real curto da entrada até a varanda, sem alterar o controlador.
	player.hide()
	tps.current = true
	var start = player.global_position
	anim.play("idle",.14)
	paused = false
	Input.action_press("move_forward")
	for tick in 96:
		if tick==30:
			Input.action_press("run")
		if tick==48:
			Input.action_release("run")
			Input.action_press("crouch")
		if tick==76:
			Input.action_release("move_forward")
			Input.action_release("crouch")
		await physics_frame
		model.global_position = player.global_position
		var clip = player.human_anim.current_animation
		var name_map := {"ual_idle":"idle","ual_walk":"walk","ual_run":"run","ual_crouch_walk":"crouch"}
		if clip in name_map and anim.current_animation!=name_map[clip]:
			print("tick ",tick," ",clip," ",player.global_position)
			anim.play(name_map[clip],.14)
		if graph and tick%8==0:
			paused=true
			await draw_frame()
			root.get_texture().get_image().save_jpg(path.path_join("trajeto%02d.jpg"%tick),.94)
			paused=false
	print("Distância ",player.global_position.distance_to(start))
	quit(0 if player.global_position.distance_to(start)>3.0 else 1)

func draw_frame():
	RenderingServer.render_loop_enabled=true
	await RenderingServer.frame_post_draw
	RenderingServer.render_loop_enabled=false
