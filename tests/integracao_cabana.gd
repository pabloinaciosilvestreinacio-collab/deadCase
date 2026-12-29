extends SceneTree

var failures: Array[String] = []
var checks: int = 0

func _initialize() -> void:
	call_deferred("_run")

func check(condition: bool, description: String) -> void:
	checks += 1
	print("QA ", "OK " if condition else "FALHOU ", description)
	if not condition:
		failures.append(description)

func ticks(count: int) -> void:
	for i in range(count):
		await physics_frame

func _run() -> void:
	var scene: Node = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var state: Node = root.get_node("GameState")
	var ui: Node = scene.get_node("GameUI")
	var player: CharacterBody3D = scene.get_node("Player")
	var world: Node = scene.get_node("Cabana07")
	ui.call("_begin_mission")
	await ticks(4)
	check(not paused, "início desbloqueia a cena")
	var start: Vector3 = player.global_position
	Input.action_press("move_forward")
	await ticks(25)
	Input.action_release("move_forward")
	check(player.global_position.distance_to(start) > 0.3, "movimento TPS")
	Input.action_press("crouch")
	await ticks(4)
	check(bool(player.get("crouching")), "agachamento")
	Input.action_release("crouch")
	await ticks(3)
	state.set("has_weapon", true)
	Input.action_press("aim")
	Input.action_press("move_right")
	var strafe_start: Vector3 = player.global_position
	await ticks(12)
	check(bool(player.get("aiming")) and player.global_position.distance_to(strafe_start) > 0.1, "câmera e deslocamento lateral em mira")
	Input.action_release("move_right")
	Input.action_release("aim")
	state.set("has_weapon", false)
	await ticks(3)
	var infected: Node3D = world.get_node("Infected_Cabin")
	var noise_pos: Vector3 = infected.global_position + Vector3(0, 0, 1)
	infected.call("hear_noise", noise_pos, 4.0)
	check((infected.get("last_known_pos") as Vector3).distance_to(noise_pos) < 0.01, "infectado registra posição do ruído")
	var radio: Node3D = world.get_node("ReceptionRadioDistraction")
	var old_pos: Vector3 = infected.global_position
	infected.global_position = radio.global_position + Vector3(0, 0, 3)
	infected.set("state", 0)
	radio.call("interact", player)
	check((infected.get("last_known_pos") as Vector3).distance_to(radio.global_position) < 0.01, "rádio atrai investigação")
	infected.global_position = old_pos
	var reception_door: Node3D = world.get_node("Door_Reception")
	player.global_position = reception_door.global_position + Vector3(0, 0.08, 2.2)
	player.rotation.y = 0.0
	player.velocity = Vector3.ZERO
	await ticks(5)
	player.call("_update_interactable")
	check(player.get("current_interactable") == reception_door, "seleção da porta da recepção")
	Input.action_press("interact")
	await ticks(2)
	Input.action_release("interact")
	await ticks(35)
	Input.action_press("move_forward")
	await ticks(70)
	Input.action_release("move_forward")
	check(player.global_position.z < reception_door.global_position.z - 0.3, "passagem física pela porta aberta")
	reception_door.call("interact", player)
	await ticks(70)
	player.global_position = start
	player.velocity = Vector3.ZERO
	world.get_node("Door_Cabana07").interact(player)
	check(not world.get_node("Door_Cabana07").is_open, "porta 07 bloqueia acesso externo sem chave")
	state.call("add_item","key_07","Chave da Cabana 07","key")
	for door_name in ["Service07","Door_Reception", "Door_Cabana07", "Door_Storage", "Door_Infirmary"]:
		var door: Node = world.get_node(door_name)
		door.call("interact", player)
		await ticks(35)
		check(bool(door.get("is_open")) and int(door.get_node("Hinge/DoorBody").get("collision_layer")) == 0, door_name + " abre")
		door.call("interact", player)
		await ticks(70)
		check(not bool(door.get("is_open")) and int(door.get_node("Hinge/DoorBody").get("collision_layer")) == 1, door_name + " fecha")
	var employee: Node = world.get_node("Employee")
	employee.call("interact", player)
	check(bool(state.get("modal_open")), "conversa abre modal")
	state.call("choose_dialogue", "incident")
	check(bool(state.get("employee_spoken")), "conversa atualiza objetivo")
	for doc_name in ["Document_D01", "Document_D02", "Document_D03", "Document_D04", "Document_D05", "Document_D06"]:
		world.get_node(doc_name).call("interact", player)
		state.set("modal_open", false)
		ui.call("_close_modal")
	check(state.get("documents").size() == 6, "seis documentos no diário")
	state.call("add_item", "medkit", "Kit médico", "medical", 2)
	var patient: Node = world.get_node("InjuredSurvivor")
	patient.call("interact", player)
	state.call("choose_dialogue", "help")
	check(bool(state.get("survivor_rescued")) and int(state.call("get_item_quantity", "medkit")) == 1, "resgate consome recurso")
	var trust_after: int = int(state.call("get_trust", "injured_survivor"))
	patient.call("interact", player)
	state.call("resolve_survivor", false)
	check(bool(state.get("survivor_rescued")) and int(state.call("get_item_quantity", "medkit")) == 1 and int(state.call("get_trust", "injured_survivor")) == trust_after and not bool(state.get("modal_open")), "decisão do sobrevivente permanece após nova interação")
	check(not bool(state.call("activate_generator")), "gerador sem fusível recusa ativação")
	state.call("add_item", "fuse", "Fusível", "quest")
	state.call("activate_generator")
	check(bool(state.get("generator_fuse_installed")) and not bool(state.call("has_item", "fuse")), "painel instala fusível")
	state.call("choose_dialogue", "main_aux")
	check(not bool(state.get("generator_restored")), "ordem incorreta mantém gerador desligado")
	state.call("activate_generator")
	state.call("choose_dialogue", "aux_main")
	check(bool(state.get("generator_restored")), "ordem correta restaura gerador")
	state.call("use_radio")
	state.call("finish_mission")
	check(bool(state.get("mission_complete")), "extração conclui após gerador")
	state.call("reset_for_new_run")
	check(not bool(state.get("mission_complete")) and state.get("documents").is_empty(), "reinício limpa progresso")
	ui.call("_show_inventory")
	check(bool(state.get("modal_open")), "inventário abre")
	ui.call("_close_modal")
	ui.call("_show_journal")
	check(bool(state.get("modal_open")), "diário abre")
	ui.call("_close_modal")
	# Verificação isolada da interação de dano virtual na cena carregada.
	state.set("has_weapon", true)
	player.global_position = Vector3(0, 80, 0)
	player.set_physics_process(false)
	player.set("aiming", true)
	await ticks(3)
	var camera: Camera3D = root.get_camera_3d()
	var center: Vector2 = root.get_visible_rect().size * 0.5
	var target: Node3D = load("res://scenes/actors/Infected.tscn").instantiate()
	target.set_physics_process(false)
	scene.add_child(target)
	target.set_physics_process(false)
	target.global_position = camera.project_ray_origin(center) + camera.project_ray_normal(center) * 5.0 - Vector3.UP * 0.9
	await ticks(3)
	var before: int = int(target.get("health"))
	player.call("_fire")
	check(int(target.get("health")) < before, "ação virtual altera vida do alvo")
	for i in range(8):
		if bool(target.get("dead")):
			break
		player.set("shot_cooldown", 0.0)
		player.call("_fire")
	check(bool(target.get("dead")), "alvo virtual encerra estado ativo")
	# O relógio de áudio segue tempo real mesmo com --fixed-fps.
	radio.get("_radio_audio").stop()
	OS.delay_msec(150)
	await ticks(8)
	print("QA RESULTADO ", checks, " verificações, ", failures.size(), " falhas ", failures)
	quit(0 if failures.is_empty() else 1)
