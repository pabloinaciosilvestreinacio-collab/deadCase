extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	# Evitar gravar preferências reais em uma execução local inadvertida.
	if not OS.get_user_data_dir().begins_with("/tmp/deadcase-qa/"):
		push_error("Defina XDG_DATA_HOME=/tmp/deadcase-qa para isolar a configuração.")
		quit(1)
		return
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	ui._begin_mission()
	ui._show_pause()
	var shadow = ui.pause_panel.find_child("SombrasEconomicas", true, false)
	var hud = ui.pause_panel.find_child("HudPermanente", true, false)
	var sun = scene.get_node("DirectionalLight3D")
	if OS.get_cmdline_user_args().has("gravar"):
		shadow.button_pressed = false
		hud.button_pressed = false
		shadow.button_pressed = true
		hud.button_pressed = true
	var ok = shadow.button_pressed and hud.button_pressed and ui.full_hud and sun.directional_shadow_max_distance == 23.0 and sun.directional_shadow_mode == 0
	if DisplayServer.get_name() != "headless":
		for i in 3:
			await RenderingServer.frame_post_draw
		ok = ok and root.get_texture().get_image().save_png("res://docs/evidencias/percurso/pausa.png")==OK
	print("Preferências ",ok)
	quit(0 if ok else 1)
