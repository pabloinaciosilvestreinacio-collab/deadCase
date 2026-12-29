extends Area3D

const SURVIVOR_BASE: PackedScene = preload("res://assets/characters/base/Superhero_Female_FullBody.gltf")
const SURVIVOR_TEXTURE: Texture2D = preload("res://assets/characters/variants/body_survivor.png")
const SURVIVOR_NORMAL: Texture2D = preload("res://assets/characters/variants/body_female_normal.png")
const SURVIVOR_ROUGHNESS: Texture2D = preload("res://assets/characters/variants/body_female_roughness.png")
const SURVIVOR_HAIR: PackedScene = preload("res://assets/characters/hair/Hair_Long.gltf")

const ACTOR_CLIPS: Dictionary = {
	"idle": ["ual1", "Idle", true],
	"talk": ["ual1", "Idle_Talking", true],
}
const SKELETON_PATH: String = "Visual/Model/Body/Armature/Skeleton3D"

@export_enum("employee", "injured_survivor") var actor_type: String = "employee"
@export var actor_id: String = "reception_employee"
@export var display_name: String = "Funcionário"

@onready var visual: Node3D = $Visual
@onready var model: Node3D = $Visual/Model
@onready var anim_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	add_to_group("interactables")
	collision_layer = 4
	collision_mask = 0
	monitoring = true
	_build_animations()
	if actor_type == "injured_survivor":
		# Sobrevivente ferida: corpo feminino, camisola de paciente manchada de sangue,
		# deitada de costas na maca da enfermaria (pivô do rig nos pés, por isso o offset).
		model.set("normal_texture", SURVIVOR_NORMAL)
		model.set("roughness_texture", SURVIVOR_ROUGHNESS)
		model.call("configure", SURVIVOR_BASE, SURVIVOR_TEXTURE, SURVIVOR_HAIR, Color(0.24, 0.18, 0.13))
		# Deitada de costas na maca (eixo longo da maca é X; pés em -X, cabeça em +X).
		visual.position = Vector3(-0.88, 0.90, 0.0)
		visual.rotation_degrees = Vector3(90.0, 90.0, 0.0)
		_play_anim("idle", 0.0, 0.6)
	else:
		_play_anim("talk", 0.0, 1.0)
	GameState.dialogue_choice_made.connect(_on_dialogue_choice)


func _build_animations() -> void:
	if anim_player == null:
		return
	if anim_player.has_animation_library(&""):
		anim_player.remove_animation_library(&"")
	anim_player.add_animation_library(&"", CharacterAnimations.build_library(SKELETON_PATH, ACTOR_CLIPS))


func _play_anim(name: String, blend: float = 0.2, speed: float = 1.0) -> void:
	if anim_player != null and anim_player.has_animation(name):
		anim_player.play(name, blend)
		anim_player.speed_scale = speed


func get_interaction_prompt() -> String:
	return "E — Falar com %s" % display_name

func interact(_player: Node = null) -> void:
	if actor_type == "injured_survivor" and GameState.survivor_decided:
		GameState.notify("A decisão sobre o sobrevivente já foi tomada.")
		return
	if actor_type == "employee":
		var trust: int = GameState.get_trust(actor_id)
		GameState.start_dialogue(actor_id, "%s  •  CONFIANÇA %d%%" % [display_name.to_upper(), trust],
			"O funcionário está pálido e tremendo atrás do balcão. Ele olha nervoso para a floresta antes de falar.",
			[
				{"id": "calm", "label": "Acalmá-lo e garantir que vai ajudar (+Confiança)"},
				{"id": "incident", "label": "O que aconteceu aqui?"},
				{"id": "students", "label": "Onde estão os estudantes e suprimentos?"},
				{"id": "leave", "label": "Encerrar conversa"}
			])
	else:
		var trust: int = GameState.get_trust(actor_id)
		var choices: Array = []
		if GameState.has_item("medkit") or GameState.has_item("bandage"):
			choices = [
				{"id": "help", "label": "Prestar primeiros socorros (consome item médico)"},
				{"id": "abandon", "label": "Deixá-lo para trás"}
			]
		else:
			choices = [
				{"id": "later", "label": "Prometer voltar com suprimentos (+Confiança)"},
				{"id": "abandon", "label": "Deixá-lo para trás"}
			]
		GameState.start_dialogue(actor_id, "%s  •  CONFIANÇA %d%%" % [display_name.to_upper(), trust],
			"O sobrevivente está ferido, consciente e com dificuldade para respirar. Ele segura o braço ensanguentado e pede ajuda.", choices)

func _on_dialogue_choice(selected_actor: String, choice_id: String) -> void:
	if selected_actor != actor_id:
		return
	if actor_type == "employee":
		if choice_id == "calm":
			GameState.add_trust(actor_id, 25)
			GameState.notify("Funcionário: 'Obrigado... tem uma pistola e um fusível trancados no depósito a leste.'")
		elif choice_id == "incident":
			GameState.employee_spoken = true
			GameState.add_trust(actor_id, 10)
			GameState.notify("Funcionário: 'Houve gritos perto da Cabana 07. A enfermeira levou alguns alunos para lá.'")
			GameState.set_objective("Investigue a Cabana 07 e encontre o prontuário D-02.")
		elif choice_id == "students":
			GameState.employee_spoken = true
			GameState.add_trust(actor_id, 10)
			GameState.notify("Funcionário: 'A enfermaria fica ao leste. No depósito você pode achar uma pistola e o fusível.'")
			GameState.set_objective("Investigue a Cabana 07 e encontre o prontuário D-02.")
	else:
		if choice_id == "help":
			var healing: int = GameState.use_medical_item()
			if healing > 0:
				GameState.resolve_survivor(true)
			else:
				GameState.notify("Você não tem suprimentos médicos.")
		elif choice_id == "abandon":
			GameState.resolve_survivor(false)
		elif choice_id == "later":
			GameState.add_trust(actor_id, 10)
			GameState.notify("O sobrevivente continua aguardando ajuda.")
