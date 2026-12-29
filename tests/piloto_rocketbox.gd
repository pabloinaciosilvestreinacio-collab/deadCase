extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var path = OS.get_cmdline_user_args()[0]
	var doc := GLTFDocument.new()
	var data := GLTFState.new()
	if doc.append_from_file(path.path_join("piloto.glb"),data) != OK:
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
	anim.play(anim.get_animation_list()[0])
	print("Ossos ",bones.get_bone_count()," duração ",anim.current_animation_length)
	for step in ["base","repouso","flexao"]:
		player.visible = step=="base"
		model.visible = not player.visible
		anim.seek(anim.current_animation_length*.5 if step=="flexao" else 0.0,true)
		for shot in [["frente",Vector3(0,1.25,-1.64),1.0],["perfil",Vector3(1.68,1.24,-.2),1.0],["rosto",Vector3(.15,1.59,-.62),1.53],["tps",Vector3.ZERO,0]]:
			if shot[0]=="tps":
				tps.current = true
			else:
				camera.current = true
				camera.global_position = player.global_position+shot[1]
				camera.look_at(player.global_position+Vector3.UP*shot[2])
			await RenderingServer.frame_post_draw
			if root.get_texture().get_image().save_jpg(path.path_join(step+"-"+shot[0]+".jpg"),.94)!=OK:
				quit(1)
				return
	quit()
