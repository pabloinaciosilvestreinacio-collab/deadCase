extends CanvasLayer

const Checkpoint = preload("res://scripts/checkpoint.gd")
var restore_buttons: Array[Button] = []

const ALL_DOCS := [
	{"id": "D-01", "title": "Registro de Hóspedes"},
	{"id": "D-02", "title": "Ficha do Voluntário 07"},
	{"id": "D-03", "title": "Registro Administrativo"},
	{"id": "D-04", "title": "Controle de Acesso"},
	{"id": "D-05", "title": "Bilhete da Enfermeira"},
	{"id": "D-06", "title": "Registro de Comunicação"}
]

const ITEM_DESCRIPTIONS := {
	"key_07": "Chave da entrada da Cabana 07. A ficha não registra os nomes dos hóspedes.",
	"pistol": "Pistola semiautomática 9 mm de serviço. Confiável em combate curto e médio. Use botão direito para mirar e esquerdo para disparar.",
	"ammo_9mm": "Cartuchos 9×19 mm. Recursos limitados — prefira furtividade ou tiros precisos.",
	"medkit": "Kit médico completo. Restaura +50 de saúde. Também pode ser usado para estabilizar o sobrevivente ferido.",
	"bandage": "Atadura esterilizada. Restaura +20 de saúde ou estanca ferimentos leves.",
	"fuse": "Fusível industrial de alta corrente. Necessário para restaurar o painel do gerador.",
	"service_key": "Chave de serviço do Pinewood Eco Resort. Dá acesso às áreas restritas."
}

var root_control: Control
var objective_box: PanelContainer
var objective_label: Label
var health_bar: ProgressBar
var health_value_label: Label
var stamina_bar: ProgressBar
var stance_label: Label
var flashlight_label: Label
var med_count_label: Label
var weapon_card: PanelContainer
var weapon_name_label: Label
var ammo_mag_label: Label
var ammo_res_label: Label
var prompt_panel: PanelContainer
var prompt_label: Label
var aim_reticle: Control
var hitmarker_label: Label
var message_panel: PanelContainer
var message_label: Label
var sector_banner: PanelContainer
var sector_banner_label: Label
var damage_vignette: ColorRect
var minimap_control: Control
var controls_hint: Label

var inventory_panel: PanelContainer
var inventory_grid: GridContainer
var inventory_capacity_label: Label
var inventory_detail_title: Label
var inventory_detail_desc: Label
var inventory_actions_box: HBoxContainer
var inventory_trust_label: Label
var selected_slot_index: int = 0

const Dossier = preload("res://scripts/dossie.gd")
var journal_pages: Array[Control] = []
var journal_tabs: Array[Button] = []
var journal_map: Control
var timeline_label: Label
var case_list: VBoxContainer
var journal_panel: PanelContainer
var journal_list: VBoxContainer
var journal_preview_title: Label
var journal_preview_body: Label
var journal_open_btn: Button
var journal_progress_label: Label
var selected_doc_id: String = ""

var document_panel: PanelContainer
var document_title_label: Label
var document_content_label: Label
var dialogue_panel: PanelContainer
var dialogue_title_label: Label
var dialogue_body_label: Label
var dialogue_buttons: VBoxContainer
var confirm_panel: PanelContainer
var pause_panel: PanelContainer
var end_panel: PanelContainer
var start_panel: PanelContainer
var start_view: TextureRect
var start_body: Label
var start_options: VBoxContainer
var menu_back: Button
var shared_settings: VBoxContainer
var settings_slot: VBoxContainer
var pause_slot: VBoxContainer
var death_panel: PanelContainer

var current_modal: Control = null
var mission_started: bool = false
var message_expiry: int = 0
var hitmarker_timer: float = 0.0
var damage_flash: float = 0.0
var sector_fade_timer: float = 0.0
var _health_ratio: float = 1.0

func _ready() -> void:
	add_to_group("game_ui")
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_ui()
	GameState.inventory_changed.connect(_on_inventory_changed)
	GameState.journal_changed.connect(_on_journal_changed)
	GameState.objective_changed.connect(_on_objective_changed)
	GameState.message_requested.connect(_on_message_requested)
	GameState.document_opened.connect(_on_document_opened)
	GameState.dialogue_opened.connect(_on_dialogue_opened)
	GameState.dialogue_closed.connect(_on_dialogue_closed)
	GameState.mission_finished.connect(_on_mission_finished)
	GameState.trust_changed.connect(func(_id, _v): _refresh_trust_labels())
	_on_inventory_changed(GameState.inventory)
	_on_journal_changed(GameState.documents)
	_on_objective_changed(GameState.objective_text)
	_show_start_screen()
	if not GameState.pending_checkpoint.is_empty():
		call_deferred("_restore_mission")

var full_hud := false
var objective_time := 8.0
var vitals_time := 0.0
var ammo_time := 0.0
var vitals: Control


func _process(delta: float) -> void:
	if mission_started and current_modal == null:
		objective_time = maxf(0, objective_time - delta)
		vitals_time = maxf(0, vitals_time - delta)
		ammo_time = maxf(0, ammo_time - delta)
		objective_box.visible = full_hud or objective_time > 0
		weapon_card.visible = full_hud or ammo_time > 0
		vitals.visible = full_hud or vitals_time > 0 or _health_ratio < .35 or stamina_bar.value < 99
		minimap_control.visible = full_hud
		controls_hint.visible = full_hud
	if message_expiry > 0 and Time.get_ticks_msec() > message_expiry:
		message_panel.hide()
		message_expiry = 0
	if hitmarker_timer > 0.0:
		hitmarker_timer = maxf(hitmarker_timer - delta, 0.0)
		hitmarker_label.visible = hitmarker_timer > 0.0
		hitmarker_label.modulate.a = clampf(hitmarker_timer * 6.0, 0.0, 1.0)
	if damage_flash > 0.0:
		damage_flash = maxf(damage_flash - delta * 2.4, 0.0)
	var low_hp_pulse: float = (0.14 + sin(Time.get_ticks_msec() * 0.005) * 0.08) if _health_ratio < 0.35 else 0.0
	damage_vignette.color = Color(0.65, 0.04, 0.03, maxf(damage_flash * 0.42, low_hp_pulse))
	if sector_fade_timer > 0.0:
		sector_fade_timer = maxf(sector_fade_timer - delta, 0.0)
		var alpha: float = 1.0 if sector_fade_timer > 0.9 else clampf(sector_fade_timer / 0.9, 0.0, 1.0)
		sector_banner.modulate.a = alpha
		if sector_fade_timer <= 0.0:
			sector_banner.hide()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		var key_event := event as InputEventKey
		if current_modal in [end_panel, death_panel] and key_event.keycode in [KEY_J, KEY_TAB]:
			get_viewport().set_input_as_handled()
			return
		if current_modal == dialogue_panel and key_event.keycode in [KEY_ESCAPE, KEY_J, KEY_TAB]:
			GameState.close_dialogue()
			if key_event.keycode == KEY_ESCAPE:
				get_viewport().set_input_as_handled()
				return
		if key_event.keycode == KEY_ESCAPE:
			if current_modal == confirm_panel:
				_show_pause()
				get_viewport().set_input_as_handled()
				return
			if current_modal == start_panel:
				_start_page(0)
				get_viewport().set_input_as_handled()
				return
			if current_modal == death_panel or current_modal == end_panel:
				get_viewport().set_input_as_handled()
				return
			if current_modal != null:
				_close_modal()
			else:
				_show_pause()
			get_viewport().set_input_as_handled()
		elif key_event.keycode == KEY_TAB and mission_started:
			if current_modal == inventory_panel:
				_close_modal()
			else:
				_show_inventory()
			get_viewport().set_input_as_handled()
		elif key_event.keycode == KEY_J and mission_started:
			if current_modal == journal_panel:
				_close_modal()
			else:
				_show_journal()
			get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and not GameState.modal_open:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_LEFT and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _build_ui() -> void:
	root_control = Control.new()
	root_control.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root_control.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root_control)

	# Vinheta sutil de dano / vida baixa
	damage_vignette = ColorRect.new()
	damage_vignette.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	damage_vignette.color = Color(0.65, 0.04, 0.03, 0.0)
	damage_vignette.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(damage_vignette)

	# --- HUD SUPERIOR ESQUERDO: OBJETIVO (ESTILO TLOU PS4) ---
	objective_box = PanelContainer.new()
	objective_box.position = Vector2(22, 18)
	objective_box.custom_minimum_size = Vector2(360, 0)
	objective_box.add_theme_stylebox_override("panel", _glass_style(Color(0.03, 0.04, 0.05, 0.68), Color(0.84, 0.52, 0.22, 0.90), 3, 0, 0, 0))
	objective_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(objective_box)
	var obj_v := VBoxContainer.new()
	obj_v.add_theme_constant_override("separation", 2)
	objective_box.add_child(obj_v)
	var obj_header := HBoxContainer.new()
	obj_header.add_theme_constant_override("separation", 7)
	obj_v.add_child(obj_header)
	var obj_icon := TextureRect.new()
	obj_icon.texture = preload("res://assets/ui/icons/objetivo.svg")
	obj_icon.custom_minimum_size = Vector2(17, 17)
	obj_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	obj_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	obj_header.add_child(obj_icon)
	obj_header.add_child(_label("OBJETIVO ATUAL", 11, Color(0.92, 0.62, 0.28)))
	objective_label = _label("Entre na recepção e fale com o funcionário.", 15, Color(0.95, 0.94, 0.90))
	objective_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective_label.custom_minimum_size = Vector2(320, 0)
	obj_v.add_child(objective_label)

	# --- MINIMAPA (CANTO SUPERIOR DIREITO) ---
	minimap_control = Control.new()
	minimap_control.set_script(load("res://scripts/minimap.gd"))
	minimap_control.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	minimap_control.position = Vector2(-304, 16)
	minimap_control.size = Vector2(286, 244)
	root_control.add_child(minimap_control)

	# --- BANNER DE SETOR (FADE-IN AO ENTRAR EM ÁREA) ---
	sector_banner = PanelContainer.new()
	sector_banner.set_anchors_preset(Control.PRESET_CENTER_TOP)
	sector_banner.position = Vector2(-180, 46)
	sector_banner.custom_minimum_size = Vector2(360, 48)
	sector_banner.add_theme_stylebox_override("panel", _glass_style(Color(0.02, 0.03, 0.035, 0.78), Color(0.84, 0.52, 0.22, 0.85), 0, 0, 2, 0))
	sector_banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(sector_banner)
	sector_banner_label = _label("— RECEPÇÃO —", 22, Color(0.95, 0.92, 0.84))
	sector_banner_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sector_banner.add_child(sector_banner_label)
	sector_banner.hide()

	# --- HUD INFERIOR ESQUERDO: SAÚDE, POSTURA, LANTERNA, CURA ---
	var vitals_panel := PanelContainer.new()
	vitals_panel.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	vitals_panel.position = Vector2(22, -118)
	vitals_panel.custom_minimum_size = Vector2(290, 82)
	vitals_panel.add_theme_stylebox_override("panel", _glass_style(Color(0.025, 0.032, 0.04, 0.78), Color(0.45, 0.52, 0.52, 0.55), 3, 0, 0, 0))
	vitals_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	vitals_panel.name = "VitalsPanel"
	vitals = vitals_panel
	root_control.add_child(vitals_panel)
	var vitals_v := VBoxContainer.new()
	vitals_v.add_theme_constant_override("separation", 5)
	vitals_panel.add_child(vitals_v)
	var hp_header := HBoxContainer.new()
	vitals_v.add_child(hp_header)
	var hp_icon := TextureRect.new()
	hp_icon.texture = preload("res://assets/ui/icons/saude.svg")
	hp_icon.custom_minimum_size = Vector2(17, 17)
	hp_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	hp_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	hp_header.add_child(hp_icon)
	var hp_title := _label("SAÚDE", 11, Color(0.76, 0.82, 0.80))
	hp_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hp_header.add_child(hp_title)
	health_value_label = _label("100%", 12, Color(0.94, 0.96, 0.92))
	hp_header.add_child(health_value_label)

	health_bar = ProgressBar.new()
	health_bar.min_value = 0
	health_bar.max_value = 100
	health_bar.value = 100
	health_bar.show_percentage = false
	health_bar.custom_minimum_size = Vector2(260, 12)
	health_bar.add_theme_stylebox_override("background", _flat_box(Color(0.10, 0.12, 0.13, 0.95), Color(0.32, 0.36, 0.36, 0.5), 1, 2))
	health_bar.add_theme_stylebox_override("fill", _flat_box(Color(0.28, 0.68, 0.42, 0.98), Color(0, 0, 0, 0), 0, 2))
	vitals_v.add_child(health_bar)

	stamina_bar = ProgressBar.new()
	stamina_bar.min_value = 0
	stamina_bar.max_value = 100
	stamina_bar.value = 100
	stamina_bar.show_percentage = false
	stamina_bar.custom_minimum_size = Vector2(260, 5)
	stamina_bar.add_theme_stylebox_override("background", _flat_box(Color(0.08, 0.10, 0.11, 0.9), Color(0, 0, 0, 0), 0, 1))
	stamina_bar.add_theme_stylebox_override("fill", _flat_box(Color(0.92, 0.72, 0.26, 0.95), Color(0, 0, 0, 0), 0, 1))
	vitals_v.add_child(stamina_bar)

	var sub_row := HBoxContainer.new()
	sub_row.add_theme_constant_override("separation", 14)
	vitals_v.add_child(sub_row)
	stance_label = _label("EM PÉ", 11, Color(0.84, 0.86, 0.80))
	sub_row.add_child(stance_label)
	flashlight_label = _label("[F] LUZ ON", 11, Color(0.96, 0.80, 0.36))
	sub_row.add_child(flashlight_label)
	med_count_label = _label("[H] CURA: 0", 11, Color(0.84, 0.44, 0.40))
	sub_row.add_child(med_count_label)

	controls_hint = _label("WASD mover • SHIFT correr • CTRL agachar • V/Q golpe • C esquivar • RMB mirar • LMB atirar • F lanterna • TAB inventário • J diário", 11, Color(0.76, 0.78, 0.75, 0.82))
	controls_hint.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	controls_hint.position = Vector2(22, -26)
	controls_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(controls_hint)

	# --- HUD INFERIOR DIREITO: ARMA E MUNIÇÃO (ESTILO TLOU PS4) ---
	weapon_card = PanelContainer.new()
	weapon_card.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	weapon_card.position = Vector2(-232, -118)
	weapon_card.custom_minimum_size = Vector2(210, 82)
	weapon_card.add_theme_stylebox_override("panel", _glass_style(Color(0.025, 0.032, 0.04, 0.80), Color(0.84, 0.52, 0.22, 0.85), 0, 3, 0, 0))
	weapon_card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(weapon_card)
	var wc_v := VBoxContainer.new()
	wc_v.add_theme_constant_override("separation", 2)
	weapon_card.add_child(wc_v)
	weapon_name_label = _label("DESARMADO", 11, Color(0.86, 0.62, 0.30))
	weapon_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	wc_v.add_child(weapon_name_label)
	var ammo_row := HBoxContainer.new()
	ammo_row.alignment = BoxContainer.ALIGNMENT_END
	ammo_row.add_theme_constant_override("separation", 6)
	wc_v.add_child(ammo_row)
	ammo_mag_label = _label("--", 34, Color(0.96, 0.95, 0.91))
	ammo_row.add_child(ammo_mag_label)
	ammo_res_label = _label("| --", 20, Color(0.68, 0.72, 0.70))
	ammo_res_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ammo_row.add_child(ammo_res_label)

	# --- RETÍCULO DINÂMICO E HITMARKER ---
	aim_reticle = Control.new()
	aim_reticle.set_anchors_preset(Control.PRESET_CENTER)
	aim_reticle.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(aim_reticle)
	var r_dot := _label("┼", 26, Color(0.96, 0.96, 0.92, 0.92))
	r_dot.position = Vector2(-13, -19)
	aim_reticle.add_child(r_dot)
	aim_reticle.hide()

	hitmarker_label = _label("×", 34, Color(1.0, 0.28, 0.20, 0.95))
	hitmarker_label.set_anchors_preset(Control.PRESET_CENTER)
	hitmarker_label.position = Vector2(-11, -24)
	hitmarker_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hitmarker_label.hide()
	root_control.add_child(hitmarker_label)

	# --- PROMPT DE INTERAÇÃO ---
	prompt_panel = PanelContainer.new()
	prompt_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	prompt_panel.position = Vector2(-190, -138)
	prompt_panel.custom_minimum_size = Vector2(380, 40)
	prompt_panel.add_theme_stylebox_override("panel", _flat_box(Color(0.03, 0.04, 0.045, 0.88), Color(0.86, 0.56, 0.24, 0.92), 2, 4))
	prompt_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(prompt_panel)
	prompt_label = _label("", 15, Color(0.98, 0.94, 0.84))
	prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt_panel.add_child(prompt_label)
	prompt_panel.hide()

	# --- NOTIFICAÇÃO (TOAST) ---
	message_panel = PanelContainer.new()
	message_panel.set_anchors_preset(Control.PRESET_CENTER_TOP)
	message_panel.position = Vector2(-280, 106)
	message_panel.custom_minimum_size = Vector2(560, 0)
	message_panel.add_theme_stylebox_override("panel", _flat_box(Color(0.025, 0.035, 0.042, 0.86), Color(0.55, 0.58, 0.55, 0.65), 1, 3))
	message_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_control.add_child(message_panel)
	message_label = _label("", 14, Color(0.96, 0.90, 0.72))
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_panel.add_child(message_label)
	message_panel.hide()

	# --- INVENTÁRIO ESTILO RESIDENT EVIL 2 (GRADE 4x2) ---
	inventory_panel = _make_center_panel(Vector2(780, 470))
	root_control.add_child(inventory_panel)
	var inv_root := VBoxContainer.new()
	inv_root.add_theme_constant_override("separation", 12)
	inventory_panel.add_child(inv_root)
	var inv_header := HBoxContainer.new()
	inv_root.add_child(inv_header)
	var inv_t := _label("INVENTÁRIO TÁTICO", 22, Color(0.96, 0.94, 0.88))
	inv_t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inv_header.add_child(inv_t)
	inventory_capacity_label = _label("0 / 8 SLOTS", 14, Color(0.88, 0.60, 0.28))
	inv_header.add_child(inventory_capacity_label)
	inv_root.add_child(_divider())

	var inv_split := HBoxContainer.new()
	inv_split.add_theme_constant_override("separation", 18)
	inv_split.size_flags_vertical = Control.SIZE_EXPAND_FILL
	inv_root.add_child(inv_split)

	inventory_grid = GridContainer.new()
	inventory_grid.columns = 4
	inventory_grid.add_theme_constant_override("h_separation", 8)
	inventory_grid.add_theme_constant_override("v_separation", 8)
	inv_split.add_child(inventory_grid)

	var detail_card := PanelContainer.new()
	detail_card.custom_minimum_size = Vector2(260, 250)
	detail_card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	detail_card.add_theme_stylebox_override("panel", _flat_box(Color(0.045, 0.055, 0.065, 0.92), Color(0.32, 0.36, 0.38, 0.7), 1, 4))
	inv_split.add_child(detail_card)
	var dv := VBoxContainer.new()
	dv.add_theme_constant_override("separation", 10)
	detail_card.add_child(dv)
	inventory_detail_title = _label("Selecione um slot", 17, Color(0.95, 0.82, 0.46))
	dv.add_child(inventory_detail_title)
	inventory_detail_desc = _label("Clique em qualquer item para inspecionar, usar ou descartar.", 13, Color(0.82, 0.84, 0.82))
	inventory_detail_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	inventory_detail_desc.size_flags_vertical = Control.SIZE_EXPAND_FILL
	dv.add_child(inventory_detail_desc)
	inventory_actions_box = HBoxContainer.new()
	inventory_actions_box.add_theme_constant_override("separation", 8)
	dv.add_child(inventory_actions_box)

	inv_root.add_child(_divider())
	var inv_foot := HBoxContainer.new()
	inv_root.add_child(inv_foot)
	inventory_trust_label = _label("CONFIANÇA — Funcionário: 50%  •  Sobrevivente: 50%", 12, Color(0.76, 0.82, 0.78))
	inventory_trust_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inv_foot.add_child(inventory_trust_label)
	var inv_close := _styled_button("FECHAR [TAB / ESC]", 150)
	inv_close.pressed.connect(func(): _close_modal())
	inv_foot.add_child(inv_close)

	# --- DIÁRIO DE EVIDÊNCIAS (ESTILO DOSSIÊ POLICIAL 2003) ---
	journal_panel = _make_center_panel(Vector2(800, 490))
	root_control.add_child(journal_panel)
	var j_root := VBoxContainer.new()
	j_root.add_theme_constant_override("separation", 12)
	journal_panel.add_child(j_root)
	var j_head := HBoxContainer.new()
	j_root.add_child(j_head)
	var j_t := _label("DIÁRIO DE INVESTIGAÇÃO • AMSC / PINEWOOD", 20, Color(0.96, 0.94, 0.88))
	j_t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	j_head.add_child(j_t)
	journal_progress_label = _label("0 / 6 DOCUMENTOS", 13, Color(0.88, 0.60, 0.28))
	j_head.add_child(journal_progress_label)
	j_root.add_child(_divider())

	var j_split := HBoxContainer.new()
	j_split.add_theme_constant_override("separation", 16)
	j_split.size_flags_vertical = Control.SIZE_EXPAND_FILL
	j_root.add_child(j_split)

	journal_list = VBoxContainer.new()
	journal_list.custom_minimum_size = Vector2(280, 0)
	journal_list.add_theme_constant_override("separation", 6)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size.x = 300
	scroll.follow_focus = true
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	j_split.add_child(scroll)
	scroll.add_child(journal_list)

	var jp := PanelContainer.new()
	jp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	jp.add_theme_stylebox_override("panel", _flat_box(Color(0.05, 0.058, 0.066, 0.92), Color(0.32, 0.36, 0.38, 0.7), 1, 4))
	j_split.add_child(jp)
	var jpv := VBoxContainer.new()
	jpv.add_theme_constant_override("separation", 10)
	jp.add_child(jpv)
	journal_preview_title = _label("Nenhuma evidência selecionada", 17, Color(0.95, 0.84, 0.50))
	jpv.add_child(journal_preview_title)
	journal_preview_body = _label("Selecione um documento ou abra Casos para comparar fontes.", 13, Color(0.84, 0.84, 0.80))
	journal_preview_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	journal_preview_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	jpv.add_child(journal_preview_body)
	journal_open_btn = _styled_button("ABRIR DOCUMENTO COMPLETO", 240)
	journal_open_btn.pressed.connect(func():
		if selected_doc_id != "":
			GameState.open_journal_document(selected_doc_id)
	)
	journal_open_btn.hide()
	jpv.add_child(journal_open_btn)

	j_root.add_child(_divider())
	var j_close := _styled_button("FECHAR [J / ESC]", 150)
	j_close.pressed.connect(func(): _close_modal())
	case_list = VBoxContainer.new()
	timeline_label = _label("", 16, Color("e6dbc5"))
	var map_center := HBoxContainer.new()
	map_center.alignment = BoxContainer.ALIGNMENT_CENTER
	tourist_map = TextureRect.new()
	tourist_map.texture = preload("res://assets/environment/orientacao/mapa.png")
	tourist_map.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tourist_map.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tourist_map.custom_minimum_size = Vector2(365,297)
	map_center.add_child(tourist_map)
	route_panel = VBoxContainer.new()
	route_panel.custom_minimum_size.x=365
	map_center.add_child(route_panel)
	route_panel.hide()
	journal_map = Control.new()
	journal_map.set_script(load("res://scripts/minimap.gd"))
	journal_map.process_mode = Node.PROCESS_MODE_DISABLED
	var map_holder := Control.new()
	map_holder.custom_minimum_size = Vector2(366, 313)
	map_center.add_child(map_holder)
	map_holder.add_child(journal_map)
	journal_map.scale = Vector2.ONE * 1.28
	for page in [case_list, timeline_label, map_center]:
		j_root.add_child(page)
		page.size_flags_vertical = Control.SIZE_EXPAND_FILL
		page.hide()
	journal_pages = [case_list, j_split, timeline_label, map_center]
	var nav := HBoxContainer.new()
	j_root.add_child(nav)
	for caption in ["CASOS","EVIDÊNCIAS","CRONOLOGIA","MAPA"]:
		var tab := _styled_button(caption, 138)
		tab.pressed.connect(_journal_page.bind(journal_tabs.size()))
		journal_tabs.append(tab)
		nav.add_child(tab)
	nav.add_child(j_close)

	# --- LEITOR DE DOCUMENTOS (PAPEL ENVELHECIDO 2003) ---
	document_panel = _make_center_panel(Vector2(690, 510), Color(0.88, 0.84, 0.74, 0.98), Color(0.38, 0.28, 0.18, 1.0))
	root_control.add_child(document_panel)
	var d_box := VBoxContainer.new()
	d_box.add_theme_constant_override("separation", 10)
	document_panel.add_child(d_box)
	d_box.add_child(_label("ARQUIVO CONFIDENCIAL • PINEWOOD ECO RESORT (2003)", 11, Color(0.42, 0.20, 0.14)))
	document_title_label = _label("DOCUMENTO", 21, Color(0.14, 0.11, 0.08))
	d_box.add_child(document_title_label)
	var paper_sep := ColorRect.new()
	paper_sep.custom_minimum_size = Vector2(0, 2)
	paper_sep.color = Color(0.42, 0.32, 0.22, 0.75)
	d_box.add_child(paper_sep)
	document_content_label = _label("", 15, Color(0.16, 0.13, 0.10))
	document_content_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	document_content_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	d_box.add_child(document_content_label)
	var d_close := _styled_button("FECHAR DOCUMENTO [ESC]", 220)
	d_close.pressed.connect(func(): _close_modal())
	d_box.add_child(d_close)

	# --- DIÁLOGO DE NPC ---
	dialogue_panel = _make_center_panel(Vector2(640, 340))
	root_control.add_child(dialogue_panel)
	var dlg_box := VBoxContainer.new()
	dlg_box.add_theme_constant_override("separation", 10)
	dialogue_panel.add_child(dlg_box)
	dialogue_title_label = _label("SOBREVIVENTE", 18, Color(0.94, 0.68, 0.30))
	dlg_box.add_child(dialogue_title_label)
	dlg_box.add_child(_divider())
	dialogue_body_label = _label("", 15, Color(0.92, 0.91, 0.87))
	dialogue_body_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_body_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	dlg_box.add_child(dialogue_body_label)
	dialogue_buttons = VBoxContainer.new()
	dialogue_buttons.add_theme_constant_override("separation", 6)
	dlg_box.add_child(dialogue_buttons)

	# --- PAUSA ---
	pause_panel = _make_center_panel(Vector2(480, 586))
	root_control.add_child(pause_panel)
	var p_box := VBoxContainer.new()
	p_box.add_theme_constant_override("separation", 12)
	pause_panel.add_child(p_box)
	var p_t := _label("PAUSA", 28, Color(0.96, 0.94, 0.88))
	p_t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p_box.add_child(p_t)
	p_box.add_child(_divider())
	var resume_btn := _styled_button("CONTINUAR OPERAÇÃO", 300)
	resume_btn.pressed.connect(func(): _close_modal())
	p_box.add_child(resume_btn)
	var journal_btn := _styled_button("DIÁRIO E MAPA  [J]", 300)
	journal_btn.pressed.connect(_show_journal)
	p_box.add_child(journal_btn)
	var config := ConfigFile.new()
	config.load("user://hud.cfg")
	full_hud = config.get_value("interface", "permanente", false) == true
	var toggle := CheckBox.new()
	toggle.name = "HudPermanente"
	toggle.text = "Manter mapa, objetivo e indicadores na tela"
	toggle.button_pressed = full_hud
	toggle.toggled.connect(func(enabled: bool):
		full_hud = enabled
		config.set_value("interface", "permanente", enabled)
		if config.save("user://hud.cfg") != OK:
			GameState.notify("Não foi possível salvar a preferência de interface.")
	)
	pause_slot = VBoxContainer.new()
	p_box.add_child(pause_slot)
	shared_settings = VBoxContainer.new()
	pause_slot.add_child(shared_settings)
	shared_settings.add_child(toggle)
	var shadows := CheckBox.new()
	shadows.name = "SombrasEconomicas"
	shadows.text = "Sombras econômicas (alcance de 23 m)"
	shadows.button_pressed = config.get_value("video", "sombras_economicas", false) == true
	_set_economical_shadows(shadows.button_pressed)
	shadows.toggled.connect(func(enabled: bool):
		_set_economical_shadows(enabled)
		config.set_value("video", "sombras_economicas", enabled)
		if config.save("user://hud.cfg") != OK:
			GameState.notify("Não foi possível salvar a preferência de sombras.")
	)
	shared_settings.add_child(shadows)
	var restart_p_btn := _styled_button("REINICIAR FASE", 300)
	restart_p_btn.pressed.connect(_restart_game)
	var save_btn := _styled_button("SALVAR CHECKPOINT", 300)
	save_btn.name = "Salvar"
	save_btn.pressed.connect(_save_mission)
	p_box.add_child(save_btn)
	_restore_button(p_box, "RETOMAR ÚLTIMO CHECKPOINT")
	p_box.add_child(restart_p_btn)
	var back_btn := _styled_button("VOLTAR AO MENU", 300)
	back_btn.name = "VoltarMenu"
	back_btn.pressed.connect(func(): _show_modal(confirm_panel))
	p_box.add_child(back_btn)
	confirm_panel = _make_center_panel(Vector2(470, 238))
	root_control.add_child(confirm_panel)
	var confirm := VBoxContainer.new()
	confirm.add_theme_constant_override("separation", 14)
	confirm_panel.add_child(confirm)
	confirm.add_child(_label("Voltar ao menu inicial?", 22, Color("e2b77c")))
	confirm.add_child(_label("Você perderá o progresso desde o último checkpoint.", 15))
	var stay := _styled_button("CANCELAR", 320)
	stay.name = "Cancelar"
	stay.pressed.connect(_show_pause)
	confirm.add_child(stay)
	var leave := _styled_button("VOLTAR SEM SALVAR", 320)
	leave.name = "Confirmar"
	leave.pressed.connect(_restart_game)
	confirm.add_child(leave)

	# --- FIM / EXTRAÇÃO ---
	end_panel = _make_center_panel(Vector2(620, 320))
	root_control.add_child(end_panel)
	var e_box := VBoxContainer.new()
	e_box.add_theme_constant_override("separation", 12)
	end_panel.add_child(e_box)
	e_box.add_child(_label("OPERAÇÃO CABANA 07 — RELATÓRIO FINAL", 22, Color(0.94, 0.68, 0.30)))
	e_box.add_child(_divider())
	var end_text := _label("", 16, Color(0.92, 0.92, 0.88))
	end_text.name = "ResultText"
	end_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	end_text.size_flags_vertical = Control.SIZE_EXPAND_FILL
	e_box.add_child(end_text)
	var e_btns := HBoxContainer.new()
	e_btns.add_theme_constant_override("separation", 10)
	e_box.add_child(e_btns)
	var e_retry := _styled_button("JOGAR NOVAMENTE", 200)
	e_retry.pressed.connect(_restart_game)
	e_btns.add_child(e_retry)
	var e_quit := _styled_button("ENCERRAR", 140)
	e_quit.pressed.connect(func(): get_tree().quit())
	e_btns.add_child(e_quit)

	# Arte pré-renderizada em Main. A câmera TPS permanece independente.
	start_view = TextureRect.new()
	start_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	start_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	start_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	start_view.texture = preload("res://assets/interface/janela.jpg")
	root_control.add_child(start_view)
	var shade := TextureRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shade.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	var wash := GradientTexture2D.new()
	wash.gradient = Gradient.new()
	wash.gradient.offsets = PackedFloat32Array([0,.34,.72,1])
	wash.gradient.colors = PackedColorArray([Color("0b1318"),Color("0b1318ef"),Color("0b13182b"),Color("0b131800")])
	shade.texture = wash
	start_view.add_child(shade)
	start_panel = _make_center_panel(Vector2(484,620),Color.TRANSPARENT,Color.TRANSPARENT)
	root_control.add_child(start_panel)
	start_panel.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	start_panel.offset_left = 58
	start_panel.offset_top = -310
	start_panel.offset_right = 542
	start_panel.offset_bottom = 310
	var s_box := VBoxContainer.new()
	s_box.add_theme_constant_override("separation", 11)
	start_panel.add_child(s_box)
	s_box.add_child(_label("PINEWOOD    /    CANADÁ     •     OUT  2003", 16, Color("91bdc4")))
	s_box.add_child(_label("DEAD CASE", 64, Color("f0ede3")))
	s_box.add_child(_label("OPERAÇÃO CABANA 07", 19, Color("d6a365")))
	s_box.add_child(_divider())
	start_body = _label("", 18, Color("f0ede3"))
	start_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	start_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	s_box.add_child(start_body)
	start_options = VBoxContainer.new()
	start_options.add_theme_constant_override("separation", 8)
	s_box.add_child(start_options)
	_restore_button(start_options, "CONTINUAR")
	for caption in ["NOVA OPERAÇÃO", "CONFIGURAÇÕES", "CRÉDITOS", "SAIR"]:
		var action := _styled_button(caption, 320)
		action.alignment = HORIZONTAL_ALIGNMENT_LEFT
		start_options.add_child(action)
		match caption:
			"NOVA OPERAÇÃO": action.pressed.connect(_begin_mission)
			"CONFIGURAÇÕES": action.pressed.connect(_start_page.bind(1))
			"CRÉDITOS": action.pressed.connect(_start_page.bind(2))
			"SAIR": action.pressed.connect(func(): get_tree().quit())
	settings_slot = VBoxContainer.new()
	s_box.add_child(settings_slot)
	menu_back = _styled_button("VOLTAR", 320)
	menu_back.pressed.connect(_start_page.bind(0))
	var marks := ["continuar","operacao","ajustes","creditos","sair","voltar"]
	var actions := start_options.get_children()
	actions.append(menu_back)
	for i in actions.size():
		_style_operation(actions[i],marks[i])
	s_box.add_child(menu_back)
	_start_page(0)
	# --- MORTE ---
	death_panel = _make_center_panel(Vector2(480, 336), Color(0.05, 0.02, 0.02, 0.96), Color(0.72, 0.16, 0.14, 1.0))
	root_control.add_child(death_panel)
	var dm_box := VBoxContainer.new()
	dm_box.add_theme_constant_override("separation", 14)
	death_panel.add_child(dm_box)
	var dm_t := _label("VOCÊ MORREU", 34, Color(0.92, 0.28, 0.24))
	dm_t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dm_box.add_child(dm_t)
	dm_box.add_child(_divider())
	var death_retry := _styled_button("REINICIAR OPERAÇÃO", 300)
	death_retry.pressed.connect(_restart_game)
	_restore_button(dm_box, "RETOMAR ÚLTIMO CHECKPOINT")
	dm_box.add_child(death_retry)
	var death_quit := _styled_button("SAIR", 300)
	death_quit.pressed.connect(func(): get_tree().quit())
	dm_box.add_child(death_quit)

func _glass_style(bg: Color, border: Color, bl: int, br: int, bt: int, bb: int) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.border_width_left = bl
	s.border_width_right = br
	s.border_width_top = bt
	s.border_width_bottom = bb
	s.content_margin_left = 14
	s.content_margin_right = 14
	s.content_margin_top = 10
	s.content_margin_bottom = 10
	return s

func _flat_box(bg: Color, border: Color, bw: int, radius: int) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(bw)
	s.set_corner_radius_all(radius)
	s.content_margin_left = 10
	s.content_margin_right = 10
	s.content_margin_top = 8
	s.content_margin_bottom = 8
	return s

func _divider() -> ColorRect:
	var r := ColorRect.new()
	r.custom_minimum_size = Vector2(0, 1)
	r.color = Color(0.55, 0.42, 0.28, 0.55)
	return r

func _style_operation(button: Button, mark: String) -> void:
	button.icon = load("res://assets/ui/icons/"+mark+".svg")
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_constant_override("h_separation",16)
	button.add_theme_font_size_override("font_size",22)
	button.add_theme_color_override("font_color",Color("f0ede3"))
	button.add_theme_color_override("font_focus_color",Color("ffd292"))
	button.add_theme_color_override("font_hover_color",Color("ffd292"))
	for mode in ["normal","focus","hover","pressed"]:
		var marked: bool = mode!="normal"
		var style := StyleBoxFlat.new()
		style.bg_color = Color("192529dc") if marked else Color.TRANSPARENT
		style.border_width_left = 4
		style.border_color = Color("d6a365") if marked else Color.TRANSPARENT
		style.content_margin_left = 16
		style.content_margin_top = 6
		style.content_margin_bottom = 6
		button.add_theme_stylebox_override(mode,style)


func _styled_button(text_value: String, min_w: int = 160) -> Button:
	var b := Button.new()
	b.text = text_value
	b.custom_minimum_size = Vector2(min_w, 40)
	b.add_theme_font_size_override("font_size", 14)
	b.add_theme_color_override("font_color", Color(0.95, 0.93, 0.88))
	b.add_theme_stylebox_override("normal", _flat_box(Color(0.10, 0.12, 0.14, 0.95), Color(0.52, 0.42, 0.30, 0.8), 1, 3))
	b.add_theme_stylebox_override("hover", _flat_box(Color(0.24, 0.18, 0.12, 0.98), Color(0.92, 0.58, 0.24, 1.0), 2, 3))
	b.add_theme_stylebox_override("focus", _flat_box(Color(0.22, 0.16, 0.10, 0.98), Color(0.96, 0.64, 0.26, 1.0), 2, 3))
	return b

func _make_center_panel(size_value: Vector2, bg: Color = Color(0.03, 0.038, 0.045, 0.96), border: Color = Color(0.82, 0.50, 0.22, 0.92)) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = -size_value * 0.5
	panel.size = size_value
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(2)
	s.set_corner_radius_all(4)
	s.content_margin_left = 22
	s.content_margin_right = 22
	s.content_margin_top = 18
	s.content_margin_bottom = 18
	panel.add_theme_stylebox_override("panel", s)
	panel.hide()
	return panel

func _label(value: String, font_size: int, color: Color = Color(0.92, 0.92, 0.88)) -> Label:
	var l := Label.new()
	l.text = value
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	return l

func _set_economical_shadows(enabled: bool) -> void:
	var sun := get_parent().get_node_or_null("DirectionalLight3D") as DirectionalLight3D
	if sun:
		sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL if enabled else DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
		sun.directional_shadow_max_distance = 23.0 if enabled else 60.0


func _set_hud_visible(show_hud: bool) -> void:
	objective_box.visible = show_hud
	weapon_card.visible = show_hud
	minimap_control.visible = show_hud and current_modal == null
	controls_hint.visible = show_hud
	var vp := root_control.get_node_or_null("VitalsPanel") as Control
	if vp != null:
		vp.visible = show_hud

func _show_modal(panel: Control) -> void:
	_close_modal(false)
	current_modal = panel
	_set_hud_visible(false)
	aim_reticle.hide()
	sector_banner.hide()
	prompt_panel.hide()
	panel.show()
	GameState.modal_open = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _close_modal(restore_mouse: bool = true) -> void:
	for panel in [inventory_panel, journal_panel, document_panel, dialogue_panel, pause_panel, confirm_panel, end_panel, start_panel, death_panel]:
		if panel != null:
			panel.hide()
	current_modal = null
	if mission_started:
		_set_hud_visible(true)
		if prompt_label.text != "":
			prompt_panel.show()
	GameState.modal_open = false
	get_tree().paused = false
	if restore_mouse and not GameState.mission_complete:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _restore_button(parent: Container, caption: String) -> void:
	var button := _styled_button(caption, 300)
	button.name = "Retomar"
	button.visible = not Checkpoint.read_slot().is_empty()
	button.pressed.connect(_load_mission)
	parent.add_child(button)
	restore_buttons.append(button)


func _save_mission() -> void:
	if Checkpoint.save_slot(get_parent()):
		for button in restore_buttons:
			button.show()
		GameState.notify("Checkpoint salvo.")
	else:
		GameState.notify("Não foi possível salvar. Verifique se está no chão e tente de novo.")


func _load_mission() -> void:
	var data := Checkpoint.read_slot()
	if data.is_empty():
		GameState.notify("Checkpoint indisponível ou incompatível.")
		return
	GameState.reset_for_new_run()
	GameState.pending_checkpoint = data
	get_tree().reload_current_scene()


func _restore_mission() -> void:
	var data := GameState.pending_checkpoint
	GameState.pending_checkpoint = {}
	_begin_mission()
	Checkpoint.restore(get_parent(),data)
	sector_banner.hide()
	GameState.notify("Checkpoint retomado.")


func _start_page(page: int) -> void:
	start_options.visible = page == 0
	menu_back.visible = page != 0
	settings_slot.visible = page == 1
	var slot := settings_slot if page == 1 else pause_slot
	if shared_settings.get_parent() != slot:
		shared_settings.reparent(slot, false)
	match page:
		0:
			start_body.text = "Outubro de 2003. Uma excursão escolar chega ao Pinewood Eco Resort. Durante a noite, as comunicações são interrompidas.\n\nVocê e seu parceiro foram enviados para averiguar. A luz da recepção ainda está acesa."
		1:
			start_body.text = "INTERFACE E VÍDEO\n\nCom os indicadores ocultos, pressione J para consultar o objetivo e o mapa. As sombras econômicas reduzem o alcance da luz direcional projetada no terreno."
		2:
			start_body.text = "CRÉDITOS\n\nDead Case  •  Operação Cabana 07\nProdução em Godot 4.8\n\nPersonagens e movimentos\nMakeHuman Community e Quaternius\n\nAmbiente e materiais\nPoly Haven\n\nFontes e licenças completas no arquivo docs/ASSET_CREDITS.md."
	var focus: Control = start_options.get_child(0 if start_options.get_child(0).visible else 1) if page == 0 else menu_back
	focus.call_deferred("grab_focus")


func _show_start_screen() -> void:
	_set_hud_visible(false)
	prompt_panel.hide()
	_show_modal(start_panel)

func _begin_mission() -> void:
	mission_started = true
	start_view.hide()
	start_view.texture = null
	_close_modal()
	_set_hud_visible(true)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	show_sector_banner("ENTRADA • PINEWOOD RESORT")
	GameState.notify("Operação iniciada. Entre na recepção e fale com o funcionário.")

func _restart_game() -> void:
	get_tree().paused = false
	GameState.reset_for_new_run()
	get_tree().reload_current_scene()

func _show_pause() -> void:
	_show_modal(pause_panel)

func _show_inventory() -> void:
	_on_inventory_changed(GameState.inventory)
	_refresh_trust_labels()
	_show_modal(inventory_panel)

func _journal_page(index: int) -> void:
	for i in journal_pages.size():
		journal_pages[i].visible = i == index
		journal_tabs[i].disabled = i == index
	if index == 1:
		return
	if index == 3:
		tourist_map.show()
		route_panel.hide()
		journal_map.call("_discover")
		journal_map.queue_redraw()
		return
	if index == 2:
		timeline_label.text = Dossier.timeline(GameState.documents)
		return
	for child in case_list.get_children():
		case_list.remove_child(child)
		child.queue_free()
	for key in Dossier.CASES:
		var data: Array = Dossier.CASES[key]
		var ids := Dossier.sources(key, GameState.documents)
		if key == "A" and GameState.reservation_seen:
			ids.append("P-01")
		var ready: bool = ids.size() >= data[1].size()
		if key=="G" and GameState.notebook_seen:
			ids.append("P-02")
		if key=="G" and GameState.luggage_seen:
			ids.append("P-04")
		if key=="F" and GameState.trail_seen:
			ids.append("P-03")
		var solved := GameState.conclusions.has(key)
		var row := HBoxContainer.new()
		case_list.add_child(row)
		var title := _styled_button("%s    %s" % [key, data[0]], 320)
		title.alignment = HORIZONTAL_ALIGNMENT_LEFT
		row.add_child(title)
		var status := "Conclusão sustentada" if solved else ("Indício" if ids.size() else "Em aberto")
		row.add_child(_label(status + "     " + "  ".join(ids), 14, Color("e0bb7c")))
		if key=="F" and solved and GameState.trail_seen:
			var route_button := _styled_button("Traçar rota" if GameState.route_step<3 else "Ver rota",112)
			row.add_child(route_button)
			route_button.pressed.connect(_route_view)
		title.pressed.connect(func():
			if key == "A" and not solved:
				GameState.open_document(data[0],"Cruze o registro com as etiquetas da gaveta de reservas, à esquerda do balcão.")
			elif key=="F" and GameState.trail_seen and (solved or not ready):
				GameState.open_document(data[0],GameState.TRACE_TEXT+("\n\n"+data[2] if solved else ""))
			elif key=="G" and (GameState.notebook_seen or GameState.luggage_seen) and (solved or not ready):
				var note := GameState.NOTEBOOK_TEXT if GameState.notebook_seen else GameState.TAG_TEXT
				if GameState.notebook_seen and GameState.luggage_seen:
					note = "P-02 + P-04 • A capa e a etiqueta da mala trazem FIELD TRIP. Os dois objetos são compatíveis com a excursão. Podem pertencer a pessoas diferentes."
				GameState.open_document(data[0],note+"\n\n"+(data[2] if solved else "Compare a lista de hóspedes, o prontuário e o diário."))
			elif solved:
				GameState.open_document(data[0],data[2])
			elif ready and key in ["C","D","F","G"]:
				GameState.review_case(key)
			elif ready and (key == "B" or (key == "E" and GameState.access_verified)):
				GameState.review_records()
			else:
				GameState.open_document(data[0],"Ainda faltam ligações. Consulte as evidências e compare os registros.")
		)


func show_resort_map() -> void:
	_show_journal()
	_journal_page(3)


func _show_journal() -> void:
	_journal_page(1)
	selected_doc_id = ""
	journal_open_btn.hide()
	journal_preview_title.text = "Objetivo atual"
	journal_preview_body.text = GameState.objective_text + "\n\nSelecione um documento ou abra Casos para comparar fontes."
	_on_journal_changed(GameState.documents)
	_show_modal(journal_panel)

func _refresh_trust_labels() -> void:
	if inventory_trust_label != null:
		inventory_trust_label.text = "CONFIANÇA — Funcionário: %d%%  •  Sobrevivente: %d%%" % [
			GameState.get_trust("reception_employee"),
			GameState.get_trust("injured_survivor")
		]

func _item_color(item_id: String) -> Color:
	match item_id:
		"pistol": return Color(0.86, 0.56, 0.24)
		"ammo_9mm": return Color(0.45, 0.66, 0.36)
		"medkit", "bandage": return Color(0.82, 0.26, 0.24)
		"fuse": return Color(0.95, 0.68, 0.18)
		_: return Color(0.56, 0.64, 0.68)

func _item_badge(item_id: String) -> String:
	match item_id:
		"pistol": return "9MM"
		"ammo_9mm": return "MUN"
		"medkit": return "KIT+"
		"bandage": return "ATD"
		"fuse": return "FUS"
		"service_key": return "CHV"
		_: return "ITM"

func _on_inventory_changed(items: Array) -> void:
	if med_count_label != null:
		var meds: int = GameState.get_item_quantity("medkit") + GameState.get_item_quantity("bandage")
		med_count_label.text = "[H] CURA: %d" % meds
	if inventory_grid == null:
		return
	inventory_capacity_label.text = "%d / %d SLOTS" % [items.size(), GameState.INVENTORY_CAPACITY]
	for c in inventory_grid.get_children():
		c.queue_free()
	for slot in range(GameState.INVENTORY_CAPACITY):
		var btn := Button.new()
		btn.custom_minimum_size = Vector2(108, 108)
		var is_sel: bool = slot == selected_slot_index
		var border_col := Color(0.95, 0.64, 0.24, 1.0) if is_sel else Color(0.32, 0.36, 0.38, 0.72)
		if slot < items.size():
			var entry: Dictionary = items[slot]
			var item_id: String = String(entry.get("id", ""))
			var qty: int = int(entry.get("quantity", 1))
			var col := _item_color(item_id)
			btn.text = "\n\n%s%s" % [String(entry.get("name", "Item")).left(12), ("\nx%d" % qty if qty > 1 else "")]
			var icon_name: String = {"medkit":"medico", "bandage":"atadura", "key_07":"chave", "ammo_9mm":"municao", "pistol":"equipamento", "fuse":"fusivel", "service_key":"chave"}.get(item_id, "item")
			var icon := TextureRect.new()
			icon.texture = load("res://assets/ui/icons/%s.svg" % icon_name)
			icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
			icon.size = Vector2(34, 34)
			icon.position = Vector2(37, 12)
			btn.add_child(icon)
			btn.add_theme_stylebox_override("normal", _flat_box(col * Color(0.24, 0.24, 0.24, 0.96), border_col, 2 if is_sel else 1, 4))
			btn.add_theme_color_override("font_color", Color(0.96, 0.95, 0.90))
		else:
			btn.text = "—\nVAZIO"
			btn.add_theme_stylebox_override("normal", _flat_box(Color(0.05, 0.06, 0.07, 0.85), border_col, 1, 4))
			btn.add_theme_color_override("font_color", Color(0.42, 0.46, 0.48))
		var captured := slot
		btn.pressed.connect(func():
			selected_slot_index = captured
			_on_inventory_changed(GameState.inventory)
		)
		inventory_grid.add_child(btn)

	# Painel de detalhes do slot selecionado
	for c in inventory_actions_box.get_children():
		c.queue_free()
	if selected_slot_index < items.size():
		var sel: Dictionary = items[selected_slot_index]
		var sid: String = String(sel.get("id", ""))
		inventory_detail_title.text = String(sel.get("name", "Item")).to_upper()
		inventory_detail_desc.text = String(ITEM_DESCRIPTIONS.get(sid, "Item coletado durante a operação."))
		if sid == "medkit" or sid == "bandage":
			var use_b := _styled_button("USAR [H]", 110)
			use_b.pressed.connect(func():
				var p := get_tree().get_first_node_in_group("player")
				if p != null and p.has_method("_use_medical_item"):
					p.call("_use_medical_item")
			)
			inventory_actions_box.add_child(use_b)
		if sid != "pistol":
			var drop_b := _styled_button("DESCARTAR", 110)
			drop_b.pressed.connect(func():
				GameState.consume_item(sid, 1)
				GameState.notify("Item descartado.")
			)
			inventory_actions_box.add_child(drop_b)
	else:
		inventory_detail_title.text = "SLOT VAZIO"
		inventory_detail_desc.text = "Explore o depósito, a recepção e as cabanas para encontrar suprimentos."

	var player := get_tree().get_first_node_in_group("player")
	if player != null:
		set_player_status(int(player.get("health")), 100, int(player.get("magazine")), GameState.get_item_quantity("ammo_9mm"))

func _on_journal_changed(entries: Array) -> void:
	if journal_list == null:
		return
	journal_progress_label.text = "%d / %d DOCUMENTOS" % [entries.size(), ALL_DOCS.size()]
	for c in journal_list.get_children():
		c.queue_free()
	var found_map := {}
	for e in entries:
		found_map[String(e.get("id", ""))] = e
	var catalog := ALL_DOCS.duplicate()
	for source in [["P-01",GameState.reservation_seen,"Reservas",GameState.RESERVATION_TEXT],
			["P-04",GameState.luggage_seen,"Etiqueta da bagagem",GameState.TAG_TEXT],
			["P-03",GameState.trail_seen,"Marcas no barro",GameState.TRACE_TEXT],
			["P-02",GameState.notebook_seen,"Caderno de excursão",GameState.NOTEBOOK_TEXT]]:
		if source[1]:
			var note := {"id":source[0],"title":source[2],"content":source[3]}
			catalog.append(note)
			found_map[source[0]]=note
	for doc in catalog:
		var did: String = doc["id"]
		var is_found: bool = found_map.has(did)
		var b := Button.new()
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.custom_minimum_size = Vector2(0, 38)
		b.text = ("✓  %s — %s" % [did, doc["title"]]) if is_found else ("•  %s — ??? (Não localizado)" % did)
		b.add_theme_font_size_override("font_size", 13)
		b.add_theme_color_override("font_color", Color(0.95, 0.90, 0.74) if is_found else Color(0.48, 0.50, 0.50))
		b.add_theme_stylebox_override("normal", _flat_box(Color(0.08, 0.095, 0.105, 0.92), Color(0.76, 0.50, 0.22, 0.75) if is_found else Color(0.24, 0.27, 0.28, 0.5), 1, 3))
		if is_found:
			var entry_data: Dictionary = found_map[did]
			b.pressed.connect(func():
				selected_doc_id = did
				journal_preview_title.text = "%s — %s" % [did, String(entry_data.get("title", ""))]
				journal_preview_body.text = String(entry_data.get("content", ""))
				journal_open_btn.show()
			)
		journal_list.add_child(b)
	if found_map.has("D-01") and found_map.has("D-04"):
		var review := _styled_button("Cruzar hóspedes e chaves", 260)
		if GameState.access_verified:
			review.text = "✓ Cabana 07 • 22h15"
			review.disabled = true
			if found_map.has("D-06"):
				review.text = "✓ 22h15 • Rádio 00h28 → 00h32" if GameState.radio_verified else "Cruzar chaves e rádio"
				review.disabled = GameState.radio_verified
		review.pressed.connect(GameState.review_records)
		journal_list.add_child(review)

func _on_objective_changed(value: String) -> void:
	if objective_label != null:
		objective_time = 8.0
		objective_label.text = value

func _on_message_requested(value: String) -> void:
	message_label.text = value
	message_panel.show()
	message_expiry = Time.get_ticks_msec() + 4200

func _on_document_opened(title: String, content: String) -> void:
	document_title_label.text = title
	document_content_label.text = content
	_show_modal(document_panel)

func _on_dialogue_opened(_actor_id: String, title: String, body: String, choices: Array) -> void:
	message_panel.hide()
	message_expiry = 0
	dialogue_title_label.text = title
	dialogue_body_label.text = body
	for c in dialogue_buttons.get_children():
		dialogue_buttons.remove_child(c)
		c.queue_free()
	for choice in choices:
		var button := _styled_button(String(choice.get("label", "Continuar")), 320)
		var choice_id: String = String(choice.get("id", "leave"))
		button.pressed.connect(func(): GameState.choose_dialogue(choice_id))
		dialogue_buttons.add_child(button)
	_show_modal(dialogue_panel)

func _on_dialogue_closed() -> void:
	if current_modal == dialogue_panel:
		_close_modal()

func _on_mission_finished(result: String) -> void:
	var result_label := end_panel.find_child("ResultText", true, false) as Label
	if result_label != null:
		result_label.text = "%s\n\nDocumentos coletados: %d / 6\nConfiança (Funcionário): %d%%\nConfiança (Sobrevivente): %d%%" % [
			result, GameState.documents.size(),
			GameState.get_trust("reception_employee"), GameState.get_trust("injured_survivor")
		]
		if GameState.conclusions.has("D"):
			result_label.text += "\nRestrição hospitalar registrada. Consentimento incerto."
		else:
			result_label.text += "\nMotivo da falta de ajuda em aberto."
	_show_modal(end_panel)

func show_interaction_prompt(value: String) -> void:
	prompt_label.text = value
	prompt_panel.show()

func hide_interaction_prompt() -> void:
	prompt_label.text = ""
	prompt_panel.hide()

func set_aiming(value: bool) -> void:
	if value:
		ammo_time = 2.0
	if aim_reticle != null:
		aim_reticle.visible = value and mission_started and not GameState.modal_open

func show_hitmarker() -> void:
	hitmarker_timer = 0.20

func flash_damage() -> void:
	damage_flash = 1.0
	vitals_time = 6.0

func set_stamina(current: float, maximum: float) -> void:
	if stamina_bar != null:
		stamina_bar.value = clampf(current / maxf(maximum, 1.0), 0.0, 1.0) * 100.0

func set_stance(stance_text: String, is_crouch: bool) -> void:
	if stance_label != null:
		stance_label.text = stance_text
		stance_label.add_theme_color_override("font_color", Color(0.45, 0.86, 0.62) if is_crouch else Color(0.84, 0.86, 0.80))

func set_flashlight_state(on: bool) -> void:
	if flashlight_label != null:
		flashlight_label.text = "[F] LUZ ON" if on else "[F] LUZ OFF"
		flashlight_label.add_theme_color_override("font_color", Color(0.96, 0.80, 0.36) if on else Color(0.55, 0.58, 0.58))

func show_sector_banner(sector_name: String) -> void:
	if sector_banner == null:
		return
	sector_banner_label.text = "— %s —" % sector_name
	sector_banner.modulate.a = 1.0
	sector_banner.show()
	sector_fade_timer = 2.6

func set_player_status(current: int, maximum: int, current_magazine: int, reserve: int) -> void:
	_health_ratio = clampf(float(current) / maxf(float(maximum), 1.0), 0.0, 1.0)
	if health_bar != null:
		health_bar.value = _health_ratio * 100.0
		var col := Color(0.28, 0.72, 0.42, 0.98)
		if _health_ratio < 0.35:
			col = Color(0.86, 0.22, 0.18, 0.98)
		elif _health_ratio < 0.65:
			col = Color(0.92, 0.66, 0.22, 0.98)
		health_bar.add_theme_stylebox_override("fill", _flat_box(col, Color(0, 0, 0, 0), 0, 2))
	if health_value_label != null:
		health_value_label.text = "%d%%" % int(round(_health_ratio * 100.0))
	if weapon_name_label != null:
		weapon_name_label.text = "PISTOLA 9MM" if GameState.has_weapon else "DESARMADO"
	if ammo_mag_label != null:
		ammo_mag_label.text = str(current_magazine) if GameState.has_weapon else "--"
	if ammo_res_label != null:
		ammo_res_label.text = "| %d" % reserve if GameState.has_weapon else "| --"

func show_death() -> void:
	_show_modal(death_panel)

var tourist_map: TextureRect
var route_panel: VBoxContainer
const ROUTE_NOTES := [
	"Parta do cruzamento sinalizado entre o gerador e a saída. Que marco indica os dois destinos?",
	"Siga para oeste. Onde o sentido da passagem pode ser observado no chão?",
	"Os sulcos apontam a noroeste. Qual área aberta fica nesse rumo?",
	"Rota possível até a clareira. Não sabemos quando as marcas foram feitas ou se têm relação com o ruído das 01h06."
]

func _route_view(retry := false) -> void:
	_journal_page(3)
	tourist_map.hide()
	route_panel.show()
	for child in route_panel.get_children():
		route_panel.remove_child(child)
		child.queue_free()
	route_panel.add_child(_label("F    /    TRILHA NORTE",18,Color("efbb64")))
	var note := _label(("Reveja o sentido no mapa. " if retry else "")+ROUTE_NOTES[GameState.route_step],16,Color("efe6d7"))
	note.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
	note.custom_minimum_size=Vector2(340,90)
	route_panel.add_child(note)
	if GameState.route_step<3:
		var choices := {"clearing":"Clareira de extração","dock":"Cais","sign":"Placa de madeira","tracks":"Pegadas na curva"}
		for key in choices:
			if key in GameState.NORTH_ROUTE.slice(0,GameState.route_step):
				continue
			var button := _styled_button(choices[key])
			route_panel.add_child(button)
			button.pressed.connect(func(): _route_view(not GameState.trace_route(key)))
	else:
		var back := _styled_button("Voltar ao mapa turístico")
		route_panel.add_child(back)
		back.pressed.connect(_journal_page.bind(3))
	route_panel.get_child(2).grab_focus()
