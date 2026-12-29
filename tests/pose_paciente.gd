extends SceneTree

func _initialize() -> void:
	call_deferred("_check_pose")

func _check_pose() -> void:
	var world := Node3D.new()
	root.add_child(world)
	var actor := load("res://scenes/actors/Actor.tscn").instantiate() as Area3D
	actor.set("actor_type", "injured_survivor")
	world.add_child(actor)
	await process_frame
	await process_frame
	var visual := actor.get_node("Visual") as Node3D
	var model := visual.get_node("Model") as Node3D
	var body_mesh: MeshInstance3D = model.get("body_mesh")
	var skeleton := model.find_child("Skeleton3D", true, false) as Skeleton3D
	var anim_player := actor.get_node("AnimationPlayer") as AnimationPlayer
	var visual_pos_ok := visual.position.distance_to(Vector3(-0.88, 0.90, 0.0)) < 0.01
	var visual_rot_ok := visual.rotation_degrees.distance_to(Vector3(90.0, 90.0, 0.0)) < 0.5
	var lying := absf(visual.global_basis.y.normalized().y) < 0.05
	var body_ok := body_mesh != null and body_mesh.mesh != null
	var rig_ok := skeleton != null and skeleton.get_bone_count() > 0
	var anim_ok := anim_player != null and anim_player.current_animation == "idle"
	var tex_path := ""
	if body_mesh != null and body_mesh.material_override is BaseMaterial3D:
		var mat := body_mesh.material_override as BaseMaterial3D
		if mat.albedo_texture != null:
			tex_path = mat.albedo_texture.resource_path
	var ok := visual_pos_ok and visual_rot_ok and lying and body_ok and rig_ok and anim_ok and tex_path.ends_with("body_survivor.png")
	print("Pose paciente (rig): pos=", visual.position, " rot=", visual.rotation_degrees, " deitada=", lying, " corpo=", body_ok, " rig=", rig_ok, " anim=", anim_player.current_animation if anim_player != null else "sem", " textura=", tex_path, " resultado=", ok)
	world.queue_free()
	quit(0 if ok else 1)
