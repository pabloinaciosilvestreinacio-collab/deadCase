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
	_autumn(random)


func _branch(surface: SurfaceTool, start: Vector3, end: Vector3, width: float, tip: float) -> void:
	var axis := (end-start).normalized()
	var side := axis.cross(Vector3.FORWARD).normalized()
	for i in 6:
		var a := side.rotated(axis, i*TAU/6)
		var b := side.rotated(axis, (i+1)*TAU/6)
		surface.set_color(Color("786350") if i%2 else Color("584838"))
		for pt in [start+a*width, end+a*tip, end+b*tip, start+a*width, end+b*tip, start+b*width]:
			surface.add_vertex(pt)


func _birch(rng: RandomNumberGenerator) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_smooth_group(-1)
	var crown := Vector3(.28,7.6,-.21)
	_branch(surface, Vector3.DOWN*.08, crown, .168, .024)
	for i in 17:
		var h := float(i)/17
		var root := crown * (.29+.69*h)
		var radial := Vector3.RIGHT.rotated(Vector3.UP, i*2.4)
		var end := root + radial*(1.93-h*1.32) + Vector3.UP*rng.randf_range(.68,1.7)
		_branch(surface, root, end, .063-h*.031, .012)
		for j in 5:
			var fork := root.lerp(end, .34+.15*j)
			var shoot := radial.rotated(Vector3.UP, (-1 if j%2 else 1)*1.08)
			var top := fork+shoot*rng.randf_range(.41,.83)+Vector3.UP*rng.randf_range(.18,.68)
			_branch(surface, fork, top, .019, .004)
			for k in 14:
				var direction := Vector3.RIGHT.rotated(Vector3.UP,rng.randf_range(0,TAU))
				var leaf := top.lerp(fork,rng.randf_range(-.35,.45))+direction*rng.randf_range(0,.28)
				var across := direction.cross(Vector3.UP)*rng.randf_range(.065,.14)
				var step := direction*rng.randf_range(.14,.30)+Vector3.UP*rng.randf_range(-.22,.14)
				surface.set_color(Color("97532a").lerp(Color("f3ba42"),rng.randf()))
				for pt in [leaf, leaf+step*.46+across,leaf+step,leaf,leaf+step,leaf+step*.46-across]:
					surface.add_vertex(pt)
	surface.generate_normals()
	return surface.commit()


func _autumn(rng: RandomNumberGenerator) -> void:
	# Bosquetes fora das entradas e da linha de visão das placas.
	var sites := [Vector2(-8.3,27.5),Vector2(-9.5,24.8),Vector2(-10,20.3),
		Vector2(9,28.4),Vector2(10.1,25),Vector2(9.8,20.1),Vector2(13.8,29.9),
		Vector2(-16,27),Vector2(-19.3,29.5),Vector2(-25,19),Vector2(-28,17),
		Vector2(17.5,23),Vector2(19.2,21.4),Vector2(-14,31),Vector2(11.8,33)]
	var batch := MultiMesh.new()
	batch.transform_format = MultiMesh.TRANSFORM_3D
	batch.mesh = _birch(rng)
	batch.instance_count = sites.size()
	var trunks := StaticBody3D.new()
	add_child(trunks)
	for i in sites.size():
		var base := Vector3(sites[i].x,0,sites[i].y)
		var size := rng.randf_range(.78,1.27)
		batch.set_instance_transform(i,Transform3D(Basis(Vector3.UP,rng.randf()*TAU).scaled(Vector3.ONE*size),base))
		var collision := CollisionShape3D.new()
		var cylinder := CylinderShape3D.new()
		cylinder.radius = .17*size
		cylinder.height = 3.2
		collision.shape = cylinder
		collision.position = base+Vector3.UP*1.6
		trunks.add_child(collision)
	var trees := MultiMeshInstance3D.new()
	trees.multimesh = batch
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.roughness = .96
	trees.material_override = material
	trees.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	trees.visibility_range_end = 55
	add_child(trees)
	_ground_layer(sites, rng, material)


func _ground_layer(sites: Array, rng: RandomNumberGenerator, material: StandardMaterial3D) -> void:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_smooth_group(-1)
	for i in 58:
		var origin := Vector3.RIGHT.rotated(Vector3.UP, rng.randf()*TAU)*rng.randf_range(.08,1.48)
		var tint := Color("595728").lerp(Color("aa8444"),rng.randf())
		for blade in 6:
			var side := Vector3.RIGHT.rotated(Vector3.UP,rng.randf()*TAU)
			var bottom := origin+side*rng.randf_range(.02,.1)
			var tip := bottom+side*rng.randf_range(.03,.22)+Vector3.UP*rng.randf_range(.07,.36)
			var across := side.cross(Vector3.UP)*.026
			surface.set_color(tint.darkened(.45))
			surface.add_vertex(bottom-across)
			surface.add_vertex(bottom+across)
			surface.set_color(tint)
			surface.add_vertex(tip)
	for i in 138:
		var radial := Vector3.RIGHT.rotated(Vector3.UP,rng.randf()*TAU)
		var a := radial*rng.randf_range(.1,2.2)+Vector3.UP*rng.randf_range(.008,.021)
		var side := radial.cross(Vector3.UP)*rng.randf_range(.024,.058)
		var b := a+radial*rng.randf_range(.055,.14)
		surface.set_color(Color("884429").lerp(Color("cf8a32"),rng.randf()))
		for pt in [a,a+side,b,a,b,b-side]:
			surface.add_vertex(pt)
	surface.generate_normals()
	var cover := MultiMeshInstance3D.new()
	var batch := MultiMesh.new()
	batch.transform_format = MultiMesh.TRANSFORM_3D
	batch.mesh = surface.commit()
	batch.instance_count = sites.size()
	for i in sites.size():
		var size := rng.randf_range(.8,1.35)
		batch.set_instance_transform(i,Transform3D(Basis(Vector3.UP, rng.randf()*TAU).scaled(Vector3.ONE*size), Vector3(sites[i].x,0,sites[i].y)))
	cover.multimesh = batch
	cover.material_override = material
	cover.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	cover.visibility_range_end = 32
	add_child(cover)
