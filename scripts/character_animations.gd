class_name CharacterAnimations
extends RefCounted
## Monta uma AnimationLibrary com clipes da Universal Animation Library (Quaternius, CC0)
## remapeando as trilhas do esqueleto do manequim para o esqueleto do personagem.
##
## Uso:
##   var lib := CharacterAnimations.build_library("Visual/Model/Body/Armature/Skeleton3D", {
##       "idle": ["ual1", "Idle", true],      # destino: [fonte, clipe, loop]
##       "melee_1": ["ual1", "Punch_Jab", false],
##   })
##   anim_player.add_animation_library(&"", lib)

const SOURCE_UAL1 := "res://assets/characters/animations/UAL1_Standard.glb"
const SOURCE_UAL2 := "res://assets/characters/animations/UAL2_Standard.glb"
const SOURCE_PREFIX := "Armature/Skeleton3D"


static func build_library(skeleton_path: String, clips: Dictionary) -> AnimationLibrary:
	var lib := AnimationLibrary.new()
	var sources: Dictionary = {}
	for key in clips.keys():
		var spec: Array = clips[key]
		var source_key: String = String(spec[0])
		if not sources.has(source_key):
			sources[source_key] = _load_source(source_key)
		var source_player: AnimationPlayer = sources[source_key]
		var clip_name: String = String(spec[1])
		if source_player == null or not source_player.has_animation(clip_name):
			push_warning("CharacterAnimations: clipe '%s' não encontrado em %s" % [clip_name, source_key])
			continue
		var anim := _extract_animation(source_player.get_animation(clip_name), skeleton_path)
		if anim == null:
			push_warning("CharacterAnimations: clipe '%s' sem trilhas de esqueleto" % clip_name)
			continue
		if spec.size() > 2:
			anim.loop_mode = Animation.LOOP_LINEAR if bool(spec[2]) else Animation.LOOP_NONE
		lib.add_animation(StringName(key), anim)
	for source_key in sources.keys():
		var src: AnimationPlayer = sources[source_key]
		if src != null:
			src.get_parent().free()
	return lib


static func _load_source(source_key: String) -> AnimationPlayer:
	var path := SOURCE_UAL1 if source_key == "ual1" else SOURCE_UAL2
	var packed := load(path) as PackedScene
	if packed == null:
		push_warning("CharacterAnimations: falha ao carregar %s" % path)
		return null
	var root := packed.instantiate()
	var player := _find_player(root)
	if player == null:
		root.free()
		return null
	# Mantém o nó raiz vivo preso ao AnimationPlayer para liberar depois.
	player.set_meta("source_root", root)
	return player


static func _find_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for child in node.get_children():
		var found := _find_player(child)
		if found != null:
			return found
	return null


static func _extract_animation(source: Animation, skeleton_path: String) -> Animation:
	var anim := source.duplicate(true) as Animation
	var keep_types := [Animation.TYPE_POSITION_3D, Animation.TYPE_ROTATION_3D, Animation.TYPE_SCALE_3D]
	for i in range(anim.get_track_count() - 1, -1, -1):
		var ttype := anim.track_get_type(i)
		var path := String(anim.track_get_path(i))
		if ttype in keep_types and path.begins_with(SOURCE_PREFIX + ":"):
			var bone := path.substr(SOURCE_PREFIX.length() + 1)
			anim.track_set_path(i, NodePath("%s:%s" % [skeleton_path, bone]))
		else:
			anim.remove_track(i)
	if anim.get_track_count() == 0:
		return null
	return anim
