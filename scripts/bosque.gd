extends Node3D

# Bosque de fundo. As instâncias próximas continuam na cena principal.
func _ready() -> void:
	var tree := preload("res://scenes/props/Tree.tscn").instantiate() as Node3D
	var random := RandomNumberGenerator.new()
	random.seed = 2703
	var transforms: Array[Transform3D] = []
	for side in range(4):
		for index in range(24):
			var t := float(index) / 23.0
			var x := 0.0
			var z := 0.0
			match side:
				0:
					x = lerpf(-57.0, 57.0, t)
					z = -46.5 + random.randf_range(-1.0, 1.0)
				1:
					x = lerpf(-57.0, 57.0, t)
					z = 46.5 + random.randf_range(-1.0, 1.0)
				2:
					x = -57.0 + random.randf_range(-1.0, 1.0)
					z = lerpf(-45.0, 45.0, t)
				3:
					x = 57.0 + random.randf_range(-1.0, 1.0)
					z = lerpf(-45.0, 45.0, t)
			var scale_factor := random.randf_range(0.85, 1.65)
			var basis := Basis(Vector3.UP, random.randf_range(0.0, TAU)).scaled(Vector3.ONE * scale_factor)
			transforms.append(Transform3D(basis, Vector3(x, 0, z)))
	for part in ["Tronco", "Ramos"]:
		var source := tree.get_node(part) as MeshInstance3D
		var multi := MultiMesh.new()
		multi.transform_format = MultiMesh.TRANSFORM_3D
		multi.mesh = source.mesh
		multi.instance_count = transforms.size()
		for i in range(transforms.size()):
			multi.set_instance_transform(i, transforms[i])
		var batch := MultiMeshInstance3D.new()
		batch.multimesh = multi
		batch.material_override = source.material_override
		add_child(batch)
	tree.free()
	# Samambaias nas bordas da floresta, afastadas das construções e trilhas.
	var fern := preload("res://scenes/props/Samambaia.tscn").instantiate() as MeshInstance3D
	var plants: Array[Transform3D] = []
	for i in range(360):
		var x := random.randf_range(-56.0, 56.0)
		var z := random.randf_range(-45.0, 45.0)
		var p := Vector2(x, z)
		var blocked := false
		for building in [Vector3(0, 0, 14), Vector3(-20, 0, 0), Vector3(18, 0, 0), Vector3(20, 0, -20), Vector3(0, 0, -30), Vector3(-22, 0, -31)]:
			if p.distance_to(Vector2(building.x, building.z)) < 11.0:
				blocked = true
		if pow((x + 40.0) / 10.0, 2.0) + pow((z - 14.0) / 14.0, 2.0) < 1.0:
			blocked = true
		if blocked or absf(x) < 9.0 and z > -30.0:
			continue
		var scale_factor := random.randf_range(0.65, 1.55)
		plants.append(Transform3D(Basis(Vector3.UP, random.randf_range(0.0, TAU)).scaled(Vector3.ONE * scale_factor), Vector3(x, 0.01, z)))
	var foliage := MultiMesh.new()
	foliage.transform_format = MultiMesh.TRANSFORM_3D
	foliage.mesh = fern.mesh
	foliage.instance_count = plants.size()
	for i in range(plants.size()):
		foliage.set_instance_transform(i, plants[i])
	var ground_cover := MultiMeshInstance3D.new()
	ground_cover.multimesh = foliage
	ground_cover.material_override = fern.material_override
	add_child(ground_cover)
	fern.free()
