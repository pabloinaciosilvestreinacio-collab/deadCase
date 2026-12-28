extends SceneTree

func _initialize() -> void:
	call_deferred("_check_pose")

func _check_pose() -> void:
	var world := Node3D.new()
	root.add_child(world)
	var actor := load("res://scenes/actors/Actor.tscn").instantiate() as Area3D
	actor.set("actor_type", "injured_survivor")
	world.add_child(actor)
	# Os primitivos de Visual estão ocultos desde a importação do GLB.
	var human := actor.get_node("Visual/HumanVisual") as Node3D
	var skeleton := human.find_child("Skeleton3D", true, false) as Skeleton3D
	var anim := human.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if not skeleton or not anim or anim.current_animation != "seated" or not human.is_visible_in_tree():
		push_error("Paciente sem modelo ou animação sentada")
		quit(1)
		return
	var ok := true
	for fraction in [0.0, 0.25, 0.5, 0.75]:
		anim.seek(anim.current_animation_length * fraction, true)
		for side in [".L", ".R"]:
			var joints: Array[Vector3] = []
			for joint in ["upperleg01", "lowerleg01", "foot"]:
				var index := skeleton.find_bone(joint + side)
				if index < 0:
					push_error("Osso ausente " + joint + side)
					quit(1)
					return
				joints.append(skeleton.to_global(skeleton.get_bone_global_pose(index).origin))
			var hip := joints[0]
			var knee := joints[1]
			var ankle := joints[2]
			# Coxa horizontal sobre a maca, canela vertical e tornozelo acima do piso.
			var seated := absf(hip.y - 0.845) < 0.025 and absf(knee.y - hip.y) < 0.05
			seated = seated and knee.z < hip.z - 0.35 and absf(ankle.z - knee.z) < 0.08
			seated = seated and ankle.y > 0.0 and ankle.y < knee.y - 0.3
			print("Pose ", fraction, side, " quadril=", hip, " joelho=", knee, " tornozelo=", ankle, " resultado=", seated)
			ok = ok and seated
	world.queue_free()
	quit(0 if ok else 1)
