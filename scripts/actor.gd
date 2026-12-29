extends Area3D

@export_enum("employee", "injured_survivor") var actor_type: String = "employee"
@export var actor_id: String = "reception_employee"
@export var display_name: String = "Funcionário"

@onready var visual: Node3D = $Visual
@export var employee_model: PackedScene
var human: Node3D
class Olhar extends SkeletonModifier3D:
	var yaw := 0.0
	var head := -1

	func _process_modification() -> void:
		var rig := get_skeleton()
		if head < 0:
			head = rig.find_bone("head")
		if head < 0:
			return
		var pose := rig.get_bone_global_pose(head)
		var axis := (rig.global_basis.inverse() * Vector3.UP).normalized()
		pose.basis = Basis(axis,yaw) * pose.basis
		rig.set_bone_global_pose(head,pose)

var glance: Olhar
var observer: Node3D

func _ready() -> void:
	var model := preload("res://assets/characters/paciente/paciente.glb") if actor_type == "injured_survivor" else employee_model
	human = model.instantiate() as Node3D
	human.name = "HumanVisual"
	human.rotation.y = PI if actor_type == "injured_survivor" else 0.0
	visual.add_child(human)
	add_to_group("interactables")
	collision_layer = 4
	collision_mask = 0
	monitoring = true
	for mesh in visual.find_children("*", "MeshInstance3D", true, false):
		if not human.is_ancestor_of(mesh):
			mesh.visible = false
	for mesh in human.find_children("*", "MeshInstance3D", true, false):
		var part := str(mesh.name).to_lower()
		if part.begins_with("mochila") or part.begins_with("bolso") or part.begins_with("tampa") or part.begins_with("alca"):
			mesh.visible = false
	var ap := human.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if ap:
		var clip := "seated" if actor_type == "injured_survivor" else "idle"
		ap.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
		ap.play(clip)
	if actor_type == "injured_survivor":
		visual.position = Vector3(0, -0.13, -0.56)
	else:
		var skeleton := human.find_child("Skeleton3D",true,false) as Skeleton3D
		if skeleton:
			glance = Olhar.new()
			skeleton.add_child(glance)
	GameState.dialogue_choice_made.connect(_on_dialogue_choice)

func _process(delta: float) -> void:
	if not glance:
		return
	if not is_instance_valid(observer):
		observer = get_tree().get_first_node_in_group("player") as Node3D
		if not observer:
			return
	var offset := to_local(observer.global_position)
	var target := 0.0
	if offset.z > .2 and offset.length_squared() < 12.25:
		target = clampf(atan2(offset.x,offset.z),-.48,.48)
	glance.yaw = move_toward(glance.yaw,target,delta*1.25)

func get_interaction_prompt() -> String:
	return "E — Falar com %s" % display_name

func interact(_player: Node = null) -> void:
	if actor_type == "injured_survivor" and GameState.survivor_decided:
		GameState.notify("A decisão sobre o sobrevivente já foi tomada.")
		return
	if actor_type == "employee":
		var trust: int = GameState.get_trust(actor_id)
		GameState.start_dialogue(actor_id, "%s  •  CONFIANÇA %d%%" % [display_name.to_upper(), trust],
			"Ao ouvir a pergunta sobre o hospital, ele hesita. Desvia os olhos para o balcão." if GameState.conclusions.has("D") else "O funcionário está pálido e tremendo atrás do balcão. Ele olha nervoso para a floresta antes de falar.",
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
