extends Area3D

@export_enum("item", "document", "generator", "extraction", "search", "radio", "distraction") var interaction_type: String = "search"
@export var display_name: String = "Objeto"
@export var item_id: String = ""
@export var item_kind: String = "key"
@export var quantity: int = 1
@export var document_id: String = ""
@export_multiline var document_title: String = ""
@export_multiline var document_content: String = ""
@export var visual_mesh: Mesh
@export var visual_material: Material

@onready var visual: MeshInstance3D = $Visual
var _label: Label3D
var _bob_time: float = 0.0
var _base_visual_y: float = 0.0
var _collected: bool = false
var _radio_audio: AudioStreamPlayer3D
var _next_signal_ms: int = 0

func _ready() -> void:
    add_to_group("interactables")
    collision_layer = 4
    collision_mask = 0
    monitoring = true
    monitorable = true
    _base_visual_y = visual.position.y
    if visual_mesh != null:
        visual.mesh = visual_mesh
    if visual_material != null:
        visual.material_override = visual_material
    if interaction_type == "distraction":
        visual.visible = false
        _radio_audio = AudioStreamPlayer3D.new()
        _radio_audio.stream = _make_radio_static()
        _radio_audio.max_distance = 20.0
        _radio_audio.volume_db = -5.0
        add_child(_radio_audio)
        return
    if interaction_type == "item":
        _build_pickup_model()
    elif visual_mesh == null:
        visual.visible = false
    _label = Label3D.new()
    _label.name = "WorldPromptLabel"
    _label.text = _short_label()
    _label.position = Vector3(0, 1.05, 0)
    _label.font_size = 48
    _label.pixel_size = 0.008
    _label.outline_size = 7
    _label.modulate = Color(1.0, 0.88, 0.58, 1.0)
    _label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    _label.visible = false
    add_child(_label)

func _process(delta: float) -> void:
    if _label != null:
        var player := get_tree().get_first_node_in_group("player")
        _label.visible = player != null and player.get("current_interactable") == self
    if interaction_type == "item" and not _collected:
        _bob_time += delta
        visual.position.y = _base_visual_y + sin(_bob_time * 2.3) * 0.07
        visual.rotate_y(delta * 0.45)

func _short_label() -> String:
    match item_id:
        "pistol": return "PISTOLA 9 MM"
        "ammo_9mm": return "MUNIÇÃO 9 MM"
        "fuse": return "FUSÍVEL"
        "medkit": return "KIT MÉDICO"
        "bandage": return "ATADURA"
    if interaction_type == "document":
        return document_id + "  •  DOCUMENTO"
    if interaction_type == "generator":
        return "PAINEL DO GERADOR"
    if interaction_type == "radio":
        return "RÁDIO"
    return display_name.to_upper()

func _build_pickup_model() -> void:
    visual.mesh = null
    var model := Node3D.new()
    model.name = "PickupModel"
    visual.add_child(model)
    var metal := _make_material(Color(0.12, 0.14, 0.15), 0.72, 0.34)
    var accent := _make_material(Color(0.78, 0.12, 0.07), 0.1, 0.58)
    var paper := _make_material(Color(0.77, 0.73, 0.59), 0.0, 0.9)
    var green := _make_material(Color(0.16, 0.32, 0.19), 0.1, 0.75)
    match item_id:
        "pistol":
            _add_box(model, "Slide", Vector3(0, 0.13, -0.03), Vector3(0.15, 0.13, 0.52), metal)
            _add_box(model, "Grip", Vector3(0, -0.015, 0.15), Vector3(0.13, 0.27, 0.16), metal, Vector3(deg_to_rad(12), 0, 0))
            _add_box(model, "Barrel", Vector3(0, 0.13, -0.31), Vector3(0.085, 0.075, 0.12), metal)
            _add_box(model, "TriggerGuard", Vector3(0, 0.015, 0.055), Vector3(0.09, 0.035, 0.09), accent)
            _add_box(model, "GripPanel", Vector3(0, -0.015, 0.17), Vector3(0.135, 0.20, 0.07), accent)
            _add_box(model, "FrontSight", Vector3(0, 0.205, -0.23), Vector3(0.045, 0.025, 0.055), paper)
        "ammo_9mm":
            _add_box(model, "AmmoBox", Vector3.ZERO, Vector3(0.42, 0.24, 0.34), green)
            _add_box(model, "AmmoLabel", Vector3(0, 0.126, 0), Vector3(0.25, 0.015, 0.17), paper)
        "fuse":
            var fuse_mesh := CylinderMesh.new()
            fuse_mesh.top_radius = 0.075
            fuse_mesh.bottom_radius = 0.075
            fuse_mesh.height = 0.42
            _add_mesh(model, "IndustrialFuse", fuse_mesh, Vector3.ZERO, accent, Vector3(deg_to_rad(90), 0, 0))
            _add_box(model, "FuseEndA", Vector3(0, 0, -0.21), Vector3(0.13, 0.13, 0.06), metal)
            _add_box(model, "FuseEndB", Vector3(0, 0, 0.21), Vector3(0.13, 0.13, 0.06), metal)
        "medkit":
            _add_box(model, "MedicalCase", Vector3.ZERO, Vector3(0.52, 0.29, 0.40), paper)
            _add_box(model, "RedCrossV", Vector3(0, 0.155, 0), Vector3(0.075, 0.018, 0.25), accent)
            _add_box(model, "RedCrossH", Vector3.ZERO + Vector3(0, 0.16, 0), Vector3(0.22, 0.018, 0.075), accent)
        "bandage":
            var roll := CylinderMesh.new()
            roll.top_radius = 0.18
            roll.bottom_radius = 0.18
            roll.height = 0.28
            _add_mesh(model, "BandageRoll", roll, Vector3.ZERO, paper)
            _add_box(model, "BandageTab", Vector3(0, 0.12, -0.14), Vector3(0.12, 0.035, 0.25), paper)
    # Broad amber marker makes pickups readable in clutter.
    var marker := CylinderMesh.new()
    marker.top_radius = 0.42
    marker.bottom_radius = 0.46
    marker.height = 0.035
    var marker_mat := _make_material(Color(0.78, 0.47, 0.12), 0.0, 0.48, true)
    _add_mesh(visual, "PickupMarker", marker, Vector3(0, -0.42, 0), marker_mat)

func _make_material(color: Color, metallic: float, roughness: float, emissive: bool = false) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.metallic = metallic
    material.roughness = roughness
    if emissive:
        material.emission_enabled = true
        material.emission = color * 0.65
    return material

func _add_box(parent: Node3D, node_name: String, pos: Vector3, dimensions: Vector3, material: Material, rot: Vector3 = Vector3.ZERO) -> MeshInstance3D:
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    return _add_mesh(parent, node_name, mesh, pos, material, rot)

func _add_mesh(parent: Node3D, node_name: String, mesh: Mesh, pos: Vector3, material: Material, rot: Vector3 = Vector3.ZERO) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    instance.mesh = mesh
    instance.position = pos
    instance.rotation = rot
    instance.material_override = material
    parent.add_child(instance)
    return instance

func _make_radio_static() -> AudioStreamWAV:
    var sample_rate := 22050
    var frames := int(sample_rate * 0.85)
    var data := PackedByteArray()
    data.resize(frames * 2)
    var rng := RandomNumberGenerator.new()
    rng.seed = 20031018
    var filtered := 0.0
    for i in range(frames):
        var t := float(i) / sample_rate
        filtered = lerpf(filtered, rng.randf_range(-1.0, 1.0), 0.38)
        var envelope := minf(1.0, t * 35.0) * minf(1.0, (0.85 - t) * 12.0)
        var pulse := 0.65 + 0.35 * sin(t * 43.0)
        data.encode_s16(i * 2, int(clampf(filtered * envelope * pulse, -1.0, 1.0) * 26000.0))
    var stream := AudioStreamWAV.new()
    stream.format = AudioStreamWAV.FORMAT_16_BITS
    stream.mix_rate = sample_rate
    stream.data = data
    return stream

func _signal_radio() -> void:
    var now := Time.get_ticks_msec()
    if now < _next_signal_ms:
        GameState.notify("O rádio precisa de alguns segundos antes de transmitir novamente.")
        return
    _next_signal_ms = now + 12000
    _radio_audio.play()
    for enemy in get_tree().get_nodes_in_group("infected"):
        if is_instance_valid(enemy) and enemy.has_method("hear_noise"):
            enemy.call("hear_noise", global_position, 12.0)
    GameState.notify("A estática do rádio ecoa pela recepção.")

func get_interaction_prompt() -> String:
    match interaction_type:
        "distraction": return "E — SINTONIZAR RÁDIO"
        "item": return "E — COLETAR %s" % display_name
        "document": return "E — LER %s" % display_name
        "generator": return "E — ATIVAR %s" % display_name
        "extraction": return "E — SOLICITAR EXTRAÇÃO"
        "radio": return "E — USAR RÁDIO DE EMERGÊNCIA"
        _: return "E — EXAMINAR %s" % display_name

func interact(_player: Node = null) -> void:
    if _collected:
        return
    match interaction_type:
        "distraction":
            _signal_radio()
        "item":
            if GameState.add_item(item_id, display_name, item_kind, quantity):
                _collected = true
                queue_free()
        "document":
            GameState.add_document(document_id, document_title, document_content)
            GameState.open_document(document_title, document_content)
        "generator":
            GameState.activate_generator()
        "extraction":
            GameState.finish_mission()
        "radio":
            if GameState.generator_restored:
                GameState.notify("Rádio transmitindo. A equipe de resgate recebeu suas coordenadas.")
            else:
                GameState.notify("Sem energia. Restaure o gerador primeiro.")
        "search":
            GameState.notify("%s. Nada mais foi encontrado." % display_name)
