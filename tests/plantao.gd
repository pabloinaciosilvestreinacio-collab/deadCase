extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var scene=load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene=scene
	var ui=scene.get_node("GameUI")
	ui._begin_mission()
	ui.hide()
	var player=scene.get_node("Player")
	player.hide()
	paused=true
	var world=scene.get_node("Cabana07")
	var site=world.get_node("ExtractionPoint")
	var camera:=Camera3D.new()
	scene.add_child(camera)
	camera.make_current()
	var views:={
		"plantao":[Vector3(5.66,1.71,-28.86),Vector3(5.68,1.19,-30.36)],
		"chegada":[Vector3(-20,1.65,-24.6),site.position],
		"clareira":[Vector3(-23,1.54,-24.95),Vector3(-23.3,1,-30.9)],
		"maca":[Vector3(-26.34,1.58,-28.73),Vector3(-25,.76,-30.45)],
		"resgate":[Vector3(-26.35,1.5,-25.51),Vector3(-22.25,.93,-28.1)]
	}
	var ok: bool=world.has_node("MacaResgate/Corpo") and world.has_node("Generator_LogTable/Plantao")
	for key in views:
		camera.position=views[key][0]
		camera.look_at(views[key][1])
		if DisplayServer.get_name()!="headless":
			await RenderingServer.frame_post_draw
			var file:=OS.get_cmdline_user_args()[0].path_join(key+".jpg")
			ok = root.get_texture().get_image().save_jpg(file,.95)==OK and ok
	print("Plantão e resgate ",ok)
	quit(0 if ok else 1)
