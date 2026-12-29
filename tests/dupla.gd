extends SceneTree

func _initialize():
	call_deferred("run")

func capture(name):
	if DisplayServer.get_name() == "headless":
		return
	RenderingServer.render_loop_enabled = true
	await RenderingServer.frame_post_draw
	if root.get_texture().get_image().save_png("res://docs/evidencias/elenco/"+name+".png") != OK:
		quit(1)
	RenderingServer.render_loop_enabled = false

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI")._begin_mission()
	var partner = scene.get_node("Parceiro")
	var patient = scene.get_node("Cabana07/InjuredSurvivor")
	var skeleton = patient.human.find_child("Skeleton3D",true,false)
	var neck = skeleton.find_bone("head")
	var ok = partner.anim.current_animation == "walk"
	RenderingServer.render_loop_enabled = false
	for i in 20:
		await physics_frame
	await capture("dupla")
	var rot = skeleton.get_bone_pose_rotation(neck)
	for i in 155:
		await physics_frame
	ok = ok and partner.arrived and partner.anim.current_animation == "idle" and partner.position.z < 25.7
	ok = ok and rot.angle_to(skeleton.get_bone_pose_rotation(neck)) > .01
	print("Chegada ",partner.position," e paciente ",ok)
	scene.get_node("GameUI").hide()
	var cam = Camera3D.new()
	scene.add_child(cam)
	cam.current = true
	cam.fov = 45
	for label in ["parceiro","paciente","perfil"]:
		var p = partner.position if label == "parceiro" else patient.global_position
		cam.global_position = p + {"parceiro":Vector3(-.85,1.62,-2.3),"paciente":Vector3(.4,1.4,-2.93),"perfil":Vector3(2,1.35,-.24)}[label]
		cam.look_at(p + (Vector3.UP*1.22 if label == "parceiro" else Vector3(0,1,-.67)))
		await capture(label)
	quit(0 if ok else 1)
