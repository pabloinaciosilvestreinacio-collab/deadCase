extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var ui := scene.get_node("GameUI") as CanvasLayer
	ui.call("_begin_mission")
	ui.visible = false
	var state := root.get_node("GameState")
	var lamp := scene.get_node("Cabana07/Fachadas/LuzPainel") as OmniLight3D
	var camera := Camera3D.new()
	scene.add_child(camera)
	camera.position = Vector3(-.72,1.64,-24.75)
	camera.look_at(Vector3(1.35,1.3,-30))
	camera.make_current()
	var graphical := DisplayServer.get_name() != "headless"
	var initial := lamp.light_energy
	var channel := scene.get_node("Cabana07/EmergencyRadioInteractable/Canal") as Label3D
	if OS.get_cmdline_user_args().has("posto"):
		camera.position = Vector3(4.63,1.78,-28.21)
		camera.look_at(Vector3(4.95,1.24,-30.25))
	for stage in ["reserva", "rede"]:
		if stage == "rede":
			state.call("add_item", "fuse", "Fusível", "quest")
			state.call("activate_generator")
			state.call("choose_dialogue", "main_aux")
			if state.get("generator_restored") or not is_equal_approx(initial,lamp.light_energy):
				quit(1)
				return
			state.call("activate_generator")
			state.call("choose_dialogue", "aux_main")
			RenderingServer.render_loop_enabled = false
			await create_timer(.6).timeout
			RenderingServer.render_loop_enabled = true
			if not state.get("generator_restored") or lamp.light_energy < initial*2:
				quit(1)
				return
		if channel.visible != (stage=="rede"):
			quit(1)
			return
		print(stage," energia ",lamp.light_energy)
		if graphical:
			for warmup in range(3):
				await RenderingServer.frame_post_draw
			var start := Time.get_ticks_msec()
			for sample in range(8):
				await RenderingServer.frame_post_draw
			print(stage," ms/quadro ",(Time.get_ticks_msec()-start)/8.0," chamadas ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
			var prefix := OS.get_cmdline_user_args()[0]
			if root.get_texture().get_image().save_png(prefix+stage+".png") != OK:
				quit(1)
				return
	state.call("reset_for_new_run")
	quit(0 if not channel.visible and is_equal_approx(initial,lamp.light_energy) else 1)
