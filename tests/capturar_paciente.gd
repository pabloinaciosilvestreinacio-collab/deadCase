extends SceneTree

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var scene: Node = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	paused = false
	await process_frame
	var patient := scene.find_child("InjuredSurvivor", true, false) as Node3D
	if patient == null:
		print("Paciente ausente")
		quit(1)
		return
	var camera := Camera3D.new()
	scene.add_child(camera)
	camera.global_position = patient.global_position + Vector3(2.1, 1.65, -3.0)
	camera.look_at(patient.global_position + Vector3(0, 1.15, 0), Vector3.UP)
	camera.current = true
	var ui := scene.find_child("GameUI", true, false) as CanvasLayer
	if ui != null:
		ui.visible = false
	for i in range(20):
		await RenderingServer.frame_post_draw
	var image := root.get_texture().get_image()
	var args := OS.get_cmdline_user_args()
	var output := str(args[0]) if not args.is_empty() else "user://paciente.png"
	var result := image.save_png(output)
	print("Captura: ", result)
	quit(result)


