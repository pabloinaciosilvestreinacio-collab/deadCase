extends SceneTree

const FOLDER := "res://docs/evidencias/rocketbox/elenco/"
const ROLES := [
	["Business_Female_01","recepcao","idle","interact"],
	["Police_Male_01","parceiro","idle","walk"],
	["Male_Adult_03","ferido","seated","seated"],
	["Male_Adult_02","common","walk","jab"],
	["Medical_Male_01","stalker","run","jab"],
	["Police_Male_02","brute","walk","jab"]
]

func _initialize():
	call_deferred("run")

func run():
	RenderingServer.render_loop_enabled=false
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene=scene
	scene.get_node("GameUI")._begin_mission()
	scene.get_node("GameUI").hide()
	var player = scene.get_node("Player")
	scene.get_node("Parceiro").hide()
	paused=true
	var cam := Camera3D.new()
	scene.add_child(cam)
	cam.current=true
	var start: Vector3=player.global_position
	var ok := true
	for role in ROLES:
		player.global_position=start
		player.rotation.y=0
		var doc := GLTFDocument.new()
		var data := GLTFState.new()
		if doc.append_from_file(FOLDER+role[0]+".glb",data)!=OK:
			quit(1)
			return
		var model := doc.generate_scene(data)
		scene.add_child(model)
		model.global_position=player.global_position+Vector3(.7,0,-3.1)
		var rig := model.find_children("*","Skeleton3D")[0] as Skeleton3D
		var anim := model.find_children("*","AnimationPlayer")[0] as AnimationPlayer
		ok = ok and rig.get_bone_count()==80
		for i in 2:
			var clip: String=role[2+i]
			if not anim.has_animation(clip):
				quit(1)
				return
			anim.play(clip)
			var index := rig.find_bone("Bip01 R Hand")
			anim.seek(0,true)
			var initial := rig.to_global(rig.get_bone_global_pose(index).origin)
			anim.seek(anim.current_animation_length*(.58 if i else .24),true)
			var diff := initial.distance_to(rig.to_global(rig.get_bone_global_pose(index).origin))
			print(role[1]," ",clip," ossos ",rig.get_bone_count()," deslocamento da mão (m) ",diff)
			ok = ok and diff>.00001
			player.visible=i==1
			if i:
				model.rotation.y=-.22
				cam.global_position=player.global_position+Vector3(.6,1.54,1.21)
				cam.look_at(model.global_position+Vector3(0,1.15,0))
			else:
				cam.global_position=model.global_position+Vector3(.52,1.29,1.55)
				cam.look_at(model.global_position+Vector3(0,.86,0))
			if role[1]=="ferido":
				var original = scene.get_node("Cabana07/InjuredSurvivor")
				original.hide()
				model.rotation.y=PI
				var hip := rig.find_bone("Bip01 L Thigh")
				print("Coxa ",hip)
				if hip<0:
					quit(1)
					return
				var seat: Vector3=original.global_position
				model.global_position=seat
				model.position.y+=.845-rig.to_global(rig.get_bone_global_pose(hip).origin).y
				model.position.z+=seat.z-.43-rig.to_global(rig.get_bone_global_pose(hip).origin).z
				model.position.y+=.07
				player.global_position=seat+Vector3(.68,0,-1.55)
				player.rotation.y=PI
				cam.global_position=seat+ (Vector3(.12,1.5,-2.46) if i else Vector3(-.48,1.27,-2.01))
				cam.look_at(seat+Vector3(0,1,0))
			if DisplayServer.get_name()!="headless":
				RenderingServer.render_loop_enabled=true
				await RenderingServer.frame_post_draw
				var file := OS.get_cmdline_user_args()[0].path_join(role[1]+str(i)+".jpg")
				ok = root.get_texture().get_image().save_jpg(file,.95)==OK and ok
				RenderingServer.render_loop_enabled=false
		model.queue_free()
		await process_frame
	quit(0 if ok else 1)
