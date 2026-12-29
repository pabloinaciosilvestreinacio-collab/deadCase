extends SceneTree
var failed := 0
func _initialize():
    call_deferred("run")
func gather(path: String, paths: Array[String]):
    var d = DirAccess.open(path)
    if d == null: return
    for sub in d.get_directories():
        if not sub.begins_with("."): gather(path.path_join(sub), paths)
    for f in d.get_files():
        if f.get_extension() in ["gltf","glb"]: paths.append(path.path_join(f))
func count_nodes(n: Node, result: Dictionary):
    if n is MeshInstance3D and n.mesh != null: result.meshes += 1
    if n is Skeleton3D: result.bones += n.get_bone_count()
    if n is AnimationPlayer: result.clips += n.get_animation_list().size()
    for c in n.get_children(): count_nodes(c, result)
func run():
    var paths: Array[String] = []
    gather("res://assets", paths)
    paths.sort()
    for p in paths:
        var s = ResourceLoader.load(p)
        if s is PackedScene:
            var node = s.instantiate()
            var result = {"meshes":0,"bones":0,"clips":0}
            count_nodes(node,result)
            var good = result.meshes > 0
            if p.ends_with("UAL1_Standard.glb") or p.ends_with("UAL2_Standard.glb"):
                good = good and result.bones > 0 and result.clips >= 43
            if p.ends_with("Mannequin_F.glb"): good = good and result.bones > 0
            if not good: failed += 1
            print(("PASS" if good else "FAIL_EMPTY"),"|", p,"|", result)
            node.free()
        else:
            failed += 1
            print("FAIL_LOAD|", p)
    print("TOTAL=",paths.size()," PASS=",paths.size()-failed," FAIL=",failed)
    quit(1 if failed else 0)
