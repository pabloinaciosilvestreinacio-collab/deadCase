extends SceneTree
var assets: Array[String] = []
var rows: Array[Dictionary] = []
var fails: int = 0
func _initialize() -> void:
	call_deferred("_run")
func files(dir:String) -> void:
	var d := DirAccess.open(dir)
	if d == null: return
	for f in d.get_files():
		if f.ends_with(".glb") or f.ends_with(".gltf"): assets.append(dir.path_join(f))
	for sub in d.get_directories():
		files(dir.path_join(sub))
func tree(n: Node, arr:Array[Node]) -> void:
	arr.append(n)
	for c in n.get_children(): tree(c,arr)
func capture(sk:Skeleton3D) -> Array[Transform3D]:
	var r:Array[Transform3D]=[]
	for i in sk.get_bone_count(): r.append(sk.get_bone_pose(i))
	return r
func _run() -> void:
	files("res://models")
	assets.sort()
	for asset in assets:
		var row:Dictionary={"asset":asset,"triangles":0,"meshes":0,"surfaces":0,"skeletons":0,"bones":0,"animations":[],"passed":false}
		var scene:=load(asset) as PackedScene
		if scene == null:
			fails+=1
			rows.append(row)
			continue
		var instance:=scene.instantiate()
		root.add_child(instance)
		await process_frame
		var all:Array[Node]=[]
		tree(instance,all)
		var sks:Array[Skeleton3D]=[]
		var anims:Array[AnimationPlayer]=[]
		var bounds := AABB()
		var have_bounds:=false
		var skinned:=0
		for n in all:
			if n is MeshInstance3D and n.mesh!=null:
				row.meshes+=1
				row.triangles+=int(n.mesh.get_faces().size()/3)
				row.surfaces+=n.mesh.get_surface_count()
				var b:AABB=n.global_transform*n.get_aabb()
				bounds=b if not have_bounds else bounds.merge(b)
				have_bounds=true
				if n.skin!=null:skinned+=1
			elif n is Skeleton3D:
				sks.append(n)
				row.skeletons+=1
				row.bones+=n.get_bone_count()
			elif n is AnimationPlayer: anims.append(n)
		row["skinned_meshes"]=skinned
		row["bounds_xyz_m"]=[bounds.size.x,bounds.size.y,bounds.size.z]
		row["bounds_min_xyz_m"]=[bounds.position.x,bounds.position.y,bounds.position.z]
		var animated_count:=0
		for ap in anims:
			for clip in ap.get_animation_list():
				var a:=ap.get_animation(clip)
				ap.play(clip)
				ap.seek(a.length*.15,true)
				var before:Array[Transform3D]=capture(sks[0]) if not sks.is_empty() else []
				ap.seek(a.length*.67,true)
				var after:Array[Transform3D]=capture(sks[0]) if not sks.is_empty() else []
				var changed:=0
				for i in before.size():
					if not before[i].is_equal_approx(after[i]): changed+=1
				if changed>0:animated_count+=1
				row.animations.append({"name":str(clip),"secs":a.length,"tracks":a.get_track_count(),"bones_changed":changed})
				ap.stop()
		var zombie:=asset.get_file().begins_with("zombie_")
		var infected:=asset.get_file().begins_with("Infectado_")
		var human:=asset.get_extension()=="glb" and not zombie and not "/props/" in asset
		var good:bool=row.meshes>0 and row.triangles>0 and have_bounds
		if zombie: good=good and row.bones>=50 and skinned>0 and animated_count>=5
		if human: good=good and row.bones>=75 and skinned>0 and bounds.size.y>1.4 and bounds.size.y<2.5
		if infected: good=good and animated_count>=5
		row.passed=good
		if not good:fails+=1
		rows.append(row)
		print("ASSET ",asset," ",row.triangles," tri ",row.bones," bones ",row.animations.size()," clips / ",animated_count," changing / ",row.bounds_xyz_m," pass=",good)
		instance.queue_free()
		await process_frame
	var f:=FileAccess.open("res://resultado.json",FileAccess.WRITE)
	f.store_string(JSON.stringify({"passed":assets.size()-fails,"total":assets.size(),"failures":fails,"assets":rows},"  "))
	f.close()
	print("LAB V2 RESULTADO ",assets.size()-fails,"/",assets.size())
	quit(0 if fails==0 else 1)
