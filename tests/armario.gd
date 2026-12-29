extends SceneTree

func _initialize():
	call_deferred("run")

func ticks(n):
	for i in n:
		await physics_frame

func press():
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
	ui._begin_mission()
	var player = scene.get_node("Player")
	var world = scene.get_node("Cabana07")
	var drawer = world.get_node("ClinicalDrawer")
	var state = root.get_node("GameState")
	RenderingServer.render_loop_enabled = false
	for enemy in get_nodes_in_group("infected"):
		enemy.set_physics_process(false)
	player.position = Vector3(26.3,.05,-20.2)
	player.camera_pivot.rotation.y = PI
	await ticks(14)
	var ok = player.current_interactable == drawer
	await press()
	ok = ok and not drawer._opened and not state.modal_open
	for id in ["03","02"]:
		var item = world.get_node("Document_D"+id)
		state.add_document(item.document_id,item.document_title,item.document_content)
	for choice in ["motor","fever"]:
		await press()
		ok = ok and state.current_dialogue_actor == "case_C" and not drawer._opened
		state.choose_dialogue(choice)
		ok = ok and state.conclusions.has("C") == (choice == "fever")
	var camera = Camera3D.new()
	scene.add_child(camera)
	camera.current = true
	camera.position = Vector3(25.76,2.37,-19.54)
	camera.look_at(drawer.global_position)
	await photo("armario")
	await press()
	await ticks(34)
	ok = ok and drawer._opened and drawer.visual.visible
	await photo("armario-aberto")
	await press()
	await ticks(5)
	ok = ok and not ui.prompt_panel.visible and not is_instance_valid(drawer) and state.get_item_quantity("bandage") == 1 and world.has_node("ArmarioClinico")
	await photo("armario-vazio")
	print("Armário clínico ",ok)
	quit(0 if ok else 1)
