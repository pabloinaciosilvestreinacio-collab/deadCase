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
	var drawer=world.get_node("Notebook07")
	var camera=Camera3D.new()
	main.add_child(camera)
	for enemy in get_nodes_in_group("infected"):
		enemy.set_physics_process(false)
	player.position=Vector3(-18.4,.05,3.72)
	player.camera_pivot.global_rotation=Vector3.ZERO
	await ticks(12)
	await press()
	var data=root.get_node("GameState")
	print("P-04 ",data.luggage_seen," alvo ",player.current_interactable)
	if not data.luggage_seen or not data.modal_open or data.notebook_seen or data.conclusions.has("G"):
		quit(1)
		return
	ui._close_modal()
	ui.hide()
	player.position=Vector3(-24.6,.05,.22)
	player.camera_pivot.global_rotation=Vector3.ZERO
	await ticks(12)
	print("Foco ",player.current_interactable," posição ",player.position)
	if player.current_interactable!=drawer or drawer.visual.visible:
		quit(1)
		return
	var center=drawer.global_position+Vector3(0,0,.26)
	await photo(camera,center,Vector3(.38,1.24,.69),"fechada")
	player.camera.current=true
	await press()
	await ticks(30)
	if not drawer._opened or not drawer.visual.visible:
		quit(1)
		return
	await photo(camera,center,Vector3(.38,1.24,.69),"aberta")
	player.camera.current=true
	await ticks(3)
	await press()
	var state=root.get_node("GameState")
	print("Caderno ",state.notebook_seen," modal ",state.modal_open)
	if not state.notebook_seen or not state.modal_open or state.conclusions.has("G"):
		quit(1)
		return
	ui._close_modal()
	ui.hide()
	await photo(camera,Vector3(-22.8,1.1,1.6),Vector3(.9,.72,2.05),"cabana")
	await photo(camera,Vector3(-18.4,.39,2.5),Vector3(.6,.6,1.12),"bagagem")
	await photo(camera,Vector3(24.8,1,-16.5),Vector3(-1.24,.78,1.56),"enfermaria")
	await photo(camera,Vector3(-4.8,.92,13.9),Vector3(.85,.75,1.43),"reservas")
	ui.show()
	ui._show_journal()
	await ticks(3)
	for button in ui.journal_list.get_children():
		if "P-02" in button.text:
			button.pressed.emit()
	if ui.selected_doc_id!="P-02" or ui.journal_preview_body.text!=state.NOTEBOOK_TEXT:
		quit(1)
		return
	print("P-02 no diário com ",state.documents.size()," documentos")
	await photo(camera,Vector3(-22.8,1.1,1.6),Vector3(.9,.72,2.05),"diario")
	quit()
