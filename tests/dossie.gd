extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	var state = root.get_node("GameState")
	ui._begin_mission()
	state.review_case("C")
	if state.modal_open:
		quit(1)
		return
	for id in ["06","05","03","02","04","01"]:
		var item = scene.get_node("Cabana07/Document_D"+id)
		state.add_document(item.document_id,item.document_title,item.document_content)
		if id == "06" and "00h32" in state.Dossier.timeline(state.documents):
			quit(1)
			return
	for row in [2,3]:
		for valid in [false,true]:
			ui._show_journal()
			ui.journal_tabs[0].pressed.emit()
			await process_frame
			ui.case_list.get_child(row).get_child(0).pressed.emit()
			await process_frame
			ui.dialogue_buttons.get_child(int(valid == (row == 3))).pressed.emit()
			if state.conclusions.has("C" if row == 2 else "D") != valid or state.documents.size()!=6:
				quit(1)
				return
	ui._show_journal()
	for page in [0,2,3,1]:
		ui.journal_tabs[page].pressed.emit()
		await process_frame
		await process_frame
		if DisplayServer.get_name() != "headless":
			await RenderingServer.frame_post_draw
			if root.get_texture().get_image().save_png("res://docs/evidencias/percurso/aba%d.png"%page)!=OK:
				quit(1)
				return
	var line = ui.timeline_label.text
	var ok = line.find("00h28") < line.find("00h32") and line.find("00h32") < line.find("01h06")
	print("C e D ",state.conclusions," ordem ",ok)
	state.reset_for_new_run()
	quit(0 if ok and state.conclusions.is_empty() else 1)
