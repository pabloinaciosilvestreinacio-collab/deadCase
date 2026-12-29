extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var forest = scene.get_node("Cabana07/Bosque")
	var batches = forest.get_children().filter(func(child): return child is MultiMeshInstance3D and child.multimesh.instance_count == 15)
	if batches.size()!=2 or DisplayServer.get_name()=="headless":
		quit(1)
		return
	# Mesma câmera, mundo pausado e sem menu para isolar os dois lotes.
	scene.get_node("GameUI").hide()
	paused = true
	var shadows := OS.get_cmdline_user_args().has("sombras")
	scene.get_node("GameUI")._set_economical_shadows(false)
	for enabled in [true,false,false,true]:
		if shadows:
			scene.get_node("GameUI")._set_economical_shadows(not enabled)
		else:
			for batch in batches:
				batch.visible = enabled
		for i in 3:
			await RenderingServer.frame_post_draw
		var start = Time.get_ticks_usec()
		for i in 8:
			await RenderingServer.frame_post_draw
		print("SOMBRAS ECONÔMICAS " if shadows else "OUTONO ",not enabled if shadows else enabled," ms ",(Time.get_ticks_usec()-start)/8000.0,
			" chamadas ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME),
			" primitivas ",Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME),
			" pico estático MiB ",Performance.get_monitor(Performance.MEMORY_STATIC_MAX)/1048576.0)
	quit()
