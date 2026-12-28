extends SceneTree
func _initialize() -> void:
	call_deferred("capture")
func capture() -> void:
	var scene: Node = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	paused = false
	await process_frame
	var camera := Camera3D.new()
	scene.add_child(camera)
	var target := Vector3(-40, 0, 14)
	camera.global_position = target + Vector3(12, 8, 17)
	camera.look_at(target, Vector3.UP)
	camera.current = true
	var ui := scene.find_child("GameUI", true, false) as CanvasLayer
	if ui:
		ui.visible = false
	for i in range(20):
		await RenderingServer.frame_post_draw
	var args := OS.get_cmdline_user_args()
	var result := root.get_texture().get_image().save_png(str(args[0]))
	quit(result)
