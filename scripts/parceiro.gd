extends CharacterBody3D

# A aproximação fica junto à entrada e fora do eixo da escada.
@onready var anim := $Uniforme.find_child("AnimationPlayer", true, false) as AnimationPlayer
var arrived := false

func _ready() -> void:
	for clip in ["idle", "walk"]:
		anim.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
	anim.play("walk")
	anim.speed_scale = 0.82


func _physics_process(delta: float) -> void:
	if arrived:
		return
	velocity = Vector3(0, velocity.y - 20.0 * delta, -1.14)
	move_and_slide()
	if global_position.z <= 25.6 or is_on_wall():
		arrived = true
		velocity = Vector3.ZERO
		anim.speed_scale = 0.62
		anim.play("idle", 0.24)
		create_tween().tween_property(self, "rotation:y", -0.29, 0.6)
