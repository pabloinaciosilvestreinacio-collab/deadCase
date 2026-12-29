extends SceneTree

func _initialize():
	call_deferred("run")

func ticks(n):
	for i in n:
		await physics_frame

func photo(name):
	if DisplayServer.get_name() == "headless":
		return
	RenderingServer.render_loop_enabled = true
	await RenderingServer.frame_post_draw
	if root.get_texture().get_image().save_png("res://docs/evidencias/elenco/"+name+".png") != OK:
		quit(1)
	RenderingServer.render_loop_enabled = false

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	ui._begin_mission()
	ui.hide()
	var player = scene.get_node("Player")
	player.set_physics_process(false)
	var cam = Camera3D.new()
	scene.add_child(cam)
	cam.current = true
	RenderingServer.render_loop_enabled = false
	var origin = player.global_position
	cam.global_position = origin + Vector3(2.1,1.35,1.3)
	cam.look_at(origin+Vector3(0,1,-.87))
	await ticks(4)
	var ok = true
	for id in ["Infected_Cabin","Infected_Cabin_Second","Infected_Infirmary"]:
		var actor = scene.get_node("Cabana07/"+id)
		var hp = player.health
		actor.global_position = origin + Vector3(0,0,-1.18)
		await ticks(4)
		ok = ok and actor.contact_delay > 0 and hp == player.health
		await photo(actor.variant)
		cam.global_position = origin + Vector3(.84,1.45,.78)
		cam.look_at(actor.global_position + Vector3(0,1.24,0))
		await photo(actor.variant+"-rosto")
		cam.global_position = origin + Vector3(2.1,1.35,1.3)
		cam.look_at(origin+Vector3(0,1,-.87))
		player.global_position = origin + Vector3(0,0,3)
		await ticks(5)
		ok = ok and actor.contact_delay == 0 and player.health == hp
		player.global_position = origin
		var n = 0
		while actor.contact_delay <= 0 and n < 3 * Engine.physics_ticks_per_second:
			n += 1
			await physics_frame
		await ticks(ceil(actor.contact_delay * Engine.physics_ticks_per_second) + 2)
		ok = ok and player.health == hp - actor.damage
		print(actor.variant," contato ",hp-player.health," esperado ",actor.damage)
		actor.take_damage(300)
		await ticks(Engine.physics_ticks_per_second + 3)
		ok = ok and actor.dead and actor.collision_layer == 0 and actor.human_anim.assigned_animation == "death"
		await photo(actor.variant+"-queda")
		actor.hide()
	print("Contato e esquiva ",ok)
	quit(0 if ok else 1)
