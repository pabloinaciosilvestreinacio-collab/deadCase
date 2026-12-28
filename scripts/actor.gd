extends Area3D

@export_enum("employee", "injured_survivor") var actor_type: String = "employee"
@export var actor_id: String = "reception_employee"
@export var display_name: String = "Funcionário"

@onready var visual: Node3D = $Visual
@onready var human: Node3D = $Visual/HumanVisual
@onready var body_mesh: MeshInstance3D = $Visual/Body
@onready var vest_mesh: MeshInstance3D = $Visual/Vest
@onready var head_node: Node3D = $Visual/Head
@onready var left_arm: Node3D = $Visual/LeftArm
@onready var right_arm: Node3D = $Visual/RightArm
@onready var left_leg: Node3D = $Visual/LeftLeg
@onready var right_leg: Node3D = $Visual/RightLeg

var animation_time: float = 0.0

func _ready() -> void:
	add_to_group("interactables")
	collision_layer = 4
	collision_mask = 0
	monitoring = true
	if actor_type == "injured_survivor":
		# Visual diferenciado: camisa clara de paciente/estudante manchada de sangue e sem colete do hotel
		var patient_mat := StandardMaterial3D.new()
		patient_mat.albedo_color = Color(0.68, 0.65, 0.60, 1)
		patient_mat.roughness = 0.94
		body_mesh.material_override = patient_mat
		vest_mesh.visible = false
		var bandage_mat := StandardMaterial3D.new()
		bandage_mat.albedo_color = Color(0.64, 0.59, 0.50, 1)
		bandage_mat.roughness = 0.95
		var wrap := CylinderMesh.new()
		wrap.top_radius = 0.083
		wrap.bottom_radius = 0.083
		wrap.height = 0.14
		wrap.radial_segments = 16
		var bandage := MeshInstance3D.new()
		bandage.name = "Bandage"
		bandage.mesh = wrap
		bandage.material_override = bandage_mat
		bandage.position = Vector3(0, -0.30, 0)
		right_arm.add_child(bandage)
		var tag := visual.get_node_or_null("NameTag") as Node3D
		if tag != null:
			tag.visible = false
		# A maca está centrada na origem do ator, com topo a 0,82 m.
		# Posiciona o quadril na borda e deixa os pés fora da maca.
		visual.position = Vector3(0, -0.05, -0.56)
		left_leg.rotation.x = deg_to_rad(85.0)
		right_leg.rotation.x = deg_to_rad(85.0)
		left_leg.get_node("Knee").rotation.x = deg_to_rad(-85.0)
		right_leg.get_node("Knee").rotation.x = deg_to_rad(-85.0)
		left_arm.rotation = Vector3(deg_to_rad(-32.0), 0, deg_to_rad(-18.0))
		right_arm.rotation = Vector3(deg_to_rad(-44.0), 0, deg_to_rad(25.0))
	for mesh in visual.find_children("*", "MeshInstance3D", true, false):
		if not human.is_ancestor_of(mesh):
			mesh.visible = false
	for mesh in human.find_children("*", "MeshInstance3D", true, false):
		var part := str(mesh.name).to_lower()
		if part.begins_with("mochila") or part.begins_with("bolso") or part.begins_with("tampa") or part.begins_with("alca"):
			mesh.visible = false
		if actor_type == "injured_survivor" and part.begins_with("camisa"):
			var patient_cloth := StandardMaterial3D.new()
			patient_cloth.albedo_color = Color(0.53, 0.49, 0.40)
			patient_cloth.roughness = 0.94
			(mesh as MeshInstance3D).material_override = patient_cloth
	var ap := human.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if ap:
		var clip := "seated" if actor_type == "injured_survivor" else "idle"
		ap.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
		ap.play(clip)
	if actor_type == "injured_survivor":
		visual.position = Vector3(0, -0.13, -0.56)
	GameState.dialogue_choice_made.connect(_on_dialogue_choice)

func _process(delta: float) -> void:
	animation_time += delta
	if actor_type == "employee":
		visual.position.y = sin(animation_time * 2.2) * 0.018
		head_node.rotation.y = sin(animation_time * 0.85) * 0.18
		left_arm.rotation.x = -0.15 + sin(animation_time * 1.9) * 0.06
		right_arm.rotation.x = -0.15 - sin(animation_time * 1.9) * 0.06
	else:
		# Respiração pesada e tremor leve
		var breath: float = sin(animation_time * 2.6)
		body_mesh.scale = Vector3(1.0 + breath * 0.025, 1.0, 1.0 + breath * 0.04)
		head_node.rotation.x = 0.22 + breath * 0.04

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
