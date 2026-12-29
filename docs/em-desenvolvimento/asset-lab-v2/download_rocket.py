import json,urllib.request,hashlib,concurrent.futures
from pathlib import Path
treefile=Path('rocket-tree.json')
if not treefile.exists():
 treefile.write_bytes(urllib.request.urlopen('https://api.github.com/repos/microsoft/Microsoft-Rocketbox/git/trees/0943055db6ec570bcef9f2c8b41c9e5467c808f9?recursive=1',timeout=60).read())
tree=json.loads(treefile.read_text()); sha=tree['sha']
assert sha=='0943055db6ec570bcef9f2c8b41c9e5467c808f9'
names=['Police_Female_01','Business_Female_01','Male_Adult_02','Medical_Male_01','Security_Female_01','Police_Male_02']
jobs=[]
for x in tree['tree']:
 p=x['path']; parts=p.split('/')
 if len(parts)<6 or parts[:2]!=['Assets','Avatars'] or parts[3] not in names: continue
 name=parts[3]; f=parts[-1]
 if f==name+'.fbx' or (parts[4]=='Textures' and f.endswith('.tga') and any('_'+k+'_' in f for k in ['body','head','opacity','equipment','helmet','hat']) and ('color.tga' in f or f.endswith('_normal.tga'))):
  jobs.append((p,x['size'],x['sha']))
def download(job):
 p,n,gitsha=job; path=Path('raw')/p; path.parent.mkdir(parents=True,exist_ok=True)
 url='https://raw.githubusercontent.com/microsoft/Microsoft-Rocketbox/'+sha+'/'+p
 if not path.exists() or path.stat().st_size!=n:
  path.write_bytes(urllib.request.urlopen(url,timeout=80).read())
 data=path.read_bytes();got=hashlib.sha1(('blob '+str(len(data))+'\0').encode()+data).hexdigest()
 assert len(data)==n and got==gitsha,(p,n,len(data),gitsha,got)
 print('PASS',p,len(data),flush=True)
 return {'path':str(path),'url':url,'bytes':n,'sha256':hashlib.sha256(data).hexdigest(),'git_blob':gitsha}
with concurrent.futures.ThreadPoolExecutor(max_workers=8) as e:out=list(e.map(download,jobs))
Path('rocket-source-lock.json').write_text(json.dumps(out,indent=2))
