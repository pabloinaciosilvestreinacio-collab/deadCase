"""Blender 4.3.2, peças de cena originais do plantão e do resgate."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pinewood_parts import b, part, lettering, export, palette
from math import pi

# Acessório fictício monobloco. Superfície externa apenas, com pivô na palma.
ink=palette['ink'].node_tree.nodes["Principled BSDF"]
original=ink.inputs["Base Color"].default_value[:]
ink.inputs["Base Color"].default_value=(.095,.112,.13,1)
for name in ['ink','steel']:
    node=palette[name].node_tree.nodes["Principled BSDF"]
    node.inputs['Metallic'].default_value=.24
    node.inputs['Roughness'].default_value=.37
part('ink',0,.043,-.068,.05,.054,.224,.009)
part('steel',0,.062,-.068,.044,.014,.217,.004)
part('ink',0,.024,-.061,.043,.04,.195,.009)
part('ink',0,-.034,.011,.043,.132,.064,.009)
b.context.object.rotation_euler.x=.19
part('ink',0,-.095,.023,.051,.016,.068,.005)
part('ink',0,-.009,-.049,.016,.012,.08,.005)
part('ink',0,.003,-.08,.018,.032,.014,.005)
for side in [-1,1]:
    part('olive',side*.021,-.041,.013,.006,.086,.046,.004)
    b.context.object.rotation_euler.x=.19
    for i in range(7):
        part('steel',side*.0255,.044,.004+i*.005,.002,.026,.002,0)
    for i in range(8):
        part('ink',side*.024,-.072+i*.008,.019-i*.0015,.002,.002,.034,0)
    part('steel',side*.025,.017,-.012,.003,.009,.029,.001)
part('ink',0,.075,.028,.035,.014,.018,.003)
part('ink',0,.074,-.159,.009,.012,.018,.002)
part('enamel',0,.075,-.149,.005,.005,.001,0)
export('acessorio_servico')
ink.inputs["Base Color"].default_value=original
for name in ['ink','steel']:
    node=palette[name].node_tree.nodes["Principled BSDF"]
    node.inputs['Metallic'].default_value=0
    node.inputs['Roughness'].default_value=.54
# Prancheta, lápis e receptor portátil na ponta livre da mesa de D-06.
part('olive',.57,.026,.06,.47,.052,.61,.018)
part('enamel',.57,.056,.065,.41,.009,.54,0)
part('steel',.57,.065,-.182,.17,.014,.064,.004)
for i in range(10):
    part('ink',.55,.062,-.102+i*.041,.31 if i%3 else .22,.002,.004,0)
part('red',.789,.071,.057,.015,.015,.244,.004)
part('ink',-.637,.072,.15,.31,.144,.131,.026)
part('glass',-.637,.074,.216,.266,.105,.008,.003)
lettering('VHF',-.64,.074,.222,.062,'enamel')
for i in range(4):
    part('steel',-.735+i*.062,.147,.15,.04,.009,.022,.001)
export('controle_turno')
# Maca de evacuação com estrutura dobrável, manta e bolsa presas por cintas.
for x in [-.332,.332]:
    part('steel',x,.69,0,.032,.052,2.13,.014)
    for s in [-1,1]:
        part('ink',x,.69,s*.977,.042,.056,.195,.015)
        part('steel',x,.39,0,.034,.041,1.63,.01)
        b.context.object.rotation_euler.x=s*.339
        part('steel',x,.122,s*.77,.069,.134,.048,.01)
        part('ink',x,.076,s*.77,.077,.053,0,.009,0,'y')
        b.context.object.rotation_euler.y=pi/2
for z in [-.77,0,.77]:
    part('steel',0,.66,z,.68,.04,.033,.009)
part('olive',0,.731,0,.643,.107,1.79,.05)
part('enamel',0,.814,-.617,.523,.092,.36,.045)
for i in range(5):
    part('glass',0,.795+.021*i,.14,.574-i*.01,.04,.91,.019)
for z in [-.12,.456]:
    part('ink',0,.904,z,.619,.016,.069,.006)
    part('steel',.074,.919,z,.091,.019,.076,.004)
    for x in [-.306,.306]:
        part('ink',x,.827,z,.017,.162,.069,.006)
part('red',0,.979,.173,.387,.157,.326,.056)
part('enamel',0,1.06,.173,.176,.005,.051,0)
part('enamel',0,1.06,.173,.051,.005,.176,0)
export('maca_resgate')
