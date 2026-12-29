extends RefCounted

# Apenas para a entrada de piloto. O relógio de ataque continua no controlador original.
const PROFILES = preload("res://tests/elenco_ual.gd")
const CLIPS := {"infected_idle":"idle","infected_walk":"walk","infected_run":"run",
	"infected_attack":"jab","infected_hit":"hit","death":"death"}

# Adapta apenas os nomes usados pela IA e conserva a duração que determina o dano.
static func enemy_library(source: AnimationPlayer, target: AnimationPlayer) -> AnimationLibrary:
	var library := AnimationLibrary.new()
	for key in CLIPS:
		if not source.has_animation(key):
			continue
		var clip := target.get_animation(CLIPS[key]).duplicate() as Animation
		var duration := source.get_animation(key).length
		var ratio := duration/clip.length
		for track in clip.get_track_count():
			var count := clip.track_get_key_count(track)
			# Evitar sobreposição ao redimensionar chaves no próprio recurso.
			for i in count:
				var frame := count-1-i if ratio>1 else i
				clip.track_set_key_time(track,frame,clip.track_get_key_time(track,frame)*ratio)
		clip.length=duration
		library.add_animation(key,clip)
	return library

static func install(scene: Node) -> bool:
	var world := scene.get_node("Cabana07")
	var actors := [world.get_node("Employee"),scene.get_node("Parceiro"),world.get_node("InjuredSurvivor")]
	for enemy in scene.get_tree().get_nodes_in_group("infected"):
		actors.append(enemy)
	var models := {}
	var libraries := {}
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
		ap.play("seated" if index==2 else ("infected_idle" if ap.has_animation("infected_idle") else "idle"))
		ap.advance(0)
		if index==2:
			var rig := model.find_children("*","Skeleton3D",true,false)[0] as Skeleton3D
			var hip := rig.to_global(rig.get_bone_global_pose(rig.find_bone("Bip01 L Thigh")).origin)
			model.position.y+=actor.global_position.y+.915-hip.y
			model.position.z+=actor.global_position.z-.43-hip.z
		if index==0:
			var skeleton := model.find_children("*","Skeleton3D")[0] as Skeleton3D
			actor.glance.reparent(skeleton)
			actor.glance.head=skeleton.find_bone("Bip01 Head")
		if index==1:
			actor.anim=ap
			ap.play("idle" if actor.arrived else "walk")
			ap.speed_scale=driver.speed_scale
		else:
			actor.human=model
		if index>=3:
			if not libraries.has(index):
				libraries[index]=enemy_library(driver,ap)
			ap.stop()
			ap.remove_animation_library("")
			ap.add_animation_library("",libraries[index])
			actor.human_anim=ap
			ap.play("infected_idle")
		if index==5:
			var rig := model.find_children("*","Skeleton3D")[0] as Skeleton3D
			var load_shift := HeavyStance.new()
			load_shift.motion=ap
			rig.add_child(load_shift)
		old.free()
		if actor.find_children("*","Skeleton3D",true,false).size()!=1:
			return false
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
			worn.set_shader_parameter("heavy",index==5)
			worn.set_shader_parameter("seed",float(index)*37.)
			part.set_surface_override_material(surface,worn)

# Postura defensiva assimétrica só durante marcha e repouso.
class HeavyStance extends SkeletonModifier3D:
	var motion: AnimationPlayer
	var blend := 0.0

	func _process_modification() -> void:
		var rig := get_skeleton()
		var locomotion := motion.current_animation in ["infected_walk","infected_idle"]
		blend = move_toward(blend,1.0 if locomotion else 0.0,get_process_delta_time()*6.)
		if blend<=0:
			return
		var phase := motion.current_animation_position*TAU/maxf(.01,motion.current_animation_length)
		var spine := rig.find_bone("Bip01 Spine1")
		var back := rig.get_bone_global_pose(spine)
		var axes := rig.global_basis.orthonormalized().inverse()*get_parent_node_3d().get_parent_node_3d().global_basis.orthonormalized()
		back.basis = Basis(axes.z,(.14+.06*sin(phase))*blend)*Basis(axes.x,.19*blend)*back.basis
		rig.set_bone_global_pose(spine,back)
