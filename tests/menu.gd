extends SceneTree

func _initialize():
	call_deferred("run")

func capture(label):
	await process_frame
	await process_frame
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		if root.get_texture().get_image().save_png("res://docs/evidencias/percurso/"+label+".png") != OK:
			quit(1)

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	await capture("abertura")
	var ok = paused and ui.start_view.visible
	ok = ok and root.get_visible_rect().encloses(ui.start_panel.get_global_rect())
	ui.start_options.get_child(2).pressed.emit()
	await capture("ajustes")
	ok = ok and ui.shared_settings.is_visible_in_tree()
	var key = InputEventKey.new()
	key.keycode = KEY_ESCAPE
	key.pressed = true
	Input.parse_input_event(key)
	await process_frame
	await process_frame
	ok = ok and ui.start_options.visible and paused
	ui.start_options.get_child(3).pressed.emit()
	await capture("creditos")
	ok = ok and "MakeHuman" in ui.start_body.text
	ui.menu_back.pressed.emit()
	await process_frame
	await process_frame
	ui.start_options.get_child(1).grab_focus()
	var confirm = InputEventKey.new()
	confirm.keycode = KEY_ENTER
	confirm.pressed = true
	Input.parse_input_event(confirm)
	await process_frame
	confirm = confirm.duplicate()
	confirm.pressed = false
	Input.parse_input_event(confirm)
	await process_frame
	await process_frame
	ok = ok and ui.mission_started and not paused and not ui.start_view.visible
	ui._show_pause()
	ok = ok and ui.shared_settings.is_visible_in_tree()
	ui.pause_panel.find_child("VoltarMenu",true,false).pressed.emit()
	ok = ok and ui.current_modal == ui.confirm_panel and paused
	ui.confirm_panel.find_child("Cancelar",true,false).pressed.emit()
	ok = ok and ui.current_modal == ui.pause_panel
	ui.pause_panel.find_child("VoltarMenu",true,false).pressed.emit()
	ui.confirm_panel.find_child("Confirmar",true,false).pressed.emit()
	for i in 5:
		await process_frame
	var next = current_scene.get_node("GameUI")
	ok = ok and next.current_modal == next.start_panel and not next.mission_started
	print("Menu, Esc, créditos, Enter, pausa, cancelamento e retorno ",ok)
	quit(0 if ok else 1)
