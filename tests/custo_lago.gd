extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var main = load("res://scenes/Main.tscn").instantiate()
	root.add_child(main)
	current_scene=main
	paused=true
	main.get_node("GameUI").hide()
	var lake = main.get_node("Cabana07/Lago")
	var cam := Camera3D.new()
	main.add_child(cam)
	cam.global_position=Vector3(-28,1.54,17)
	cam.look_at(Vector3(-32,.15,13.6))
	cam.current=true
	var assets := ["rock_moss_set_01_1k","margem"]
	var groups := []
	for asset in assets:
		var group := Node3D.new()
		lake.add_child(group)
		var pack = load("res://assets/models/polyhaven/rock_moss_set_01/"+asset+".gltf")
		for rock in lake.get_children():
			if rock.name.begins_with("Rocha_"):
				rock.hide()
				var copy = pack.instantiate()
				group.add_child(copy)
				copy.transform=rock.transform
		if group.get_child_count()!=32:
			quit(1)
			return
		groups.append(group)
	for idx in [0,1,1,0]:
		groups[0].visible=idx==0
		groups[1].visible=idx==1
		for j in 4:
			await RenderingServer.frame_post_draw
		var start := Time.get_ticks_usec()
		for j in 12:
			await RenderingServer.frame_post_draw
		print(assets[idx]," ms ",(Time.get_ticks_usec()-start)/12000.0," chamadas ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)," primitivas ",Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))
		if root.get_texture().get_image().save_jpg(OS.get_cmdline_user_args()[0].path_join(assets[idx]+".jpg"),.96)!=OK:
			quit(1)
			return
	quit()
