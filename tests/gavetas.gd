extends SceneTree

var failures := 0
var graphical := false
var camera: Camera3D
var player: CharacterBody3D

func _initialize() -> void:
	call_deferred("_run")

func check(ok: bool, what: String) -> void:
	print(what, " ", ok)
	if not ok:
		failures += 1

func tick(frames: int) -> void:
	for i in range(frames):
		await physics_frame

func press() -> void:
	Input.action_press("interact")
	await tick(2)
	Input.action_release("interact")
	await tick(2)

func capture(label: String) -> void:
	if not graphical:
		return
	RenderingServer.render_loop_enabled = true
	await RenderingServer.frame_post_draw
	check(root.get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]+label+".png") == OK,label)
	RenderingServer.render_loop_enabled = false

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var ui := scene.get_node("GameUI") as CanvasLayer
	ui.call("_begin_mission")
	ui.visible = false
	var state := root.get_node("GameState")
	var world := scene.get_node("Cabana07")
	player = scene.get_node("Player")
	camera = Camera3D.new()
	scene.add_child(camera)
	camera.make_current()
	graphical = DisplayServer.get_name() != "headless"
	RenderingServer.render_loop_enabled = false
	for name in ["Pistol","Medkit","Bandage","Ammo","Fuse"]:
		var target := world.get_node(name+"Pickup") as Area3D
		var item: String = target.get("item_id")
		var drawer := target.get_node("Gaveta") as AnimatableBody3D
		var closed := drawer.global_position
		var model := drawer.get_node("Visual") as MeshInstance3D
		player.position = Vector3(target.position.x,.02,.99)
		player.velocity = Vector3.ZERO
		camera.position = target.position+Vector3(.25,1.31,.86)
		camera.look_at(target.position+Vector3(0,0,.22))
		camera.fov = 38
		await tick(6)
		check(player.get("current_interactable") == target and not model.visible,name+" selecionada")
		if name == "Pistol":
			await capture("fechada")
		await press()
		await tick(28)
		check(model.visible and drawer.position.z > .6 and not state.call("has_item",item),name+" aberta")
		check(player.get("human_anim").current_animation == "ual_interact",name+" animação")
		await capture(item)
		var opened := drawer.global_position
		check(is_equal_approx(opened.z-closed.z,.62),name+" curso")
		if name == "Pistol":
			for slot in range(8):
				state.call("add_item","test%d" % slot,"Teste","quest")
			await press()
			check(not state.get("has_weapon") and is_instance_valid(target) and model.visible,"inventário cheio preserva objeto")
			state.call("consume_item","test0",1)
		await press()
		print("Pós ", state.call("has_item",item), " alvo ", is_instance_valid(target), " gaveta ", drawer.global_position)
		check(state.call("has_item",item) and not is_instance_valid(target) and is_instance_valid(drawer) and drawer.global_position.is_equal_approx(opened) and not is_instance_valid(model),name+" coletada uma vez")
		if name == "Pistol":
			await capture("vazia")
			for slot in range(1,8):
				state.call("consume_item","test%d" % slot,1)
	print("Falhas ",failures)
	quit(1 if failures else 0)
