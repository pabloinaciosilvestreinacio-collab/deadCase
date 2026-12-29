extends SceneTree

# Renderiza a arte do menu uma vez. A câmera da missão nunca é substituída no jogo.
func _initialize():
	call_deferred("render")

func render():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	scene.get_node("GameUI").hide()
	var camera = Camera3D.new()
	scene.add_child(camera)
	camera.current = true
	camera.fov = 56
	camera.position = Vector3(-29.7,2.12,17.6)
	camera.look_at(Vector3(-42,1.53,11.5))
	var wood = StandardMaterial3D.new()
	wood.albedo_texture = load("res://assets/textures/polyhaven/weathered_planks_diff_1k.jpg")
	wood.albedo_color = Color(.34,.24,.17)
	wood.roughness = .8
	for x in [-1.39,-.34,.74,1.39]:
		beam(camera,wood,Vector3(x,0,-1.45),Vector3(.085,2.05,.12))
	for y in [-.64,.44,.74]:
		beam(camera,wood,Vector3(0,y,-1.45),Vector3(3.86,.058,.115))
	beam(camera,wood,Vector3(0,-.705,-1.36),Vector3(3.86,.10,.46))
	var warm = OmniLight3D.new()
	camera.add_child(warm)
	warm.position = Vector3(1.19,-.18,-.75)
	warm.light_color = Color("ffad65")
	warm.light_energy = .85
	warm.omni_range = 2
	for i in 4:
		await RenderingServer.frame_post_draw
	quit(root.get_texture().get_image().save_jpg("res://assets/interface/janela.jpg",.94))

func beam(parent,mat,pos,dimensions):
	var mesh = MeshInstance3D.new()
	mesh.mesh = BoxMesh.new()
	mesh.mesh.size = dimensions
	mesh.material_override = mat
	mesh.position = pos
	parent.add_child(mesh)
