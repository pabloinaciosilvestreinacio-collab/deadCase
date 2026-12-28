extends SceneTree

const REQUIRED := ["idle", "walk", "run", "crouch_idle", "crouch_walk",
	"aim", "strafe", "melee_1", "melee_2", "melee_3", "dodge",
	"infected_idle", "infected_walk", "seated", "death",
	"ual_idle", "ual_walk", "ual_run", "ual_crouch_walk", "ual_crouch_idle",
	"ual_jab", "ual_cross", "ual_push", "ual_roll", "ual_hit", "ual_death"]

func _initialize() -> void:
	call_deferred("check")

func check() -> void:
	var player: Node = load("res://scenes/player/Player.tscn").instantiate()
	root.add_child(player)
	await process_frame
	var human := player.get_node("HumanVisual") as Node3D
	var anim := human.find_child("AnimationPlayer", true, false) as AnimationPlayer
	var skeleton := human.find_child("Skeleton3D", true, false) as Skeleton3D
	var failures := 0
	if not anim or not skeleton:
		print("Esqueleto ou AnimationPlayer ausente")
		quit(1)
		return
	for clip in REQUIRED:
		if not anim.has_animation(clip):
			print("Ausente: ", clip)
			failures += 1
	print("Esqueleto ", skeleton.get_bone_count(), " ossos, ", REQUIRED.size(), " clipes verificados")
	quit(1 if failures else 0)

