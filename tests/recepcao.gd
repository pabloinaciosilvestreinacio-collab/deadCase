extends SceneTree
func _initialize():
	call_deferred("run")
func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene=scene
	scene.get_node("GameUI")._begin_mission()
	scene.get_node("GameUI").hide()
	var actor=scene.get_node("Cabana07/Employee")
	actor.get_node("Visual").hide()
	var mint=load("res://assets/characters/estudo_mint/recepcao.glb").instantiate()
	actor.add_child(mint)
	mint.position.y=.86
	mint.scale=Vector3.ONE*.9
	var anim = mint.find_child("AnimationPlayer", true, false)
	var skeleton = mint.find_child("Skeleton3D", true, false)
	if not anim.has_animation("vigilia") or not skeleton:
		quit(1)
		return
	var cam = Camera3D.new()
	scene.add_child(cam)
	cam.current = true
	cam.fov = 42
	var previous := Quaternion.IDENTITY
	for i in [0,1]:
		cam.global_position = actor.global_position + [Vector3(.3,1.53,1.8), Vector3(-1.7,1.45,.5)][i]
		cam.look_at(actor.global_position + Vector3(0,1.3,0))
		anim.play("vigilia")
		anim.seek([2.,6.][i], true)
		anim.pause()
		await process_frame
		var pose = skeleton.get_bone_pose_rotation(skeleton.find_bone("Cabeca"))
		if i and previous.angle_to(pose) < .2:
			quit(1)
			return
		previous = pose
		if DisplayServer.get_name() != "headless":
			await RenderingServer.frame_post_draw
			if root.get_texture().get_image().save_png("res://docs/evidencias/elenco/recepcao%d.png" % i) != OK:
				quit(1)
				return
	print("R04 cabeça em duas poses, ossos ", skeleton.get_bone_count())
	quit()
