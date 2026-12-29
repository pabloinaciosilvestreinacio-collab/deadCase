extends SceneTree

func _initialize():
	call_deferred("run")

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
	var board = scene.get_node("Cabana07/MapaVisitante")
	RenderingServer.render_loop_enabled = false
	player.camera_pivot.rotation.y = -1.13
	Input.action_press("move_forward")
	for i in 60:
		await physics_frame
	Input.action_release("move_forward")
	for i in 14:
		await physics_frame
	await photo("prancha")
	var ok = player.current_interactable == board
	Input.action_press("interact")
	await physics_frame
	await physics_frame
	Input.action_release("interact")
	await photo("mapas")
	ok = ok and ui.current_modal == ui.journal_panel and ui.journal_map.is_visible_in_tree()
	print("Mapa por E ",player.position, " ",ok)
	ui._close_modal()
	quit(0 if ok and not paused else 1)
