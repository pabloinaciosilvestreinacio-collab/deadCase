extends SceneTree

var _ticks := 0
var _ok := true

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	RenderingServer.render_loop_enabled=false
	var packed := load("res://scenes/Main.tscn") as PackedScene
	if packed == null:
		print("P0-CAMERA HOLD: Main.tscn indisponível")
		quit(1)
		return
	var scene := packed.instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	var player := scene.get_node_or_null("Player")
	var camera := player.get_node_or_null("CameraPivot/PitchPivot/SpringArm3D/Camera3D") if player else null
	if player == null or camera == null:
		print("P0-CAMERA HOLD: Player/câmera não instanciou por estado atual do projeto")
		quit(1)
		return
	var ui := scene.get_node_or_null("GameUI")
	assert(ui != null, "Main deve fornecer GameUI")
	ui.call("_begin_mission")
	var state = root.get_node("GameState")
	state.add_item("pistol","Pistola","weapon")
	for enemy in get_nodes_in_group("infected"):
		enemy.set_physics_process(false)
	# Área livre e aproximação de parede em Cabana 07, com yaw e mira reais.
	player.global_position = Vector3(-20.0, 0.1, 0.0)
	player.rotation.y = 0.0
	for i in range(24):
		await physics_frame
		_ticks += 1
	var spring := player.get_node("CameraPivot/PitchPivot/SpringArm3D") as SpringArm3D
	var free_distance: float = camera.global_position.distance_to(player.global_position)
	assert(free_distance > 0.8 and free_distance < 5.0, "TPS funcional em área livre")
	player.global_position = Vector3(-25.0, 0.1, 0.0)
	player.camera_pivot.global_rotation = Vector3(0,-PI/2.0,0)
	Input.action_press("aim")
	for i in range(24):
		await physics_frame
		_ticks += 1
	var near_distance: float = camera.global_position.distance_to(player.global_position)
	var hit_length: float = spring.get_hit_length()
	assert(hit_length >= 0.0 and hit_length <= spring.spring_length + 0.05, "câmera não excede SpringArm perto da parede")
	print("Mira ",player.aiming," parede ",near_distance," hit ",hit_length)
	_ok = _ok and player.aiming and near_distance<free_distance and hit_length<spring.spring_length-.1
	if DisplayServer.get_name()!="headless" and OS.get_cmdline_user_args().size()>0:
		RenderingServer.render_loop_enabled=true
		await RenderingServer.frame_post_draw
		_ok = root.get_texture().get_image().save_jpg(OS.get_cmdline_user_args()[0],.92)==OK and _ok
		RenderingServer.render_loop_enabled=false
	Input.action_release("aim")
	player.global_position=Vector3(-20,0.1,0)
	player.camera_pivot.global_rotation=Vector3.ZERO
	for i in range(20):
		await physics_frame
		_ticks += 1
	var return_distance: float = camera.global_position.distance_to(player.global_position)
	_ok = _ok and return_distance>near_distance and player.human_visual.visible
	print("P0-CAMERA: livre %.2f, parede %.2f (hit %.2f), retorno %.2f, ticks=%d" % [free_distance, near_distance, hit_length, return_distance, _ticks])
	quit(0 if _ok else 1)
