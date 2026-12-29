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

func photo(camera,point,offset,label):
	if DisplayServer.get_name()=="headless":
		return
	camera.global_position=point+offset
	camera.look_at(point)
	camera.current=true
	RenderingServer.render_loop_enabled=true
	await RenderingServer.frame_post_draw
	if root.get_texture().get_image().save_jpg(OS.get_cmdline_user_args()[0].path_join(label+".jpg"),.94)!=OK:
		quit(1)
	RenderingServer.render_loop_enabled=false

func run():
	RenderingServer.render_loop_enabled=false
	var main=load("res://scenes/Main.tscn").instantiate()
	root.add_child(main)
	current_scene=main
	var ui=main.get_node("GameUI")
	ui._begin_mission()
	ui.hide()
	var world=main.get_node("Cabana07")
	var player=main.get_node("Player")
	var camera=Camera3D.new()
	main.add_child(camera)
	for enemy in get_nodes_in_group("infected"):
		enemy.set_physics_process(false)
	var state=root.get_node("GameState")
	var point=world.get_node("NorthTrace").global_position
	player.position=point+Vector3(0,.05,1.3)
	player.camera_pivot.global_rotation=Vector3.ZERO
	await ticks(12)
	player.hide()
	await photo(camera,point,Vector3(.5,1,.56),"trilha")
	var map=ui.journal_map
	map._discover()
	if not map._field.is_empty():
		quit(1)
		return
	await press()
	map._discover()
	if map._field.size()!=1 or map._field.get("NorthTrace")!=map._world_to_map(point):
		quit(1)
		return
	print("P-03 ",state.trail_seen," modal ",state.modal_open," posição ",player.position)
	if not state.trail_seen or not state.modal_open or state.conclusions.has("F"):
		quit(1)
		return
	ui._close_modal()
	ui.show()
	ui._show_journal()
	await ticks(3)
	for button in ui.journal_list.get_children():
		if "P-03" in button.text:
			button.pressed.emit()
	if ui.selected_doc_id!="P-03" or ui.journal_preview_body.text!=state.TRACE_TEXT:
		quit(1)
		return
	print("P-03 no diário com ",state.documents.size()," documentos")
	await photo(camera,point,Vector3(.9,.72,2.05),"diario")
	quit()
