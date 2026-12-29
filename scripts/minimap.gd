extends Control

const MAP_W: float = 286.0
const MAP_H: float = 244.0
const MAP_RECT: Rect2 = Rect2(12, 32, 262, 180)
const WORLD_MIN_X: float = -48.0
const WORLD_MAX_X: float = 48.0
const WORLD_MIN_Z: float = -44.0
const WORLD_MAX_Z: float = 38.0

# Dimensões no plano XZ, em metros, incluindo apenas o interior.
const SECTORS := {
	"RECEPÇÃO": Rect2(-8, 8, 16, 12),
	"CABANA 07": Rect2(-26,-5,12,10),
	"DEPÓSITO": Rect2(12,-5,12,10),
	"ENFERMARIA": Rect2(12,-26,16,12),
	"GERADOR": Rect2(-7,-36,14,12),
	"EXTRAÇÃO": Rect2(-26,-31.5,8,8),
	"CAIS": Rect2(-38,12.85,9.5,2.3)
}
var _pulse: float = 0.0
var _sample := 0.0
var _known_clues := PackedVector2Array()
var _field := {}
var _blocks := PackedVector2Array()

func _discover() -> void:
	var player := get_tree().get_first_node_in_group("player") as Node3D
	if not player:
		return
	var point := Vector2(player.global_position.x,player.global_position.z)
	for sector in SECTORS:
		if SECTORS[sector].has_point(point):
			GameState.visited_sectors[sector] = true
	for door in get_tree().get_nodes_in_group("doors"):
		if player.global_position.distance_to(door.global_position) < 3.5:
			GameState.discovered_doors[door.name] = true


	_blocks.clear()
	_known_clues.clear()
	_field.clear()
	# A mesa continua presente após a retirada da chave.
	var visible_notes := {"LuggageTag":GameState.luggage_seen,"BookingDesk":GameState.reservation_seen,"Notebook07":GameState.notebook_seen,"NorthTrace":GameState.trail_seen}
	for place in get_tree().get_nodes_in_group("field_evidence"):
		if visible_notes.get(String(place.name),false):
			_field[String(place.name)] = _world_to_map(place.global_position)
	for door in get_tree().get_nodes_in_group("doors"):
		if GameState.discovered_doors.has(door.name) and door.locked and not GameState.has_item(door.required_key):
			_blocks.append(_world_to_map(door.global_position))
	for item in get_tree().get_nodes_in_group("interactables"):
		if item.get("interaction_type") != "document":
			continue
		for entry in GameState.documents:
			if entry.id == item.document_id:
				_known_clues.append(_world_to_map(item.global_position))
				break

func _ready() -> void:
	custom_minimum_size = Vector2(MAP_W, MAP_H)
	size = Vector2(MAP_W, MAP_H)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(delta: float) -> void:
	_sample -= delta
	if _sample <= 0:
		_sample = .18
		_discover()
	_pulse += delta * 3.8
	queue_redraw()

func _world_to_map(world_pos: Vector3) -> Vector2:
	var nx: float = clampf((world_pos.x - WORLD_MIN_X) / (WORLD_MAX_X - WORLD_MIN_X), 0.0, 1.0)
	var nz: float = clampf((world_pos.z - WORLD_MIN_Z) / (WORLD_MAX_Z - WORLD_MIN_Z), 0.0, 1.0)
	return Vector2(
		MAP_RECT.position.x + nx * MAP_RECT.size.x,
		MAP_RECT.position.y + nz * MAP_RECT.size.y
	)

func _current_objective_pos() -> Vector3:
	if GameState.generator_restored:
		return Vector3(-22, 0, -27.5) # Extração
	if not GameState.employee_spoken:
		return Vector3(0, 0, 14) # Recepção
	if not GameState.cabin_file_found:
		return Vector3(-20, 0, 0) # Cabana 07
	if not GameState.has_weapon or (not GameState.has_item("fuse") and not GameState.generator_fuse_installed):
		return Vector3(18, 0, 0) # Depósito
	if not GameState.survivor_decided:
		return Vector3(20, 0, -20) # Enfermaria
	return Vector3(0, 0, -30) # Gerador

func _draw() -> void:
	var font := ThemeDB.fallback_font
	# Moldura externa estilo PS4 survival horror
	draw_rect(Rect2(Vector2.ZERO, Vector2(MAP_W, MAP_H)), Color(0.025, 0.032, 0.038, 0.90), true)
	draw_rect(Rect2(Vector2.ZERO, Vector2(MAP_W, MAP_H)), Color(0.36, 0.40, 0.42, 0.72), false, 1.5)
	draw_line(Vector2(0, 0), Vector2(MAP_W, 0), Color(0.84, 0.50, 0.20, 0.92), 2.5)

	# Cabeçalho
	draw_string(font, Vector2(12, 21), "PINEWOOD • MAPA TÁTICO", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.92, 0.88, 0.78))
	draw_string(font, Vector2(MAP_W - 12, 21), "N ↑", HORIZONTAL_ALIGNMENT_RIGHT, -1, 11, Color(0.84, 0.56, 0.28))

	# Área do mapa + grade sutil
	draw_rect(MAP_RECT, Color(0.07, 0.10, 0.095, 0.94), true)
	for gx in range(1, 6):
		var x: float = MAP_RECT.position.x + (MAP_RECT.size.x / 6.0) * gx
		draw_line(Vector2(x, MAP_RECT.position.y), Vector2(x, MAP_RECT.end.y), Color(0.22, 0.28, 0.27, 0.28), 1.0)
	for gy in range(1, 5):
		var y: float = MAP_RECT.position.y + (MAP_RECT.size.y / 5.0) * gy
		draw_line(Vector2(MAP_RECT.position.x, y), Vector2(MAP_RECT.end.x, y), Color(0.22, 0.28, 0.27, 0.28), 1.0)

	# A margem ocidental prossegue além do recorte do minimapa.
	var lake_center := _world_to_map(Vector3(-40, 0, 14))
	draw_set_transform(lake_center,0,Vector2(1,1.24))
	draw_circle(Vector2.ZERO,20,Color("234756"))
	draw_arc(Vector2.ZERO,20,0,TAU,32,Color("64808a"),1.1)
	draw_set_transform(Vector2.ZERO)
	draw_string(font,lake_center+Vector2(-12,-4),"LAGO",HORIZONTAL_ALIGNMENT_LEFT,-1,8,Color("c3d3d5"))
	draw_line(lake_center+Vector2(6,0),_world_to_map(Vector3(-28.5,0,14)),Color("c5a876"),4)
	draw_string(font,lake_center+Vector2(6,12),"CAIS",HORIZONTAL_ALIGNMENT_LEFT,-1,8,Color("f1e3c3"))
	# Caminhos pelos lados das construções, com entradas na fachada sul.
	var trails := [
		[Vector2(0,32),Vector2(0,20)],
		[Vector2(-30,14),Vector2(-20,8),Vector2(-12.5,13),Vector2(-12.5,22),Vector2(0,24),Vector2(12.5,22),Vector2(12.5,12),Vector2(18,8)],
		[Vector2(-20,5),Vector2(-20,8),Vector2(-12,6),Vector2(12,6),Vector2(18,8),Vector2(18,5)],
		[Vector2(18,8),Vector2(10,6),Vector2(10,-9),Vector2(20,-11),Vector2(20,-14)],
		[Vector2(10,-9),Vector2(9,-21),Vector2(0,-21),Vector2(0,-24)],
		[Vector2(0,-21),Vector2(-12,-21),Vector2(-22,-27.5)]
	]
	if GameState.discovered_doors.has("Service07"):
		trails.append([Vector2(-12.6,6),Vector2(-12.6,-7.3),Vector2(-20,-7.3),Vector2(-20,-5)])
	for trail in trails:
		var points := PackedVector2Array()
		for pos in trail:
			points.append(_world_to_map(Vector3(pos.x,0,pos.y)))
		draw_polyline(points,Color("776951"),2.4,true)

	# Silhuetas reais das construções + rótulos SEM sobreposição
	_draw_building("RECEPÇÃO", Vector2(0, 22), Color(0.28, 0.27, 0.24))
	_draw_building("CABANA 07", Vector2(-2, -13), Color(0.32, 0.24, 0.19))
	_draw_building("DEPÓSITO", Vector2(0, 19), Color(0.24, 0.26, 0.27))
	_draw_building("ENFERMARIA", Vector2(-4, -14), Color(0.25, 0.31, 0.28))
	_draw_building("GERADOR", Vector2(0, 20), Color(0.30, 0.26, 0.19))
	_draw_building("EXTRAÇÃO", Vector2(-4, -13), Color(0.18, 0.28, 0.22))

	# Cruz vermelha discreta na Enfermaria
	var inf_p := _world_to_map(Vector3(20, 0, -20))
	draw_rect(Rect2(inf_p + Vector2(-2, -5), Vector2(4, 10)), Color(0.82, 0.22, 0.18, 0.9), true)
	draw_rect(Rect2(inf_p + Vector2(-5, -2), Vector2(10, 4)), Color(0.82, 0.22, 0.18, 0.9), true)

	for mark in _field.values():
		var dot: Vector2 = mark
		draw_colored_polygon(PackedVector2Array([dot+Vector2.UP*4,dot+Vector2.RIGHT*3,dot+Vector2.DOWN*4,dot+Vector2.LEFT*3]),Color("efbb64"))
	if GameState.route_step>0:
		var route := [Vector3(-4.45,0,-20.5),Vector3(-12,0,-21),Vector3(-22,0,-27.5)]
		for i in GameState.route_step:
			var pin := _world_to_map(route[i])
			if i>0:
				draw_line(_world_to_map(route[i-1]),pin,Color("ecc667"),1.6,true)
			draw_circle(pin,3,Color("ecc667"))
	for point in _blocks:
		draw_circle(point,3,Color("ee7154"))
	for point in _known_clues:
		draw_rect(Rect2(point-Vector2(1.5,2),Vector2(3,4)),Color("eee1b2"))
	# Objetivo atual pulsante
	var obj_p := _world_to_map(_current_objective_pos())
	var pr: float = 8.0 + sin(_pulse) * 3.0
	draw_arc(obj_p, pr, 0.0, TAU, 24, Color(1.0, 0.72, 0.22, 0.55 + sin(_pulse) * 0.35), 2.0)
	draw_circle(obj_p, 3.6, Color(1.0, 0.76, 0.26, 0.95))

	# Borda interna da área do mapa
	draw_rect(MAP_RECT, Color(0.46, 0.50, 0.52, 0.65), false, 1.0)

	# Jogador + cone de visão
	var player := get_tree().get_first_node_in_group("player") as Node3D
	if player != null:
		var pp: Vector3 = player.global_position
		var p := _world_to_map(pp)
		var cam_pivot := player.get_node_or_null("CameraPivot") as Node3D
		var forward_3d: Vector3 = -cam_pivot.global_transform.basis.z if cam_pivot != null else -player.global_transform.basis.z
		var fwd := Vector2(forward_3d.x, forward_3d.z).normalized()
		if fwd.length_squared() < 0.001:
			fwd = Vector2(0, -1)
		var left_cone := fwd.rotated(-0.48) * 18.0
		var right_cone := fwd.rotated(0.48) * 18.0
		draw_colored_polygon(PackedVector2Array([p, p + left_cone, p + right_cone]), Color(0.98, 0.84, 0.42, 0.20))
		draw_line(p, p + fwd * 12.0, Color(1.0, 0.92, 0.62, 1.0), 2.2, true)
		draw_circle(p, 4.6, Color(0.05, 0.06, 0.06, 0.95))
		draw_circle(p, 3.4, Color(1.0, 0.80, 0.24, 1.0))

		# Rodapé com localização atual
		draw_rect(Rect2(12, MAP_H - 26, MAP_W - 24, 20), Color(0.04, 0.05, 0.06, 0.88), true)
		draw_string(font, Vector2(18, MAP_H - 12), _location_for(pp), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.92, 0.86, 0.72))

func _draw_building(label: String, label_offset: Vector2, fill_color: Color) -> void:
	var font := ThemeDB.fallback_font
	var area: Rect2 = SECTORS[label]
	var center := _world_to_map(Vector3(area.get_center().x, 0, area.get_center().y))
	var bsize := area.size * MAP_RECT.size / Vector2(WORLD_MAX_X-WORLD_MIN_X,WORLD_MAX_Z-WORLD_MIN_Z)
	var rect := Rect2(center - bsize * 0.5, bsize)
	if GameState.visited_sectors.has(label):
		fill_color = Color("36625a")
	draw_rect(rect, fill_color, true)
	draw_rect(rect, Color(0.72, 0.70, 0.64, 0.85), false, 1.0)
	var tw: float = font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
	var lp := center + label_offset + Vector2(-tw * 0.5, 0)
	draw_string_outline(font, lp, label, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, 3, Color(0.02, 0.03, 0.03, 0.95))
	draw_string(font, lp, label, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(0.94, 0.92, 0.86))

func _location_for(p: Vector3) -> String:
	for label in SECTORS:
		if SECTORS[label].has_point(Vector2(p.x,p.z)):
			return "SETOR: " + str(label)
	return "SETOR: TRILHA / FLORESTA"
