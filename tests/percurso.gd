extends SceneTree

var player: CharacterBody3D
var pivot: Node3D
var world: Node
var state: Node
var ui: Node
var failed := false
var alternate := OS.get_cmdline_user_args().has("alternativo")
var prefix := ""

func capture(label: String) -> void:
	if prefix.is_empty() or failed:
		return
	paused = true
	RenderingServer.render_loop_enabled = true
	await RenderingServer.frame_post_draw
	paused = false
	if root.get_texture().get_image().save_png(prefix+label+".png") != OK:
		fail("captura "+label)
	RenderingServer.render_loop_enabled = false

func _initialize() -> void:
	call_deferred("_run")

func ticks(count: int) -> void:
	for i in range(count):
		await physics_frame

func fail(reason: String) -> void:
	if not failed:
		print("FALHA ", reason, " posição ", player.position, " vida ", player.get("health"))
		failed = true
		quit(1)

func walk(x: float, z: float) -> void:
	if failed:
		return
	var target := Vector2(x,z)
	Input.action_press("move_forward")
	var reached := false
	for i in range(560):
		var diff := target - Vector2(player.position.x,player.position.z)
		if diff.length() < .26:
			reached = true
			break
		pivot.global_rotation = Vector3(0,atan2(-diff.x,-diff.y),0)
		if i % 18 == 12:
			for j in player.get_slide_collision_count():
				if player.get_slide_collision(j).get_collider().is_in_group("infected"):
					var hit := InputEventAction.new()
					hit.action = "melee"
					hit.pressed = true
					Input.parse_input_event(hit)
					var release := hit.duplicate()
					release.pressed = false
					Input.parse_input_event(release)
					break
		await physics_frame
	Input.action_release("move_forward")
	if not reached:
		fail("caminho até "+str(target))
	await ticks(9)

func use(path: String, choice := "") -> void:
	if failed:
		return
	var obj := world.get_node(path) as Node3D
	var diff := obj.global_position-player.global_position
	if Vector2(diff.x,diff.z).length() > 3.2:
		fail("distância de "+path)
		return
	pivot.global_rotation = Vector3(0,atan2(-diff.x,-diff.z),0)
	await ticks(3)
	print(path," em ",player.position," vida ",player.get("health"))
	# Exercita o objeto próximo sem depender da posição do cursor.
	obj.call("interact",player)
	if not choice.is_empty():
		state.call("choose_dialogue",choice)
	if path == "Service07":
		await ticks(32)
	if path.begins_with("Document"):
		ui.call("_close_modal")
	await ticks(32 if "Door_" in path or "Pickup" in path else 4)

func check_cabin() -> void:
	var doc := world.get_node("Document_D02") as Node3D
	var delta := doc.global_position - player.global_position
	pivot.global_rotation = Vector3(0, atan2(-delta.x, -delta.z), 0)
	await ticks(12)
	var camera := player.get_viewport().get_camera_3d()
	var ray := PhysicsRayQueryParameters3D.create(camera.get_camera_transform().origin, doc.global_position, 16)
	if not player.get_world_3d().direct_space_state.intersect_ray(ray).is_empty():
		fail("folha da porta cobre o D-02")
		return
	await capture("cabana")
	# Controle negativo para o seletor por proximidade.
	var wall := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(2, 2, 0.08)
	shape.shape = box
	wall.add_child(shape)
	world.add_child(wall)
	wall.global_position = doc.global_position.lerp(pivot.global_position, 0.5)
	await ticks(3)
	if player.get("current_interactable") == doc:
		fail("seleção através da parede")
		return
	wall.queue_free()
	await ticks(3)
	Input.action_press("interact")
	await ticks(2)
	Input.action_release("interact")
	await ticks(2)
	if not state.get("cabin_file_found") or not state.get("modal_open"):
		fail("E não abriu D-02")
		return
	ui.call("_close_modal")


func storage() -> void:
	await walk(18,7.5)
	await use("Door_Storage")
	await walk(18,1.02)
	for item in [["Pistol",18.2],["Bandage",17.18],["Medkit",16.16],["Ammo",19.22],["Fuse",20.24]]:
		await walk(item[1],.99)
		await use(item[0]+"Pickup")
		await use(item[0]+"Pickup")
		if item[0] == "Bandage":
			player.call("_use_medical_item")
	await capture("deposito")
	await walk(18,.99)
	await walk(18,7.65)

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	ui = scene.get_node("GameUI")
	ui.call("_begin_mission")
	if DisplayServer.get_name() != "headless" and OS.get_cmdline_user_args().size() > 0 and OS.get_cmdline_user_args()[0] != "alternativo":
		prefix = OS.get_cmdline_user_args()[0]
		RenderingServer.render_loop_enabled = false
	world = scene.get_node("Cabana07")
	player = scene.get_node("Player")
	state = root.get_node("GameState")
	pivot = player.get_node("CameraPivot")
	await ticks(4)
	await walk(0,22)
	await use("Door_Reception")
	await walk(0,18.9)
	await capture("entrada")
	await use("Employee","calm" if alternate else "incident")
	if alternate:
		await use("ReceptionRadioDistraction")
	await walk(-1.7,18)
	await use("Document_D01")
	if not alternate:
		await walk(-4.8,18)
		await walk(-4.8,16)
		await use("ReservationDrawer","small")
		if state.get("conclusions").has("A"):
			fail("etiqueta incorreta aceita")
			return
		await use("ReservationDrawer","tour")
		await use("ReservationDrawer")
		await ticks(32)
		await capture("reserva")
		await use("ReservationDrawer")
		if not state.call("has_item","key_07"):
			fail("chave ausente")
			return
		await walk(-4.8,18)
	await walk(3.4,18)
	await walk(3.5,15)
	await use("Document_D04")
	await walk(3.4,18)
	await walk(0,18.8)
	await walk(0,24)
	var early := OS.get_cmdline_user_args().has("cedo")
	if early:
		await walk(13,24)
		await walk(13,7.55)
		await storage()
		await walk(13,7.55)
		await walk(13,24)
	await walk(-12.6,24)
	await walk(-12.6,7.3)
	if alternate:
		await walk(-12.6,-7.3)
		await walk(-20,-7.3)
		await use("Service07")
		await capture("servico")
		Input.action_press("run")
		await walk(-21,-11)
		await walk(-17,-11)
		await walk(-18,-7)
		await walk(-20,-6.5)
		await walk(-20,-3.6)
		await walk(-20,2.9)
		Input.action_release("run")
		await use("Door_Cabana07")
		if state.call("has_item","key_07") or world.get_node("Door_Cabana07").get("locked"):
			fail("trava interna")
			return
	else:
		await walk(-20,7.3)
		await use("Door_Cabana07")
	await walk(-20,3.5)
	await walk(-21.6,3.4)
	await check_cabin()
	await walk(-20,3.5)
	await walk(-20,7.55)
	Input.action_press("run")
	await walk(-14,7.55)
	await walk(-11.8,5.8)
	await walk(12,5.8)
	await walk(14,7.55)
	Input.action_release("run")
	if not early:
		await storage()
	await walk(11.9,7.65)
	await walk(11.9,5.5)
	await walk(10,-10)
	await walk(20,-11.8)
	await use("Door_Infirmary")
	await walk(20,-16.5)
	await walk(22.7,-16.5)
	await use("Document_D03")
	await walk(19,-18)
	await use("InjuredSurvivor","abandon" if alternate else "help")
	await capture("enfermaria")
	Input.action_press("run")
	await walk(18.6,-21.6)
	await use("Document_D05")
	await walk(19,-18)
	await walk(20,-16)
	await walk(20,-11.8)
	await walk(9,-11.8)
	Input.action_release("run")
	await walk(9,-21.9)
	await walk(0,-21.9)
	await use("ArchitectureFixes/Door_GeneratorRoom")
	await walk(0,-27)
	await walk(5.2,-28.2)
	await use("Document_D06")
	await walk(5.2,-26.5)
	await walk(2.2,-26.5)
	await walk(2.2,-27.15)
	if alternate:
		await use("GeneratorInteractable","main_aux")
		if state.get("generator_restored"):
			fail("gerador após erro")
	await use("GeneratorInteractable","aux_main")
	await capture("gerador")
	if not prefix.is_empty() and not failed:
		var tps := root.get_camera_3d()
		var panel := Camera3D.new()
		world.add_child(panel)
		panel.global_position = Vector3(.2,1.6,-26.6)
		panel.look_at(Vector3(.5,1.2,-29.5))
		panel.current = true
		ui.hide()
		await capture("maquinas")
		ui.show()
		tps.current = true
		panel.queue_free()
	if alternate:
		await walk(4.2,-27.2)
		await walk(4.2,-28.2)
		pivot.global_rotation = Vector3.ZERO
		await ticks(5)
		Input.action_press("interact")
		await ticks(2)
		Input.action_release("interact")
		await ticks(2)
		if not state.get("rescue_called") or state.get("current_dialogue_actor") != "radio_log":
			fail("rádio por E após gerador")
			return
		state.call("choose_dialogue","cancel")
		await walk(4.2,-27.2)
	await walk(0,-27)
	await walk(0,-21.5)
	await walk(-11,-21.5)
	await walk(-22,-27)
	if not prefix.is_empty() and not failed:
		var previous := root.get_camera_3d()
		var lens := Camera3D.new()
		world.add_child(lens)
		lens.current = true
		ui.hide()
		for view in [["clareira",Vector3(-17,2.1,-23)],["veiculo",Vector3(-27,1.65,-29)],["sinal",Vector3(-20,1.5,-26)]]:
			lens.global_position = view[1]
			lens.look_at(Vector3(-22,.65,-27.5) if view[0]=="sinal" else Vector3(-22,1,-30))
			await capture(view[0])
		previous.current = true
		ui.show()
		lens.queue_free()
	await use("ExtractionPoint")
	await capture("extracao")
	if not failed:
		print("Documentos ",state.get("documents").size()," resgate ",state.get("survivor_rescued")," extração ",state.get("mission_complete"))
		var choice_ok: bool = state.get("survivor_abandoned" if alternate else "survivor_rescued")
		var supplies_ok: bool = state.call("has_item","medkit") == alternate and not state.call("has_item","fuse")
		quit(0 if state.get("mission_complete") and choice_ok and supplies_ok and state.get("documents").size() == 6 else 1)
