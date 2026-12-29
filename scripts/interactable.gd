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
@export var compartment := ""
@export var required_case := ""
var _drawer: AnimatableBody3D
var _opened := false
var _opening := false
var _collected: bool = false
var _radio_audio: AudioStreamPlayer3D
var _next_signal_ms: int = 0

func _ready() -> void:
    add_to_group("interactables")
    collision_layer = 4
    collision_mask = 0
    monitoring = true
    monitorable = true
    if interaction_type == "radio" and has_node("Canal"):
        var channel := get_node("Canal") as Label3D
        channel.visible = GameState.generator_restored
        GameState.generator_changed.connect(channel.set_visible)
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
    if interaction_type == "item" or item_id == "field_book":
        _build_pickup_model()
        if not compartment.is_empty():
            _build_drawer()
    elif visual_mesh == null:
        visual.visible = false
    if item_id == "trace_north":
        _build_tracks()
    if interaction_type == "extraction":
        return  # A baliza sinaliza o local. O HUD já exibe a ação em foco.
    _label = Label3D.new()
    _label.name = "WorldPromptLabel"
    _label.text = _short_label() if not _drawer else "GAVETA"
    _label.position = Vector3(0, 1.05, 0)
    _label.font_size = 48
    _label.pixel_size = 0.0028
    _label.outline_size = 7
    _label.modulate = Color(1.0, 0.88, 0.58, 1.0)
    _label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    _label.visible = false
    add_child(_label)

func _process(delta: float) -> void:
    if _label != null:
        var player := get_tree().get_first_node_in_group("player")
        _label.visible = player != null and player.get("current_interactable") == self

func _build_drawer() -> void:
    var reach := BoxShape3D.new()
    reach.size = Vector3(.96, .38, .25)
    $CollisionShape3D.shape = reach
    _drawer = AnimatableBody3D.new()
    _drawer.name = "Gaveta"
    _drawer.collision_mask = 0
    add_child(_drawer)
    var collision := CollisionShape3D.new()
    var solid := BoxShape3D.new()
    solid.size = Vector3(.98,.28,.57)
    collision.shape = solid
    collision.position.z = -.25
    _drawer.add_child(collision)
    var oak := _make_material(Color(.56,.39,.25),0,.82)
    oak.albedo_texture = preload("res://assets/textures/polyhaven/weathered_planks_diff_1k.jpg")
    if required_case == "C":
        oak = _make_material(Color(.52,.64,.61),.24,.66)
        _clinic_details(oak)
    var brass := _make_material(Color(.52,.36,.19),.58,.48)
    _add_box(_drawer,"Frente",Vector3.ZERO,Vector3(.98,.34,.056),oak)
    _add_box(_drawer,"Fundo",Vector3(0,-.146,-.28),Vector3(.94,.035,.54),oak)
    _add_box(_drawer,"Traseira",Vector3(0,-.04,-.54),Vector3(.94,.22,.04),oak)
    for side in [-1,1]:
        _add_box(_drawer,"Guia",Vector3(.454*side,-.04,-.28),Vector3(.04,.22,.52),oak)
        _add_box(_drawer,"Suporte",Vector3(.119*side,-.044,.065),Vector3(.026,.032,.081),brass)
    _add_box(_drawer,"Puxador",Vector3(0,-.044,.103),Vector3(.264,.036,.031),brass)
    var plate := Label3D.new()
    plate.text = compartment
    plate.font_size = 44
    plate.pixel_size = .00195
    plate.position = Vector3(0,.067,.033)
    plate.modulate = Color(.94,.86,.68)
    _drawer.add_child(plate)
    visual.reparent(_drawer, false)
    visual.visible = false
    visual.position = Vector3(0,-.127,-.257)
    var model := visual.get_node("PickupModel") as Node3D
    model.scale = Vector3.ONE * .65
    match item_id:
        "pistol":
            model.rotation = Vector3(0,PI/2,PI/2)
            model.scale = Vector3.ONE * .54
            model.position.y = .045
        "ammo_9mm": model.position.y = .078
        "medkit": model.position.y = .094
        "bandage": model.position.y = .091
        "fuse":
            model.rotation.y = PI/2
            model.position.y = .052

func _clinic_details(enamel: Material) -> void:
    var frame := Node3D.new()
    frame.name = "ArmarioClinico"
    add_child(frame)
    var steel := _make_material(Color(.19,.24,.23),.54,.38)
    var paper := _make_material(Color(.78,.7,.49),0,.92)
    var glass := _make_material(Color(.34,.13,.044),.25,.29)
    var cap := _make_material(Color(.68,.65,.55),.52,.44)
    for y in [-.49,.81]:
        _add_box(frame,"Painel",Vector3(0,y,0),Vector3(.94,.6,.035),enamel)
        _add_box(frame,"Alça",Vector3(.32,y,.04),Vector3(.034,.24,.055),steel)
        for i in 3:
            _add_box(frame,"Respiro",Vector3(-.12,y+.13-.04*i,.021),Vector3(.38,.012,.012),steel)
    _add_box(frame,"Prateleira",Vector3(0,.2,.045),Vector3(.98,.035,.2),steel)
    for i in 4:
        var x := -.31+.16*i
        _cylinder(frame,"Frasco",.052,.16,Vector3(x,.298,.052),glass)
        _cylinder(frame,"Etiqueta",.053,.071,Vector3(x,.29,.052),paper)
        _cylinder(frame,"Tampa",.04,.024,Vector3(x,.389,.052),cap)
        var code := Label3D.new()
        code.text = "V-07" if i < 2 else "V-03"
        code.font_size = 32
        code.pixel_size = .00082
        code.modulate = Color(.08,.08,.07)
        code.outline_size = 0
        code.position = Vector3(x,.29,.106)
        frame.add_child(code)
    _add_box(_drawer,"Ficha",Vector3(.254,-.121,-.27),Vector3(.25,.009,.32),paper)
    for line in 6:
        _add_box(_drawer,"Linha",Vector3(.254,-.115,-.38+.035*line),Vector3(.18,.002,.005),steel)


func restore_drawer(empty: bool) -> void:
    _opened = true
    _drawer.position.z = .62
    visual.visible = not empty
    _label.text = _short_label()
    if empty:
        _leave_empty_drawer()
        queue_free()


func _leave_empty_drawer() -> void:
    GameState.collected_drawers[str(name)] = true
    visual.visible = false
    _drawer.reparent(get_parent())
    if has_node("ArmarioClinico"):
        $ArmarioClinico.reparent(get_parent())
    visual.queue_free()


func _open_drawer(player: Node) -> void:
    if _opening:
        return
    if player is Node3D:
        var local := to_local((player as Node3D).global_position)
        if absf(local.x) < .88 and local.z < 1.08:
            GameState.notify("Dê um passo para trás para abrir a gaveta.")
            return
    _opening = true
    var tween := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
    tween.tween_property(_drawer,"position:z",.62,.42).set_trans(Tween.TRANS_SINE)
    await tween.finished
    _opened = true
    _opening = false
    visual.visible = true
    _label.text = _short_label()
    if is_instance_valid(player) and player.get("current_interactable") == self:
        var ui := get_tree().get_first_node_in_group("game_ui")
        if ui:
            ui.call("show_interaction_prompt",get_interaction_prompt())

func _short_label() -> String:
    match item_id:
        "key_07": return "CHAVE 07"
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
        "field_book":
            _add_box(model,"Capa",Vector3(0,.022,0),Vector3(.36,.044,.48),green)
            _add_box(model,"Páginas",Vector3(.008,.023,0),Vector3(.355,.028,.46),paper)
            _add_box(model,"Etiqueta",Vector3(0,.046,-.05),Vector3(.27,.005,.127),paper)
            var title := Label3D.new()
            title.text = "FIELD TRIP"
            title.font_size = 45
            title.pixel_size = .00095
            title.outline_size = 0
            title.modulate = Color(.09,.11,.10)
            title.position = Vector3(0,.051,-.05)
            title.rotation.x = -PI/2
            model.add_child(title)
            for i in 8:
                _add_box(model,"Espiral",Vector3(-.18,.025,-.193+i*.055),Vector3(.046,.05,.009),metal)
        "key_07":
            var gold := _make_material(Color(.74,.51,.22),.62,.38)
            _add_box(model,"Ficha",Vector3(.13,.01,0),Vector3(.37,.016,.47),paper)
            _add_box(model,"Etiqueta",Vector3(.13,.029,.06),Vector3(.15,.022,.22),green)
            _cylinder(model,"Cabeça",.063,.023,Vector3(0,.027,0),gold)
            _add_box(model,"Chave",Vector3(-.114,.027,0),Vector3(.19,.022,.04),gold)
            for offset in [-.193,-.147]:
                _add_box(model,"Dente",Vector3(offset,.027,.033),Vector3(.024,.022,.049),gold)
            var tag := Label3D.new()
            tag.text = "07"
            tag.rotation.x = -PI/2
            tag.font_size = 48
            tag.pixel_size = .0018
            tag.position = Vector3(.13,.045,.06)
            model.add_child(tag)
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
            _cylinder(model,"Cerâmica",.071,.39,Vector3.ZERO,paper,PI/2)
            for side in [-1,1]:
                _cylinder(model,"Terminal",.081,.068,Vector3(0,0,side*.194),metal,PI/2)
                _cylinder(model,"Anel",.074,.019,Vector3(0,0,side*.127),accent,PI/2)
            _add_box(model,"Etiqueta",Vector3(0,.069,0),Vector3(.067,.006,.145),green)
        "medkit":
            # Estojo de lona com cantos arredondados e vivo contrastante.
            for y in [-.07,.07]:
                _add_box(model,"Corpo",Vector3(0,y,0),Vector3(.42,.142,.4),green)
                _add_box(model,"Lateral",Vector3(0,y,0),Vector3(.52,.14,.3),green)
                for x in [-.21,.21]:
                    for z in [-.15,.15]:
                        _cylinder(model,"Canto",.05,.14,Vector3(x,y,z),green)
            _add_box(model,"Fecho",Vector3.ZERO,Vector3(.53,.018,.356),metal)
            _add_box(model,"Faixa",Vector3(0,.146,0),Vector3(.195,.01,.19),paper)
            _add_box(model,"CruzV",Vector3(0,.155,0),Vector3(.045,.01,.144),accent)
            _add_box(model,"CruzH",Vector3(0,.156,0),Vector3(.144,.01,.045),accent)
            for x in [-.085,.085]:
                _add_box(model,"Alça",Vector3(x,0,.23),Vector3(.022,.03,.074),metal)
            _add_box(model,"Pega",Vector3(0,0,.26),Vector3(.19,.032,.024),metal)
        "bandage":
            _cylinder(model,"Gaze",.15,.28,Vector3.ZERO,paper)
            _cylinder(model,"Miolo",.052,.283,Vector3.ZERO,metal)
            _cylinder(model,"Etiqueta",.152,.066,Vector3.ZERO,green)
            for radius in [.064,.09,.116,.142]:
                var ring := TorusMesh.new()
                ring.inner_radius = radius-.002
                ring.outer_radius = radius+.002
                ring.rings = 24
                ring.ring_segments = 6
                _add_mesh(model,"Camada",ring,Vector3(0,.14,0),paper)
            _add_box(model,"Ponta",Vector3(.15,0,.096),Vector3(.008,.27,.18),paper,Vector3(0,.15,0))

func _cylinder(parent: Node3D, part: String, radius: float, height: float, point: Vector3, mat: Material, tilt := 0.0) -> void:
    var cylinder := CylinderMesh.new()
    cylinder.radial_segments = 20
    cylinder.rings = 1
    cylinder.top_radius = radius
    cylinder.bottom_radius = radius
    cylinder.height = height
    _add_mesh(parent,part,cylinder,point,mat,Vector3(tilt,0,0))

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
    if _drawer and not _opened:
        if required_case != "" and not GameState.conclusions.has(required_case):
            return "E — CONFERIR RESERVAS" if required_case == "A" else "E — CONFERIR FICHAS CLÍNICAS"
        return "E — ABRIR GAVETA"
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
            if _drawer and not _opened:
                if required_case != "" and not GameState.conclusions.has(required_case):
                    if required_case == "A":
                        GameState.inspect_reservation()
                        return
                    GameState.review_case(required_case)
                    if not GameState.modal_open:
                        GameState.notify("Compare a ficha da Cabana 07 com o registro do posto médico.")
                    return
                _open_drawer(_player)
                return
            if GameState.add_item(item_id, display_name, item_kind, quantity):
                if _drawer:
                    _leave_empty_drawer()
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
            GameState.use_radio()
        "search":
            if item_id == "luggage_tag":
                GameState.luggage_seen = true
                GameState.open_journal_document(document_id)
                return
            if item_id == "trace_north":
                GameState.trail_seen = true
                GameState.open_journal_document(document_id)
                return
            if item_id == "field_book":
                if not _opened:
                    _open_drawer(_player)
                    return
                GameState.notebook_seen = true
                GameState.open_journal_document(document_id)
                return
            GameState.notify("%s. Nada mais foi encontrado." % display_name)

func _build_tracks() -> void:
    # Um único lote para as marcas de sola que cruzam a curva.
    var marks := MultiMesh.new()
    marks.transform_format = MultiMesh.TRANSFORM_3D
    var tread := SphereMesh.new()
    tread.radial_segments = 10
    tread.rings = 4
    tread.material = _make_material(Color("765437"),0.0,.45)
    marks.mesh = tread
    marks.instance_count = 20
    var heading := Basis(Vector3.UP,1.0)
    for step in 4:
        var side := 1 if step%2 else -1
        var origin := heading*Vector3(.09*side,0,(1.5-step)*.54)
        var turn := Basis(Vector3.UP,1.0-.16*side)
        for row in 5:
            var point := origin+turn*Vector3(0,0,[-.114,-.073,-.033,.058,.098][row])
            var width := [.094,.122,.112,.085,.078][row] as float
            marks.set_instance_transform(step*5+row,Transform3D(turn.scaled_local(Vector3(width,.012,.047)),point))
    var prints := MultiMeshInstance3D.new()
    prints.multimesh = marks
    prints.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
    add_child(prints)
