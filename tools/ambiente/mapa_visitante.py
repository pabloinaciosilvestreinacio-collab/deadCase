"""Gera uma prancha turística a partir das coordenadas XZ do minimapa."""
import re
import subprocess
from pathlib import Path
import tempfile
root = Path(__file__).resolve().parents[2]
source = (root/'scripts/minimap.gd').read_text()
names = ['RECEPTION','CABIN 07','STORAGE','FIRST AID','GENERATOR','EVACUATION','LAKE DOCK']
sectors = re.findall(r'"([^"]+)": Rect2\(([^)]+)\)',source)
assert [k for k,v in sectors] == ['RECEPÇÃO','CABANA 07','DEPÓSITO','ENFERMARIA','GERADOR','EXTRAÇÃO','CAIS']
def xy(x,z):
    return 523+10*x, 459+10*z
def label(x,y,name,size=20,color='#17392f'):
    return f'<text x="{x}" y="{y}" fill="{color}" font-size="{size}" font-weight="bold" text-anchor="middle">{name}</text>'
parts=['''<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="832" font-family="DejaVu Sans">
<rect width="1024" height="832" fill="#efe4c2"/>
<rect x="18" y="18" width="988" height="796" rx="8" stroke="#254239" stroke-width="4" fill="none"/>
<path fill="#274539" d="M20 20H1004V76H20Z"/>
<path fill="#7da6aa" d="M20 410Q100 391 151 470T182 640Q117 730 20 668Z"/>
<path fill="#beccb0" d="M28 98L173 81Q109 246 250 362L222 450Q122 382 28 398ZM827 85H995V789H711Q851 638 825 537T827 85ZM247 627Q281 593 372 668L447 792H190Z"/>
<path stroke="#9b5539" stroke-width="3" d="M944 163V119L936 137M944 119L952 137"/>
<path stroke="#26493c" stroke-width="6" d="M50 755H150"/>''',
label(512,59,'P I N E W O O D     /     E C O   R E S O R T',30,'#f5e8bf'),
label(944,111,'N'),label(100,785,'10 m'),label(96,535,'LAKE')]
for x,z in [(72,160),(120,194),(92,282),(154,325),(888,230),(952,290),(890,327),(934,526),(877,587),(314,722),(379,754)]:
    parts.append(f'<path transform="translate({x} {z})" fill="#476c50" d="M0 -30L-14 -6H-8L-19 12H-3V21H3V12H19L8 -6H14Z"/>')
for line in source.split('var trails := [')[1].split('for trail in trails')[0].splitlines():
    points = [xy(float(a),float(b)) for a,b in re.findall(r'Vector2\(([-.\d]+),([-.\d]+)\)',line)]
    if points:
        nodes = ' '.join(f'{x},{y}' for x,y in points)
        parts.append(f'<polyline points="{nodes}" fill="none" stroke="#a68153" stroke-linejoin="round" stroke-linecap="round" stroke-width="10"/>')
for i,(_,dims) in enumerate(sectors):
    x,z,w,h = map(float,dims.split(','))
    x,y=xy(x,z)
    w,h=w*10,h*10
    parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="#466251" stroke="#254239" stroke-width="3"/>')
    if i<5:
        parts.append(f'<path d="M{x} {y}l{w/2} {h/2}l{w/2} {-h/2}Z" fill="#678464"/>')
    parts.append(label(x+w/2,y+h/2+9 if i in (0,4) else y-11,names[i],19,'#fff5d4' if i in (0,4) else '#17392f'))
parts += [label(640,775,'ENTRY MAP',20,'#8f351c'),'<circle cx="578" cy="729" r="13" fill="#ac4626" stroke="white" stroke-width="4"/>','</svg>']
with tempfile.TemporaryDirectory() as tmp:
    svg=Path(tmp)/'map.svg'
    svg.write_text('\n'.join(parts))
    subprocess.run(['inkscape',str(svg),'--export-filename='+str(root/'assets/environment/orientacao/mapa.png')],check=True)
