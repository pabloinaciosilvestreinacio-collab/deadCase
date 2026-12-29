import urllib.request,json,hashlib,concurrent.futures
from pathlib import Path
assets=['old_bed_frame','wheelchair_01','metal_office_desk','painted_wooden_cabinet','vintage_radio_transceiver']
catalogfile=Path('poly-assets.json')
if not catalogfile.exists():
 catalogfile.write_bytes(urllib.request.urlopen('https://api.polyhaven.com/assets?t=models',timeout=60).read())
catalog=json.loads(catalogfile.read_text())
def dl(url):return urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'DeadCaseAssetLab/2.0 (game asset testing)'}),timeout=80).read()
def get(a):
 d=json.loads(dl('https://api.polyhaven.com/files/'+a))['gltf']['1k']['gltf'];files={a+'_1k.gltf':d}|d.get('include',{});out=[]
 for n,v in files.items():
  f=Path('test-project/models/props')/a/n;f.parent.mkdir(parents=True,exist_ok=True)
  data=dl(v['url']);assert hashlib.md5(data).hexdigest()==v['md5'];assert len(data)==v['size'];f.write_bytes(data)
  out.append({'path':str(f.relative_to('test-project')),'url':v['url'],'sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data),'md5':v['md5']})
 print('PASS',a,catalog[a].get('authors'),flush=True)
 return {'asset':a,'source':'https://polyhaven.com/a/'+a,'license':'CC0','authors':catalog[a].get('authors'),'files':out}
with concurrent.futures.ThreadPoolExecutor(max_workers=5) as e: out=list(e.map(get,assets))
Path('poly-lock.json').write_text(json.dumps(out,indent=2))
