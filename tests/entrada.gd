extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/Main.tscn").instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI").call("_begin_mission")
	var player := scene.get_node("Player") as CharacterBody3D
	var door := scene.get_node("Cabana07/Door_Reception") as Node3D
	var top := 0.0
	var used := false
	Input.action_press("move_forward")
	for tick in range(320):
		await physics_frame
		top = maxf(top, player.position.y)
		if not used and player.get("current_interactable") == door:
			Input.action_press("interact")
			used = true
		elif Input.is_action_pressed("interact"):
			Input.action_release("interact")
		if player.position.z < 19:
			break
	Input.action_release("move_forward")
	print("Entrada ", player.position, " altura ", top, " porta ", door.get("is_open"))
	quit(0 if used and door.get("is_open") and top > .18 and player.position.z < 19 else 1)
