"""Usar exclusivamente numa cópia descartável do checkpoint c920302; valida hashes."""
from pathlib import Path
import argparse,hashlib,json,shutil
p=argparse.ArgumentParser()
p.add_argument('project',type=Path);p.add_argument('--confirmar-copia-descartavel',action='store_true',required=True)
p.add_argument('--candidate',type=Path,default=Path(__file__).with_name('rock-pilot.glb'))
a=p.parse_args();root=a.project.resolve();meta=json.loads(Path(__file__).with_name('hashes.json').read_text())
assert (root/'project.godot').is_file() and a.confirmar_copia_descartavel
hashfile=lambda x:hashlib.sha256(x.read_bytes()).hexdigest()
for path,digest in meta['original'].items(): assert hashfile(root/path)==digest,path
scene=root/'scenes/world/Lago.tscn';assert hashfile(scene)==meta['Lago-original.tscn']
assert hashfile(a.candidate)==meta['rock-pilot.glb']
dest=root/'assets/lab04/rock-pilot.glb';assert not dest.exists()
old='res://assets/models/polyhaven/rock_moss_set_01/rock_moss_set_01_1k.gltf'
new='res://assets/lab04/rock-pilot.glb'
s=scene.read_text();assert s.count(old)==1
dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(a.candidate,dest)
scene.write_text(s.replace(old,new),encoding='utf-8')
print('Piloto aplicado apenas à cópia. Reimporte; não publique sem gates.')
