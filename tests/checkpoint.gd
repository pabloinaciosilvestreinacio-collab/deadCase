extends SceneTree


func _initialize():
	call_deferred("run")

func ticks(n):
	for i in n:
		await physics_frame

func run():
	if not OS.get_user_data_dir().begins_with("/tmp/deadcase-qa/"):
		push_error("Use XDG_DATA_HOME=/tmp/deadcase-qa")
		quit(1)
		return
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	var state = root.get_node("GameState")
	var world = scene.get_node("Cabana07")
	var player = scene.get_node("Player")
	var args = OS.get_cmdline_user_args()
	var bad := "user://truncado.test"
	var damaged = FileAccess.open(bad, FileAccess.WRITE)
	damaged.store_32(201)
	damaged.store_string("incompleto")
	damaged.close()
	if not ui.Checkpoint.read_slot(bad).is_empty():
		quit(1)
		return
	if args.has("gravar"):
		ui._begin_mission()
		await ticks(8)
		world.get_node("Door_Reception").interact(player)
		world.get_node("Notebook07").interact(player)
		world.get_node("FusePickup").interact(player)
		world.get_node("BandagePickup").interact(player)
		await ticks(40)
		world.get_node("Notebook07").interact(player)
		ui._close_modal()
		world.get_node("Cabin_Backpack/LuggageTag").interact(player)
		ui._close_modal()
		world.get_node("NorthTrace").interact(player)
		ui._close_modal()
		world.get_node("FusePickup").interact(player)
		state.activate_generator()
		state.choose_dialogue("aux_main")
		state.add_item("medkit","Kit","medical")
		for id in ["03","02","05","01","06","04"]:
			var item = world.get_node("Document_D"+id)
			state.add_document(item.document_id,item.document_title,item.document_content)
		state.inspect_reservation()
		state.choose_dialogue("tour")
		for key in ["F","G"]:
			state.review_case(key)
			state.choose_dialogue("visitor" if key == "F" else "identity")
			if state.conclusions.has(key):
				quit(1)
				return
			state.review_case(key)
			state.choose_dialogue("noise" if key == "F" else "unknown")
		ui._show_journal()
		ui._journal_page(0)
		for action in ui.case_list.find_children("*","Button",true,false):
			if action.text=="Traçar rota":
				action.pressed.emit()
				break
		if not ui.route_panel.is_visible_in_tree():
			quit(1)
			return
		for label in ["Cais","Placa de madeira","Pegadas na curva"]:
			for button in ui.route_panel.get_children():
				if button is Button and button.text==label:
					button.pressed.emit()
					break
			if label=="Cais" and state.route_step!=0:
				quit(1)
				return
		ui._close_modal()
		state.review_case("C")
		state.choose_dialogue("fever")
		world.get_node("Infected_Trail").take_damage(500)
		player.health = 62
		player.position.x = .75
		await ticks(3)
		ui._show_pause()
		ui.pause_panel.find_child("Salvar",true,false).pressed.emit()
		var slot = ui.Checkpoint.read_slot()
		var ok = not slot.is_empty() and state.conclusions.has_all(["A","C","F","G"])
		if ok:
			for wrong in [["D-02","D-03"],["D-04","D-04"],["D-04"]]:
				slot.state.conclusions.F = wrong
				damaged = FileAccess.open(bad, FileAccess.WRITE)
				damaged.store_var(slot)
				damaged.close()
				ok = ok and ui.Checkpoint.read_slot(bad).is_empty()
			slot.state.conclusions = {"C":["D-02","D-03"]}
			slot.state.erase("reservation_seen")
			slot.state.erase("notebook_seen")
			slot.state.erase("trail_seen")
			slot.state.erase("route_step")
			slot.state.erase("luggage_seen")
			damaged = FileAccess.open(bad, FileAccess.WRITE)
			damaged.store_var(slot)
			damaged.close()
			ok = ok and not ui.Checkpoint.read_slot(bad).is_empty()
		print("Gravação ",ok)
		quit(0 if ok else 1)
		return
	await process_frame
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://docs/evidencias/percurso/continuar.png")
	var button = ui.start_options.get_child(0)
	if not button.visible:
		quit(1)
		return
	button.pressed.emit()
	await ticks(12)
	ui = current_scene.get_node("GameUI")
	world = current_scene.get_node("Cabana07")
	player = current_scene.get_node("Player")
	var ok = ui.mission_started and not paused and state.generator_restored and state.conclusions.has("C")
	ok = ok and state.documents.size()==6 and state.reservation_seen and state.conclusions.has_all(["A","F","G"]) and state.has_item("medkit") and not state.has_item("fuse")
	ok = ok and world.get_node("EmergencyRadioInteractable/Canal").visible
	ok = ok and world.get_node("Door_Reception").is_open and not world.has_node("Infected_Trail")
	ui.journal_map._discover()
	ok = ok and ui.journal_map._field.has_all(["BookingDesk","Notebook07","NorthTrace","LuggageTag"])
	ok = ok and state.route_step==2 and not state.trace_route("dock") and state.trace_route("clearing") and state.route_step==3
	ok = ok and state.trail_seen and state.notebook_seen and world.get_node("Notebook07")._opened
	ok = ok and not world.has_node("FusePickup") and world.get_node("BandagePickup")._opened
	ok = ok and player.health == 62 and abs(player.position.x-.75)<.05
	print("Retomada ",ok," posição ",player.position," energia ",state.generator_restored," casos ",state.conclusions)
	world.get_node("BandagePickup").interact(player)
	await ticks(3)
	ok = ok and state.get_item_quantity("bandage")==1 and not world.has_node("BandagePickup")
	player.take_damage(200)
	await ticks(8)
	ui.death_panel.find_child("Retomar",true,false).pressed.emit()
	await ticks(12)
	ok = ok and current_scene.get_node("Player").health == 62 and not state.has_item("bandage") and state.conclusions.has_all(["A","F","G"])
	ok = ok and current_scene.get_node("Cabana07/EmergencyRadioInteractable/Canal").visible
	print("Retorno após morte ",ok)
	quit(0 if ok else 1)
