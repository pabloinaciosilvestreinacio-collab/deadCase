extends SceneTree

func _initialize():
	call_deferred("run")

func ticks(n):
	for i in n:
		await physics_frame

func use():
	Input.action_press("interact")
	await ticks(2)
	Input.action_release("interact")
	await ticks(2)

func photo(label):
	if DisplayServer.get_name() != "headless":
		RenderingServer.render_loop_enabled = true
		await RenderingServer.frame_post_draw
		if root.get_texture().get_image().save_png("res://docs/evidencias/percurso/"+label+".png") != OK:
			quit(1)
		RenderingServer.render_loop_enabled = false

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	var player = scene.get_node("Player")
	var state = root.get_node("GameState")
	var world = scene.get_node("Cabana07")
	RenderingServer.render_loop_enabled = false
	await photo("abertura")
	ui._begin_mission()
	player.position = Vector3(4.2,.05,-28.2)
	await ticks(8)
	var ok = player.current_interactable == world.get_node("EmergencyRadioInteractable")
	await use()
	ok = ok and not state.rescue_called
	state.add_item("fuse","Fusível","key")
	state.activate_generator()
	state.choose_dialogue("aux_main")
	for id in ["06","04"]:
		var item = world.get_node("Document_D"+id)
		state.add_document(item.document_id,item.document_title,item.document_content)
		await use()
		ok = ok and state.rescue_called and state.modal_open == (id == "04")
	if not ok:
		print("Falha no rádio ",player.current_interactable)
		quit(1)
		return
	ui.dialogue_buttons.get_child(0).pressed.emit()
	ok = ok and state.radio_step == 0 and not state.modal_open
	await use()
	ui.dialogue_buttons.get_child(1).pressed.emit()
	await process_frame
	var key = InputEventKey.new()
	key.keycode = KEY_ESCAPE
	key.pressed = true
	Input.parse_input_event(key)
	await process_frame
	await process_frame
	ok = ok and state.current_dialogue_actor == "" and state.radio_step == 1
	await use()
	for index in [2,0,1]:
		await process_frame
		if state.radio_step == 2:
			await photo("radio-painel")
		ui.dialogue_buttons.get_child(index).pressed.emit()
	await process_frame
	await photo("radio-sequencia")
	ok = ok and state.conclusions.has("E") and state.radio_step == 4
	ui._close_modal()
	state.reset_for_new_run()
	ok = ok and state.radio_step == 0 and not state.rescue_called
	print("Rádio, erro, Esc, retorno e conclusão ",ok)
	quit(0 if ok else 1)
