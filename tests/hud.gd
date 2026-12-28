extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var scene = load("res://scenes/Main.tscn").instantiate()
	root.add_child(scene)
	current_scene = scene
	var ui = scene.get_node("GameUI")
	ui._begin_mission()
	var previous = ui.full_hud
	ui.full_hud = false
	await process_frame
	await process_frame
	var ok = not ui.weapon_card.visible and not ui.minimap_control.visible
	ui.flash_damage()
	ui.set_aiming(true)
	await process_frame
	await process_frame
	ok = ok and ui.weapon_card.visible and ui.vitals.visible
	ui.full_hud = true
	await process_frame
	await process_frame
	ok = ok and ui.minimap_control.visible
	ui.full_hud = previous
	ui._show_pause()
	await process_frame
	ok = ok and not ui.minimap_control.visible
	ui._show_journal()
	ui.journal_tabs[3].pressed.emit()
	await process_frame
	ok = ok and ui.journal_map.is_visible_in_tree() and not ui.minimap_control.visible
	print("HUD e mapa ",ok)
	quit(0 if ok else 1)
