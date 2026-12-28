extends SceneTree

func _initialize() -> void:
	call_deferred("_check_pose")

func _check_pose() -> void:
	var world := Node3D.new()
	root.add_child(world)
	var actor := load("res://scenes/actors/Actor.tscn").instantiate() as Area3D
	actor.set("actor_type", "injured_survivor")
	world.add_child(actor)
	var visual := actor.get_node("Visual") as Node3D
	var left := visual.get_node("LeftLeg") as Node3D
	var knee := left.get_node("Knee") as Node3D
	var shoe := knee.get_node("Shoe") as MeshInstance3D
	var pelvis := visual.get_node("Pelvis") as MeshInstance3D
	var shoe_pos := shoe.global_position
	var pelvis_pos := pelvis.global_position
	var ok := absf(pelvis_pos.y - 0.82) < 0.02 and shoe_pos.z < -0.70 and shoe_pos.y > 0.0 and absf(knee.global_basis.get_euler().x) < 0.02
	print("Pose paciente: quadril=", pelvis_pos, " sapato=", shoe_pos, " joelho=", knee.global_basis.get_euler(), " resultado=", ok)
	world.queue_free()
	quit(0 if ok else 1)

