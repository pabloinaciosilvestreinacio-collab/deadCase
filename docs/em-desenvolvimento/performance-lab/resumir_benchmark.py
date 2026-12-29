"""Resume JSONs brutos do Lab04, sem confundir geometria com render."""
import json,sys,math,statistics
def pct(vals,p):
    vals=sorted(vals)
    return vals[max(0,math.ceil(len(vals)*p)-1)]
def median(frames,key):
    v=[f[key] for f in frames if f.get(key) is not None]
    return statistics.median(v) if v else None
def summarize(d):
    if d["mode"]=="inventory":
        return {"sha":d["sha"],"mode":"inventory","main":d["inventory"]["base_triangles_instances"],"lago":d["subtrees"]["Cabana07/Lago"]["base_triangles_instances"]}
    out=[]
    for r in d["runs"]:
        f=r["frames"]; ms=[x["ms"] for x in f if x["ms"]>0]
        if not ms: continue
        out.append({"repeat":r["repeat"],"frames":len(ms),"elapsed_ms":r["elapsed_ms"],"fps":len(ms)*1000/sum(ms),"p50_ms":pct(ms,.5),"p95_ms":pct(ms,.95),"p99_ms":pct(ms,.99),"over_50ms":sum(v>50 for v in ms),"over_100ms":sum(v>100 for v in ms),"median_draw_calls":median(f,"draw_calls"),"median_primitives":median(f,"primitives"),"median_static_bytes":median(f,"memory_static_bytes")})
    return {k:d.get(k) for k in ["sha","site","variant","gpu_adapter","window_size","viewport_texture_size","scaling_3d_scale","world_paused_no_ui"]}|{"runs":out}
if __name__=="__main__":
    print(json.dumps([summarize(json.load(open(p,encoding="utf8"))) for p in sys.argv[1:]],indent=2))
