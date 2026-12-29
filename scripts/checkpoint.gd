extends RefCounted

const FILE := "user://cabana07-v1.save"
const FIELDS := ["inventory","documents","visited_sectors","discovered_doors","objective_text",
	"has_weapon","generator_restored","generator_fuse_installed","employee_spoken","cabin_file_found",
	"survivor_decided","survivor_rescued","survivor_abandoned","npc_trust","conclusions",
	"access_verified","radio_verified","radio_step","rescue_called","collected_drawers","reservation_seen","notebook_seen","trail_seen","route_step","luggage_seen"]
const PLAYER := ["position","health","stamina","magazine","rotation","flashlight_on","crouching"]


static func read_slot(path := FILE) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if not file or file.get_length() < 12 or file.get_length() > 262144:
		return {}
	var size := file.get_32()
	if size != file.get_length()-4:
		return {}
	file.seek(0)
	var data = file.get_var(false)
	if not data is Dictionary or data.get("version") != 1:
		return {}
	for key in ["player","state","doors","enemies","opened"]:
		if not data.get(key) is Dictionary:
			return {}
	if not data.state.has("notebook_seen"):
		data.state.notebook_seen = false
	if not data.state.has("luggage_seen"):
		data.state.luggage_seen = false
	if not data.state.has("route_step"):
		data.state.route_step = 0
	if not data.state.has("trail_seen"):
		data.state.trail_seen = false
	if not data.state.has("reservation_seen"):
		data.state.reservation_seen = false
	for key in FIELDS:
		if typeof(data.state.get(key)) != typeof(GameState.get(key)):
			return {}
	var p: Dictionary = data.player
	if not p.get("position") is Vector3 or not p.get("rotation") is Vector3:
		return {}
	if not p.position.is_finite() or not p.rotation.is_finite() or absf(p.position.x)>62 or absf(p.position.z)>52 or absf(p.position.y)>6:
		return {}
	if not p.get("yaw") is float or not p.get("pitch") is float or not p.get("stamina") is float:
		return {}
	if not is_finite(p.yaw) or not is_finite(p.pitch) or not is_finite(p.stamina) or p.stamina < 0 or p.stamina > 100:
		return {}
	if not p.get("health") is int or not p.get("magazine") is int or p.health < 1 or p.health > 100 or p.magazine < 0 or p.magazine > 12:
		return {}
	if not p.get("flashlight_on") is bool or not p.get("crouching") is bool:
		return {}
	if data.state.inventory.size() > GameState.INVENTORY_CAPACITY or data.state.radio_step not in range(5):
		return {}
	if data.state.generator_restored and not data.state.generator_fuse_installed:
		return {}
	if data.state.survivor_rescued and data.state.survivor_abandoned:
		return {}
	for item in data.state.inventory:
		if not item is Dictionary or not item.has_all(["id","name","kind","quantity"]) or not item.quantity is int or item.quantity < 1:
			return {}
	var ids := {}
	for entry in data.state.documents:
		if not entry is Dictionary or not entry.has_all(["id","title","content"]):
			return {}
		if entry.id in ids or entry.id not in ["D-01","D-02","D-03","D-04","D-05","D-06"]:
			return {}
		ids[entry.id] = true
	if data.state.reservation_seen:
		ids["P-01"] = true
	for key in data.state.conclusions:
		if key not in GameState.Dossier.CASES or not data.state.conclusions[key] is Array:
			return {}
		var sources := {}
		for id in data.state.conclusions[key]:
			if not ids.has(id) or sources.has(id) or id not in GameState.Dossier.CASES[key][1]:
				return {}
			sources[id] = true
		if sources.size() != GameState.Dossier.CASES[key][1].size():
			return {}
	if data.state.route_step<0 or data.state.route_step>GameState.NORTH_ROUTE.size():
		return {}
	if data.state.route_step>0 and (not data.state.trail_seen or not data.state.conclusions.has("F")):
		return {}
	for actor in data.enemies.values():
		if not actor is Dictionary or not actor.get("position") is Vector3 or not actor.get("health") is int or not actor.get("yaw") is float:
			return {}
	for door in data.doors.values():
		if not door is Dictionary or not door.get("open") is bool or not door.get("locked") is bool:
			return {}
	return data


static func save_slot(scene: Node) -> bool:
	var tree := scene.get_tree()
	var player := scene.get_node("Player")
	if player.dead or not player.is_on_floor() or GameState.mission_complete:
		return false
	var data := {"version":1,"state":{},"player":{},"doors":{},"opened":{},"enemies":{}}
	for key in FIELDS:
		data.state[key] = GameState.get(key)
	for key in PLAYER:
		data.player[key] = player.get(key)
	data.player.yaw = player.camera_pivot.rotation.y
	data.player.pitch = player.get_node("CameraPivot/PitchPivot").rotation.x
	for door in tree.get_nodes_in_group("doors"):
		data.doors[str(door.name)] = {"open":door.is_open,"locked":door.locked}
	for target in tree.get_nodes_in_group("interactables"):
		if target.has_method("restore_drawer") and target._drawer and (target._opened or target._opening):
			data.opened[str(target.name)] = true
	for enemy in tree.get_nodes_in_group("infected"):
		data.enemies[str(enemy.name)] = {"health":enemy.health,"position":enemy.position,"yaw":enemy.rotation.y}
	var temp := FILE + ".tmp"
	var file := FileAccess.open(temp,FileAccess.WRITE)
	if not file:
		return false
	file.store_var(data,false)
	file.flush()
	var written := file.get_error() == OK
	file.close()
	if not written or read_slot(temp).is_empty():
		return false
	return DirAccess.rename_absolute(ProjectSettings.globalize_path(temp),ProjectSettings.globalize_path(FILE)) == OK


static func restore(scene: Node, data: Dictionary) -> void:
	var tree := scene.get_tree()
	var player := scene.get_node("Player")
	for key in FIELDS:
		if key in ["inventory","documents"]:
			GameState.get(key).assign(data.state[key])
		else:
			GameState.set(key,data.state[key])
	for key in PLAYER:
		player.set(key,data.player[key])
	player.camera_pivot.rotation.y = data.player.yaw
	player.get_node("CameraPivot/PitchPivot").rotation.x = data.player.pitch
	player.flashlight.visible = player.flashlight_on
	for door in tree.get_nodes_in_group("doors"):
		var info = data.doors.get(str(door.name))
		if info:
			door.locked = info.locked
			door.is_open = info.open
			door.hinge.rotation.y = deg_to_rad(door.open_angle_degrees) if info.open else 0.0
			door.collision_shape.disabled = info.open
			door.door_body.collision_layer = 0 if info.open else 1
	for target in tree.get_nodes_in_group("interactables"):
		if target.has_method("restore_drawer") and target._drawer:
			var id := str(target.name)
			if data.opened.has(id) or GameState.collected_drawers.has(id):
				target.restore_drawer(GameState.collected_drawers.has(id))
	for enemy in tree.get_nodes_in_group("infected"):
		var info = data.enemies.get(str(enemy.name))
		if info:
			enemy.position = info.position
			enemy.rotation.y = info.yaw
			enemy.health = info.health
			if enemy.health <= 0:
				enemy.queue_free()
	GameState.generator_changed.emit(GameState.generator_restored)
	GameState.refresh_objective()
	GameState.inventory_changed.emit(GameState.inventory)
	GameState.journal_changed.emit(GameState.documents)
	GameState.objective_changed.emit(GameState.objective_text)
	player._emit_status()
