extends SceneTree
func _initialize() -> void:
	call_deferred("capture")
func capture() -> void:
	var scene: Node = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	paused = false
	await process_frame
	var player := get_first_node_in_group("player") as Node3D
	if not player:
		quit(1)
		return
	var camera := Camera3D.new()
	scene.add_child(camera)
	camera.global_position = player.global_position + Vector3(2.0, 1.45, 3.1)
	camera.look_at(player.global_position + Vector3(0, 1.0, 0), Vector3.UP)
	camera.current = true
	var ui := scene.find_child("GameUI", true, false) as CanvasLayer
	if ui:
		ui.visible = false
	for i in range(20):
		await RenderingServer.frame_post_draw
	var args := OS.get_cmdline_user_args()
	var result := root.get_texture().get_image().save_png(str(args[0]) if args.size() else "user://personagem.png")
	print("Captura ", result)
	quit(result)
