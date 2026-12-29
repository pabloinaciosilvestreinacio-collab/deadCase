extends SceneTree

# Entrada de laboratório. Não muda a cena exportada nem os controles.
const MODEL := "res://docs/evidencias/rocketbox/ual/patrulha.glb"
var pilot: Node3D
var motion: AnimationPlayer
var player: CharacterBody3D
var hands: Grip
var drawer_count := -1
var taking := false
var previous_clip := ""

class Grip extends SkeletonModifier3D:
	var actor: CharacterBody3D
	var weight := 0.0
	var palm := Vector3.ZERO

	func turn(rig: Skeleton3D, joint: String, tip: String, direction: Vector3) -> void:
		var index := rig.find_bone(joint)
		var pose := rig.get_bone_global_pose(index)
		var axis := rig.get_bone_global_pose(rig.find_bone(tip)).origin-pose.origin
		var wanted := rig.global_basis.inverse()*actor.global_basis*direction
		var delta := Quaternion(axis.normalized(),wanted.normalized())
		pose.basis = Basis(Quaternion.IDENTITY.slerp(delta,weight))*pose.basis
		rig.set_bone_global_pose(index,pose)

	var anchors := {}
	var last := {}
	var pairs := 0
	var drift_before := 0.0
	var drift_after := 0.0
	var measure := false

	func plant(rig: Skeleton3D,side: String) -> void:
		var prefix := "Bip01 "+side+" "
		var hip := rig.find_bone(prefix+"Thigh")
		var knee := rig.find_bone(prefix+"Calf")
		var foot := rig.find_bone(prefix+"Foot")
		var toe := rig.find_bone(prefix+"Toe0")
		var marker := rig.to_global(rig.get_bone_global_pose(toe).origin)
		var gap := marker.y-actor.global_position.y
		if not actor.is_on_floor() or gap>.065 or actor.velocity.length()<.25:
			anchors.erase(side)
			return
		if not anchors.has(side):
			if gap>.04:
				return
			anchors[side]=marker
		var drift: Vector3 = anchors[side]-marker
		drift.y=0
		var shift := drift.limit_length(.32)*(1.0-smoothstep(.04,.065,gap))
		var a := rig.get_bone_global_pose(hip)
		var b := rig.get_bone_global_pose(knee)
		var c := rig.get_bone_global_pose(foot)
		var thigh := b.origin-a.origin
		var shin := c.origin-b.origin
		var reach := c.origin-a.origin+rig.global_basis.inverse()*shift
		var axis := reach.normalized()
		var span := minf(reach.length(),thigh.length()+shin.length()-.0001)
		var along := (span*span+thigh.length_squared()-shin.length_squared())/(2*maxf(.001,span))
		var bend := (rig.global_basis.inverse()*-actor.global_basis.z).slide(axis)
		if bend.length_squared()<.00001:
			return
		var upper := axis*along+bend.normalized()*sqrt(maxf(0,thigh.length_squared()-along*along))
		a.basis = Basis(Quaternion(thigh.normalized(),upper.normalized()))*a.basis
		b.origin = a.origin+upper
		b.basis = Basis(Quaternion(shin.normalized(),(axis*span-upper).normalized()))*b.basis
		c.origin = a.origin+axis*span
		rig.set_bone_global_pose(hip,a)
		rig.set_bone_global_pose(knee,b)
		rig.set_bone_global_pose(foot,c)

	var handle: Node3D
	var error := INF
	var raw_error := INF

	func pull(rig: Skeleton3D) -> void:
		var elapsed: float = .85-actor.interaction_pose_timer
		var blend := smoothstep(.05,.29,elapsed)*(1.0-smoothstep(.49,.74,elapsed))
		if blend<=0 or not is_instance_valid(handle):
			return
		var spine := rig.find_bone("Bip01 Spine")
		var back := rig.get_bone_global_pose(spine)
		var right := (rig.global_basis.inverse()*actor.global_basis.x).normalized()
		back.basis = Basis(right,-.69*blend)*back.basis
		rig.set_bone_global_pose(spine,back)
		reach_left(rig,handle.to_global(Vector3(-.07,0,.016)),blend)

	func reach_left(rig: Skeleton3D,goal: Vector3,blend: float) -> void:
		var upper := rig.find_bone("Bip01 L UpperArm")
		var lower := rig.find_bone("Bip01 L Forearm")
		var wrist := rig.find_bone("Bip01 L Hand")
		var finger := rig.find_bone("Bip01 L Finger2")
		var a := rig.get_bone_global_pose(upper)
		var b := rig.get_bone_global_pose(lower)
		var c := rig.get_bone_global_pose(wrist)
		var palm_offset := (rig.get_bone_global_pose(finger).origin-c.origin)*.8
		var reach := rig.to_local(goal)-palm_offset-a.origin
		var arm := b.origin-a.origin
		var fore := c.origin-b.origin
		var axis := reach.normalized()
		var pole := (rig.global_basis.inverse()*actor.global_basis*Vector3(-1,-1,.35)).slide(axis)
		if pole.length_squared()<.00001 or reach.length()<.001:
			return
		var span := clampf(reach.length(),absf(arm.length()-fore.length())+.001,arm.length()+fore.length()-.001)
		var along := (span*span+arm.length_squared()-fore.length_squared())/(2*span)
		var elbow := axis*along+pole.normalized()*sqrt(maxf(0,arm.length_squared()-along*along))
		var target := axis*span-elbow
		var bend := Basis(Quaternion.IDENTITY.slerp(Quaternion(arm.normalized(),elbow.normalized()),blend))
		var flex := Basis(Quaternion.IDENTITY.slerp(Quaternion(fore.normalized(),target.normalized()),blend))
		raw_error = rig.to_global(c.origin+palm_offset).distance_to(goal)
		a.basis = bend*a.basis
		b.origin = a.origin+bend*arm
		b.basis = flex*b.basis
		c.origin = b.origin+flex*fore
		rig.set_bone_global_pose(upper,a)
		rig.set_bone_global_pose(lower,b)
		rig.set_bone_global_pose(wrist,c)
		error = rig.to_global(c.origin+palm_offset).distance_to(goal)

	func _process_modification() -> void:
		var rig := get_skeleton()
		for side in ["L","R"]:
			var toe := rig.find_bone("Bip01 "+side+" Toe0")
			var raw := rig.to_global(rig.get_bone_global_pose(toe).origin)
			plant(rig,side)
			var adjusted := rig.to_global(rig.get_bone_global_pose(toe).origin)
			if measure and raw.y-actor.global_position.y<.04:
				if last.has(side):
					var prior: Array = last[side]
					drift_before += (raw-Vector3(prior[0])).slide(Vector3.UP).length()
					drift_after += (adjusted-Vector3(prior[1])).slide(Vector3.UP).length()
					pairs+=1
				last[side]=[raw,adjusted]
			else:
				last.erase(side)
		pull(rig)
		if weight>0:
			var pitch := clampf(asin(clampf(-actor.camera.global_basis.z.y,-1,1)),-.72,.72)
			for side in ["R","L"]:
				var prefix: String = "Bip01 "+side+" "
				var sign_x := 1.0 if side=="R" else -1.0
				turn(rig,prefix+"UpperArm",prefix+"Forearm",Vector3(.08*sign_x,-.56 if side=="L" else -.25,-1).rotated(Vector3.RIGHT,pitch))
				turn(rig,prefix+"Forearm",prefix+"Hand",Vector3(-.60*sign_x,.81 if side=="L" else .48,-1).rotated(Vector3.RIGHT,pitch))
				turn(rig,prefix+"Hand",prefix+"Finger2",Vector3(-.07*sign_x,.30 if side=="L" else -.3,-1).rotated(Vector3.RIGHT,pitch))
				for digit in range(1,5):
					var finger := prefix+"Finger"+str(digit)
					var bent := .32 if digit==1 and side=="R" else 1.0
					turn(rig,finger,finger+"1",Vector3(-sign_x*.52,-bent,-.32))
					turn(rig,finger+"1",finger+"2",Vector3(-sign_x*.58,-.45,bent*.46))
		var wrist := rig.get_bone_global_pose(rig.find_bone("Bip01 R Hand")).origin
		var knuckle := rig.get_bone_global_pose(rig.find_bone("Bip01 R Finger2")).origin
		palm = rig.to_global(wrist.lerp(knuckle,.94))
		var forward := (rig.global_basis*(knuckle-wrist)).normalized()
		var look: Vector3 = -actor.camera.global_basis.z
		var direction := forward.slerp(look,weight).normalized()
		var up := actor.global_basis.x if absf(direction.y)>.97 else Vector3.UP
		if not rig.is_visible_in_tree():
			return
		actor.weapon_visual.global_transform = Transform3D(Basis.looking_at(direction,up),palm)
		if weight>0 and actor.interaction_pose_timer<=0:
			reach_left(rig,actor.weapon_visual.to_global(Vector3(-.035,-.038,-.017)),weight)

func _initialize():
	scene_changed.connect(attach)
	call_deferred("change_scene_to_file","res://scenes/Main.tscn")

func attach():
	player = current_scene.get_node("Player")
	var args := OS.get_cmdline_user_args()
	if args.has("elenco") and not preload("res://tests/elenco_main.gd").install(current_scene):
		quit(1)
		return
	if not args.has("base"):
		var state := GLTFState.new()
		var loader := GLTFDocument.new()
		if loader.append_from_file(MODEL,state)!=OK:
			quit(1)
			return
		pilot = loader.generate_scene(state)
		player.add_child(pilot)
		pilot.rotation.y = PI
		motion = pilot.find_children("*","AnimationPlayer")[0]
		for clip in motion.get_animation_list():
			motion.get_animation(clip).loop_mode = Animation.LOOP_LINEAR if clip in ["idle","low_idle","walk","run","crouch","sprint"] else Animation.LOOP_NONE
		motion.play("idle")
		motion.advance(0)
		var original = player.human_visual.find_child("Skeleton3D",true,false)
		original.skeleton_updated.disconnect(player._align_weapon_visual)
		var rig = pilot.find_children("*","Skeleton3D")[0]
		hands = Grip.new()
		hands.actor = player
		rig.add_child(hands)
		previous_clip = ""
		# O nó raiz vazio conserva os contratos de visibilidade e morte do jogador.
		player.human_anim=null
		for child in player.human_visual.get_children():
			child.free()
		if player.find_children("*","Skeleton3D",true,false).size()!=1:
			quit(1)
			return
		if not physics_frame.is_connected(sync):
			physics_frame.connect(sync)
	if args.has("qa"):
		call_deferred("prove",args[0])

func sync():
	if not is_instance_valid(player) or paused:
		return
	pilot.visible = player.visual.visible
	var count: int = root.get_node("GameState").collected_drawers.size()
	if player.interaction_pose_timer<=0:
		taking = false
	elif drawer_count>=0 and count>drawer_count:
		taking = true
	drawer_count = count
	var speed := player.get_real_velocity().slide(Vector3.UP).length()
	var clip := "idle"
	var duration := 0.0
	if player.dead:
		clip = "death"
	elif player.dodge_timer>0:
		clip = "roll"
		duration = .34
	elif player.hit_reaction_timer>0:
		clip = "hit"
		duration = .35
	elif player.melee_timer>0:
		clip = ["jab","cross","push"][clampi(player.melee_combo-1,0,2)]
		duration = [.42,.46,.56][clampi(player.melee_combo-1,0,2)]
	elif player.reload_timer>0:
		clip = "reload"
		duration = .75
	elif player.interaction_pose_timer>0:
		clip = "pickup" if taking else "interact"
		duration = .85
	elif player.crouching:
		clip = "low_idle" if speed<.25 else "crouch"
	elif speed>.25:
		clip = "sprint" if speed>4.5 else ("run" if speed>3.0 else "walk")
	if clip!="interact":
		hands.handle=null
	elif is_instance_valid(player.current_interactable) and player.current_interactable.get("_opening")==true:
		hands.handle=player.current_interactable.get_node_or_null("Gaveta/Puxador")
	var rate := 1.0
	if duration>0:
		rate = motion.get_animation(clip).length/duration
	elif clip in ["walk","run","sprint","crouch"]:
		rate = clampf(speed/{"walk":1.5,"run":2.65,"sprint":4.4,"crouch":1.05}[clip],.48,2.05)
	if previous_clip!=clip:
		var strides := ["walk","run","sprint","crouch"]
		var phase := -1.0
		if previous_clip in strides and clip in strides:
			phase = motion.current_animation_position/motion.current_animation_length
		previous_clip = clip
		motion.play(clip,.075 if duration>0 else .16)
		if phase>=0:
			motion.seek(motion.current_animation_length*phase,false)
	motion.speed_scale = rate
	player.weapon_visual.visible = root.get_node("GameState").has_weapon and clip not in ["interact","pickup","death","roll"]
	var sight: bool = player.aiming and duration==0 and not player.dead
	hands.weight = move_toward(hands.weight,1.0 if sight else 0.0,8.0/Engine.physics_ticks_per_second)


func prove(folder: String):
	RenderingServer.render_loop_enabled=false
	var ui = current_scene.get_node("GameUI")
	ui._begin_mission()
	ui.hide()
	var state = root.get_node("GameState")
	var lens := Camera3D.new()
	current_scene.add_child(lens)
	var start := player.position
	var ok := true
	for tick in 307:
		match tick:
			4: Input.action_press("move_forward")
			32: Input.action_press("run")
			52:
				Input.action_release("run")
				Input.action_press("crouch")
			76:
				Input.action_release("crouch")
				Input.action_release("move_forward")
			88:
				state.has_weapon=true
				state.inventory_changed.emit(state.inventory)
				Input.action_press("aim")
			116: Input.action_release("aim")
			130:
				player.magazine = 3
				state.add_item("ammo_9mm","Munição","ammo",9)
				var event := InputEventAction.new()
				event.action="reload"
				event.pressed=true
				Input.parse_input_event(event)
				var release := event.duplicate()
				release.pressed=false
				Input.parse_input_event(release)
			174:
				player.position=Vector3(20.24,.02,.99)
				player.velocity=Vector3.ZERO
				player.camera_pivot.global_rotation=Vector3.ZERO
			186,248: Input.action_press("interact")
			188,250: Input.action_release("interact")
		await physics_frame
		if hands:
			hands.measure = tick<76
		if tick not in [22,46,72,108,111,114,128,150,216,242,272,306]:
			continue
		if tick in [111,114,150,216,272]:
			lens.global_position=player.global_position+Vector3(-.82 if tick==111 else .92,1.52,-1.08)
			lens.look_at(player.global_position+Vector3(0,1.39,-.28))
			if tick>=205:
				lens.global_position=player.global_position+Vector3(-.92,1.68,.35)
				lens.look_at(player.global_position+Vector3(0,1.12,-.48))
			lens.current=true
		else:
			player.camera.current=true
		paused=true
		if DisplayServer.get_name()!="headless":
			RenderingServer.render_loop_enabled=true
			await RenderingServer.frame_post_draw
			var file := ("piloto" if pilot else "base")+str(tick)+".jpg"
			ok = ok and root.get_texture().get_image().save_jpg(folder.path_join(file),.95)==OK
			RenderingServer.render_loop_enabled=false
		print(tick," ",motion.current_animation if pilot else player.human_anim.current_animation," ",player.position," mira ",player.aiming)
		if tick==72:
			ok = ok and start.distance_to(player.position)>3
		if tick==150:
			ok = ok and player.reload_timer>0 and player.magazine==player.magazine_size and (not pilot or motion.current_animation=="reload")
		if tick==272:
			print("Fusível ",state.has_item("fuse"))
			ok = ok and state.has_item("fuse") and (not pilot or motion.current_animation=="pickup")
		if tick==216:
			if hands:
				print("Erro da palma esquerda antes/depois (m) ",hands.raw_error," / ",hands.error)
				ok = ok and hands.error<.025 and hands.error<hands.raw_error
			ok = ok and current_scene.get_node("Cabana07/FusePickup")._opened and not state.has_item("fuse")
			ok = ok and (not pilot or motion.current_animation=="interact")
		if tick==108 or tick==114:
			ok = ok and player.aiming and player.weapon_visual.visible
			if hands:
				print("Desvio da palma ",hands.palm.distance_to(player.weapon_visual.global_position)," apoio antes/depois ",hands.raw_error," / ",hands.error)
				ok = ok and hands.error<.02 and hands.error<hands.raw_error
				ok = ok and hands.weight>.98 and hands.palm.distance_to(player.weapon_visual.global_position)<.015
		paused=false
	if hands:
		print("Pares ",hands.pairs," deslocamento médio antes/depois (m) ",hands.drift_before/maxi(1,hands.pairs)," / ",hands.drift_after/maxi(1,hands.pairs))
		ok = ok and hands.pairs>0
	quit(0 if ok else 1)
