extends SceneTree

func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	ui._begin_mission()
	var player = scene.get_node("Player")
	var cases := [
		[Vector3(0,0,14), "RECEPÇÃO"],
		[Vector3(-20,0,0), "CABANA 07"],
		[Vector3(18,0,-4.9), "DEPÓSITO"],
		[Vector3(20,0,-5.1), ""],
		[Vector3(20,0,-13.9), ""],
		[Vector3(20,0,-14.1), "ENFERMARIA"],
		[Vector3(0,0,-30), "SALA DO GERADOR"],
		[Vector3(-22,0,-31), "EXTRAÇÃO"],
		[Vector3(-34,0,14), "CAIS"],
		[Vector3(-27,0,14), ""],
		[Vector3(18,0,0), "DEPÓSITO"],
	]
	var ok := true
	for item in cases:
		player.global_position = item[0]
		player._update_sector_banner(.4,false)
		var actual: String = player._last_sector
		print(item[0]," setor '",actual,"'")
		ok = ok and actual == item[1]
		if actual != "":
			ok = ok and ui.sector_banner_label.text.contains(actual)
	quit(0 if ok else 1)
