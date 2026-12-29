extends RefCounted

# Apenas para a entrada de piloto. O relógio de ataque continua no controlador original.
const PROFILES = preload("res://tests/elenco_ual.gd")
const CLIPS := {"infected_idle":"idle","infected_walk":"walk","infected_run":"run",
	"infected_attack":"jab","infected_hit":"hit","death":"death","walk":"walk","idle":"idle","seated":"seated"}

class Mirror extends Node:
	var source: AnimationPlayer
	var target: AnimationPlayer
	var last := ""
	var last_position := -1.0
	func _process(_delta):
		var key := String(source.assigned_animation)
		var clip: String = CLIPS.get(key,"idle")
		if last != key or (not target.is_playing() and source.is_playing() and source.current_animation_position < last_position):
			target.play(clip,.11)
			last = key
		if source.is_playing():
			last_position = source.current_animation_position
			target.speed_scale = source.get_playing_speed()*target.current_animation_length/maxf(.001,source.current_animation_length)
		else:
			target.speed_scale = 0

static func install(scene: Node) -> bool:
	var world := scene.get_node("Cabana07")
	var actors := [world.get_node("Employee"),scene.get_node("Parceiro"),world.get_node("InjuredSurvivor")]
	for enemy in scene.get_tree().get_nodes_in_group("infected"):
		actors.append(enemy)
	var models := {}
	for actor in actors:
		var index := actors.find(actor)
		if index>=3:
			index = 3+["common","stalker","brute"].find(actor.variant)
		var profile: Array = PROFILES.ROLES[index]
		var old: Node3D = actor.get_node("Uniforme") if index==1 else actor.human
		var driver := old.find_child("AnimationPlayer",true,false) as AnimationPlayer
		if not models.has(index):
			var data := GLTFState.new()
			var doc := GLTFDocument.new()
			if doc.append_from_file(PROFILES.FOLDER+profile[0]+".glb",data)!=OK:
				return false
			models[index]=doc.generate_scene(data)
		var model: Node3D = models[index] if not models[index].is_inside_tree() else models[index].duplicate()
		model.name="Candidato"
		old.get_parent().add_child(model)
		model.rotation=old.rotation
		old.hide()
		if index>=3:
			wear(model,index)
		var ap := model.find_children("*","AnimationPlayer",true,false)[0] as AnimationPlayer
		for key in ap.get_animation_list():
			ap.get_animation(key).loop_mode=Animation.LOOP_LINEAR if key in ["idle","walk","run","seated"] else Animation.LOOP_NONE
		ap.play("seated" if index==2 else "idle")
		ap.advance(0)
		if index==2:
			var rig := model.find_children("*","Skeleton3D",true,false)[0] as Skeleton3D
			var hip := rig.to_global(rig.get_bone_global_pose(rig.find_bone("Bip01 L Thigh")).origin)
			model.position.y+=actor.global_position.y+.915-hip.y
			model.position.z+=actor.global_position.z-.43-hip.z
		var link := Mirror.new()
		link.source=driver
		link.target=ap
		actor.add_child(link)
	return true

static func wear(model: Node3D, index: int) -> void:
	var palette := [Color("aa8169"),Color("91a194"),Color("f2c194")]
	for part in model.find_children("*","MeshInstance3D",true,false):
		for surface in part.mesh.get_surface_count():
			var mat = part.get_active_material(surface)
			if not mat is StandardMaterial3D or not mat.resource_name.ends_with("_body"):
				continue
			var worn := ShaderMaterial.new()
			worn.shader=preload("res://tests/tecido.gdshader")
			worn.set_shader_parameter("fabric",mat.albedo_texture)
			worn.set_shader_parameter("weave",mat.normal_texture)
			worn.set_shader_parameter("dye",palette[index-3])
			worn.set_shader_parameter("seed",float(index)*37.)
			part.set_surface_override_material(surface,worn)
