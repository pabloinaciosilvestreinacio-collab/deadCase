extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI").call("_begin_mission")
	var player := scene.get_node("Player") as CharacterBody3D
	var anim := player.get_node("HumanVisual").find_child("AnimationPlayer", true, false) as AnimationPlayer
	var prefix := OS.get_cmdline_user_args()[0]
	var camera := Camera3D.new()
	scene.add_child(camera)
	var tps := root.get_camera_3d()
	var states := {"repouso":"ual_idle", "close":"ual_idle", "corrida":"ual_run", "agachada":"ual_crouch_idle", "mira":"aim"}
	for pose in states:
		for action in ["move_forward", "run", "aim", "crouch"]:
			Input.action_release(action)
		player.rotation.y = PI if pose in ["repouso", "close"] else 0.0
		match pose:
			"corrida":
				Input.action_press("move_forward")
				Input.action_press("run")
			"agachada":
				Input.action_press("crouch")
			"mira":
				root.get_node("GameState").call("add_item", "pistol", "Pistola", "weapon")
				Input.action_press("aim")
		RenderingServer.render_loop_enabled = false
		for tick in range(24):
			await physics_frame
		RenderingServer.render_loop_enabled = true
		if pose in ["repouso", "close"]:
			scene.get_node("GameUI").visible = false
			camera.global_position = player.global_position + (Vector3(.09,1.65,.73) if pose == "close" else Vector3(.45,1.3,2.86))
			camera.look_at(player.global_position + Vector3.UP * (1.61 if pose == "close" else .96))
			camera.fov = 40
			camera.make_current()
		else:
			scene.get_node("GameUI").visible = true
			tps.make_current()
		await RenderingServer.frame_post_draw
		print(pose, " ", anim.current_animation, " ", player.velocity)
		if anim.current_animation != states[pose] or root.get_texture().get_image().save_png(prefix + pose + ".png") != OK:
			quit(1)
			return
	var skeleton := player.get_node("HumanVisual").find_child("Skeleton3D", true, false) as Skeleton3D
	var wrist := skeleton.get_bone_global_pose(skeleton.find_bone("wrist.R"))
	var pistol := player.get_node("Visual/RightArm/Weapon") as Node3D
	var distance := skeleton.to_global(wrist.origin).distance_to(pistol.global_position)
	print("Mira, distância punho-arma ", distance, " alinhamento ", pistol.global_basis.z.dot(tps.global_basis.z))
	if not pistol.is_visible_in_tree() or distance > 0.11 or pistol.global_basis.z.dot(tps.global_basis.z) < 0.99:
		quit(1)
		return
	scene.get_node("GameUI").visible = false
	camera.global_position = player.global_position + Vector3(1.2, 1.58, -.52)
	camera.look_at(player.global_position + Vector3(0,1.5,-.28))
	camera.make_current()
	await RenderingServer.frame_post_draw
	quit(root.get_texture().get_image().save_png(prefix + "perfil.png"))
