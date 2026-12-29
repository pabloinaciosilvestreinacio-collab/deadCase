extends SceneTree
## Lab04: copy ONLY to tests/ in a disposable checkpoint; no project state saved.
## -- --mode=inventory|view --site=recepcao-exterior --variant=base|sombras
## --sha=<sha> --out=<absolute.json> --warm-ms=5000 --sample-ms=10000 --repeats=3
const SITES := {
	"recepcao-exterior": [Vector3(5,4,37),Vector3(0,6,20),54.0],
	"recepcao-interior": [Vector3(-.72,1.64,19.25),Vector3(1.35,1.3,14),75.0],
	"cabana07": [Vector3(-20.72,1.64,4.25),Vector3(-18.65,1.3,-1),75.0],
	"deposito": [Vector3(18,1.65,5.5),Vector3(18,1.2,.99),75.0],
	"enfermaria": [Vector3(19.28,1.64,-14.75),Vector3(21.35,1.3,-20),75.0],
	"gerador": [Vector3(-.72,1.64,-24.75),Vector3(1.35,1.3,-30),75.0],
	"lago": [Vector3(-28,8,31),Vector3(-40,0,14),65.0],
	"extracao": [Vector3(-18,2.2,-24),Vector3(-22,1,-27),70.0],
}
var args: Dictionary = {}
var mesh_cache: Dictionary = {}
var mesh_ids: Dictionary = {}
var material_ids: Dictionary = {}
func _initialize() -> void:
	for s in OS.get_cmdline_user_args():
		if s.begins_with("--") and "=" in s:
			var v := s.substr(2).split("=", true, 1)
			args[v[0]] = v[1]
	call_deferred("_run")

func save_result(result: Dictionary) -> bool:
	var dest := str(args.get("out", ""))
	if dest.is_empty() or not dest.is_absolute_path():
		push_error("Lab04: --out must be an absolute path")
		return false
	var f := FileAccess.open(dest,FileAccess.WRITE)
	if f == null:
		push_error("Lab04 failed to write result: "+dest)
		return false
	f.store_string(JSON.stringify(result,"  ")+"\n")
	f.close()
	return true

func count_triangles(mesh: Mesh) -> int:
	if mesh == null:
		return 0
	var id := mesh.get_instance_id()
	if not mesh_cache.has(id):
		# get_faces returns triangle vertices; this is base mesh topology, not a render counter.
		mesh_cache[id] = int(mesh.get_faces().size()/3)
	return int(mesh_cache[id])

func add_mesh(mesh: Mesh) -> void:
	if mesh == null:
		return
	mesh_ids[mesh.get_instance_id()] = true
	for i in mesh.get_surface_count():
		var mat := mesh.surface_get_material(i)
		if mat != null:
			material_ids[mat.get_instance_id()] = true

func scan(node: Node, stats: Dictionary) -> void:
	stats.nodes += 1
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		stats.mesh_nodes += 1
		add_mesh(mi.mesh)
		stats.base_triangles_instances += count_triangles(mi.mesh)
		if mi.material_override != null:
			material_ids[mi.material_override.get_instance_id()] = true
		if mi.cast_shadow != GeometryInstance3D.SHADOW_CASTING_SETTING_OFF:
			stats.mesh_shadow_candidates += 1
	elif node is MultiMeshInstance3D:
		var batch := node as MultiMeshInstance3D
		stats.multimesh_nodes += 1
		if batch.multimesh != null:
			var mm := batch.multimesh
			add_mesh(mm.mesh)
			var amount := mm.visible_instance_count if mm.visible_instance_count >= 0 else mm.instance_count
			stats.multimesh_instances += amount
			stats.base_triangles_instances += count_triangles(mm.mesh)*amount
	elif node is Light3D:
		stats.lights += 1
		if (node as Light3D).shadow_enabled:
			stats.shadow_lights += 1
	elif node is CollisionShape3D:
		stats.collision_shapes += 1
	elif node is Skeleton3D:
		stats.skeletons += 1
		stats.bones += (node as Skeleton3D).get_bone_count()
	elif node is AnimationPlayer:
		stats.animation_players += 1
		stats.animation_entries += (node as AnimationPlayer).get_animation_list().size()
	for child in node.get_children():
		scan(child,stats)

func inventory(node: Node) -> Dictionary:
	var stats := {"nodes":0,"mesh_nodes":0,"mesh_shadow_candidates":0,"multimesh_nodes":0,
		"multimesh_instances":0,"base_triangles_instances":0,"lights":0,"shadow_lights":0,
		"collision_shapes":0,"skeletons":0,"bones":0,"animation_players":0,"animation_entries":0}
	mesh_ids.clear()
	material_ids.clear()
	scan(node,stats)
	stats["unique_mesh_resources"] = mesh_ids.size()
	stats["unique_material_resources_base"] = material_ids.size()
	return stats

func monitor_or_null(id: int, zero_unknown: bool = false) -> Variant:
	var val := Performance.get_monitor(id)
	if zero_unknown and val <= 0.0:
		return null
	return val

func _run() -> void:
	var mode := str(args.get("mode","inventory"))
	var variant := str(args.get("variant","base"))
	var site := str(args.get("site","recepcao-exterior"))
	var headless := DisplayServer.get_name() == "headless"
	if mode not in ["inventory","view"] or variant not in ["base","sombras"] or not SITES.has(site):
		push_error("Lab04 invalid mode, variant, or site")
		quit(2)
		return
	if headless and mode == "view":
		push_error("Lab04 view needs graphics; headless data cannot measure FPS/draw calls")
		quit(2)
		return
	seed(42)
	var start_us := Time.get_ticks_usec()
	var packed := load("res://scenes/Main.tscn") as PackedScene
	if packed == null:
		quit(2)
		return
	var scene := packed.instantiate() as Node3D
	root.add_child(scene)
	current_scene = scene
	await process_frame
	var init_ms := (Time.get_ticks_usec()-start_us)/1000.0
	var ui := scene.get_node_or_null("GameUI")
	var world := scene.get_node_or_null("Cabana07")
	if ui == null or world == null or not ui.has_method("_begin_mission"):
		push_error("Lab04 checkpoint API changed: verify scene and UI")
		quit(2)
		return
	ui.call("_begin_mission")
	# No save checkpoints; this is a disposable run.
	await process_frame
	var result := {
		"schema":"deadcase-lab04-v1","sha":str(args.get("sha","NE")),
		"godot":Engine.get_version_info().string,"mode":mode,"display_driver":DisplayServer.get_name(),
		"rendering_method":RenderingServer.get_current_rendering_method(),
		"gpu_adapter":RenderingServer.get_video_adapter_name(),
		"gpu_vendor":RenderingServer.get_video_adapter_vendor(),
		"cpu":OS.get_processor_name(),"logical_cores":OS.get_processor_count(),
		"system":OS.get_name(),"project_init_ms":init_ms,
		"note":"Inventory includes meshes even if hidden/culled. Base triangle counts include instances, not rendered primitives. No hardware FPS from headless."
	}
	if mode == "inventory":
		var subtrees := {}
		for key in ["Player","Parceiro","GameUI","Cabana07","Cabana07/Bosque","Cabana07/Fachadas","Cabana07/Trilhas","Cabana07/Lago","Cabana07/ModelEnhancements","Cabana07/ArchitectureFixes"]:
			var n := scene.get_node_or_null(key)
			if n != null:
				subtrees[key] = inventory(n)
		# List all direct world roots and their independent statistics; no positional estimation.
		var direct := []
		for child in world.get_children():
			direct.append({"path":str(child.get_path()),"stats":inventory(child)})
		result["inventory"] = inventory(scene)
		result["subtrees"] = subtrees
		result["world_direct"] = direct
		result["memory_static_bytes"] = monitor_or_null(Performance.MEMORY_STATIC, true)
		result["memory_static_peak_bytes"] = monitor_or_null(Performance.MEMORY_STATIC_MAX, true)
		result["render_metrics"] = null
		print("LAB04 structural nodes=",result.inventory.nodes," meshes=",result.inventory.mesh_nodes," triangles=",result.inventory.base_triangles_instances)
		quit(0 if save_result(result) else 1)
		return
	# Render-only, fixed camera. Scene paused, HUD hidden; not a gameplay benchmark.
	if not ui.has_method("_set_economical_shadows"):
		push_error("Lab04 checkpoint API changed: shadows toggle")
		quit(2)
		return
	ui.call("_set_economical_shadows", variant=="sombras")
	ui.hide()
	var camera := Camera3D.new()
	scene.add_child(camera)
	var pose: Array = SITES[site]
	camera.global_position = pose[0]
	camera.look_at(pose[1])
	camera.fov = pose[2]
	camera.make_current()
	paused = true
	Engine.max_fps = 0
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	var warm_ms := clampi(int(args.get("warm-ms","5000")),500,60000)
	var sample_ms := clampi(int(args.get("sample-ms","10000")),1000,120000)
	var repeats := clampi(int(args.get("repeats","3")),1,5)
	result["site"] = site
	result["variant"] = variant
	result["camera"] = {"position":str(pose[0]),"target":str(pose[1]),"fov":pose[2]}
	result["window_size"] = str(DisplayServer.window_get_size())
	result["viewport_texture_size"] = str(root.get_texture().get_size())
	result["scaling_3d_scale"] = root.scaling_3d_scale
	result["vsync_actual"] = DisplayServer.window_get_vsync_mode()
	result["warm_ms"] = warm_ms
	result["sample_ms"] = sample_ms
	result["world_paused_no_ui"] = true
	result["runs"] = []
	for run in repeats:
		var warm_end := Time.get_ticks_msec()+warm_ms
		while Time.get_ticks_msec()<warm_end:
			await RenderingServer.frame_post_draw
		var data := []
		var begin := Time.get_ticks_usec()
		var prev := begin
		while Time.get_ticks_usec()-begin < sample_ms*1000:
			await RenderingServer.frame_post_draw
			var now := Time.get_ticks_usec()
			data.append({"ms":(now-prev)/1000.0,
				"draw_calls":monitor_or_null(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME,true),
				"primitives":monitor_or_null(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME,true),
				"memory_static_bytes":monitor_or_null(Performance.MEMORY_STATIC,true)})
			prev = now
		result.runs.append({"repeat":run+1,"elapsed_ms":(prev-begin)/1000.0,"frames":data})
		print("LAB04 ",site," ",variant," repeat=",run+1," frames=",data.size())
	quit(0 if save_result(result) else 1)
