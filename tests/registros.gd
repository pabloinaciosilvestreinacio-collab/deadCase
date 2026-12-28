extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var ui := scene.get_node("GameUI")
	ui.call("_begin_mission")
	var state := root.get_node("GameState")
	var objective = state.objective_text
	for id in ["D-06", "D-04", "D-01"]:
		state.add_document(id,id,"")
		if id != "D-01":
			state.review_records()
			if state.modal_open:
				quit(1)
				return
	for choice in [2,0,1,0,1]:
		ui._show_journal()
		await process_frame
		ui.journal_list.get_child(-1).pressed.emit()
		await process_frame
		var first: bool = not state.access_verified
		if state.current_dialogue_actor != ("review_access" if first else "review_radio"):
			quit(1)
			return
		if not first and choice == 0 and DisplayServer.get_name() != "headless":
			await RenderingServer.frame_post_draw
			if root.get_texture().get_image().save_png("res://docs/evidencias/percurso/radio.png") != OK:
				quit(1)
				return
		ui.dialogue_buttons.get_child(choice).pressed.emit()
		if state.modal_open or (state.access_verified if first else state.radio_verified) != (choice == 1):
			quit(1)
			return
	state.review_records()
	var ok: bool = state.radio_verified and not state.modal_open and objective == state.objective_text
	state.reset_for_new_run()
	ok = ok and not state.radio_verified and not state.access_verified
	print("Registros, tentativas, cancelamento e reinício ",ok)
	quit(0 if ok else 1)
