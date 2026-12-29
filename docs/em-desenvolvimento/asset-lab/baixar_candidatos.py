#!/usr/bin/env python3
"""Reproduz somente os arquivos de avaliação CC0 verificados. Não instala no jogo."""
import hashlib, io, json, pathlib, sys, urllib.request, zipfile
manifest=pathlib.Path(__file__).with_name('assets-lock.json')
root=pathlib.Path(sys.argv[1] if len(sys.argv)>1 else 'asset_lab_download').resolve()
root.mkdir(parents=True,exist_ok=True)
archive_cache={}
def sha(b): return hashlib.sha256(b).hexdigest()
def download(url):
    with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Dead Case asset lab (CC0 evaluation)'}),timeout=60) as r:
        return r.read(35_000_000)
for f in json.loads(manifest.read_text(encoding='utf-8'))['files']:
    dst=(root/f['path']).resolve()
    if not dst.is_relative_to(root):raise ValueError('Destino inválido')
    if dst.exists():
        if sha(dst.read_bytes())!=f['sha256']: raise ValueError('Arquivo existente diferente: '+str(dst))
        print('OK (existente)',f['path']);continue
    if 'archive_member' in f:
        arc=archive_cache.get(f['url'])
        if arc is None:
            arc=download(f['url'])
            if sha(arc)!=f['archive_sha256']:raise ValueError('ZIP diferente: '+f['url'])
            archive_cache[f['url']]=arc
        with zipfile.ZipFile(io.BytesIO(arc)) as z: b=z.read(f['archive_member'])
    else:b=download(f['url'])
    if len(b)!=f['bytes'] or sha(b)!=f['sha256']:raise ValueError('Arquivo diferente: '+f['url'])
    dst.parent.mkdir(parents=True,exist_ok=True)
    dst.write_bytes(b)
    print('OK',f['path'])
print('Concluído. Avaliar no laboratório; não copiar automaticamente para Main.')
