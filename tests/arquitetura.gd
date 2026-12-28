extends SceneTree

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var ui := scene.get_node("GameUI") as CanvasLayer
	ui.call("_begin_mission")
	ui.visible = false
	var camera := Camera3D.new()
	scene.add_child(camera)
	camera.make_current()
	var prefix := OS.get_cmdline_user_args()[0]
	for site in [["recepcao",0,20], ["cabana",-20,5], ["enfermaria",20,-14], ["gerador",0,-24]]:
		var door := Vector3(site[1], 0, site[2])
		for inside in [false,true]:
			var lodge: bool = site[0] == "recepcao"
			if inside:
				camera.position = door + Vector3(-.72,1.64,-.75)
				camera.look_at(door + Vector3(1.35,1.3,-6))
				camera.fov = 75
			else:
				camera.position = door + (Vector3(5,4,17) if lodge else Vector3(2,2.55,7.3) if site[0] == "enfermaria" else Vector3(4,2.55,12))
				camera.look_at(door + Vector3(0,6 if lodge else 2.75,0))
				camera.fov = 76 if site[0] == "enfermaria" else 54
			for tick in range(2):
				await RenderingServer.frame_post_draw
			var path := prefix + str(site[0]) + ("-interior" if inside else "-exterior") + ".png"
			if root.get_texture().get_image().save_png(path) != OK:
				quit(1)
				return
	quit()
