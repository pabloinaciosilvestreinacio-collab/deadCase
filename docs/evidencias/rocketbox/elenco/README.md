# Ensaio de elenco em Main

[Microsoft Rocketbox](https://github.com/microsoft/Microsoft-Rocketbox/tree/0943055db6ec570bcef9f2c8b41c9e5467c808f9/Assets/Avatars), [MIT](../LICENSE.md). FBX de Export e TGAs de Textures reunidos por nome de pasta, ver fontes.sha256. Animações de Quaternius [UAL1 CC0](../../../../tools/personagem/fonte/ual/License.txt). Conversão, materiais, escala, retarget e alterações de postura no Blender 4.3.2.

Para cada pasta, por exemplo Business_Female_01, rodar na raiz do projeto

    blender -b -t 2 -P tools/personagem/ual_rocketbox.py -- /tmp/cast/Business_Female_01

Copiar GLBs para esta pasta e criar /tmp/castview. Para repetir a prova

    godot --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/elenco_ual.gd -- /tmp/castview

| Candidato | Detalhe | Vista sobre o ombro |
|---|---|---|
| Business_Female_01 | [Repouso](recepcao0.jpg) | [Gesto](recepcao1.jpg) |
| Police_Male_01 | [Repouso](parceiro0.jpg) | [Passo](parceiro1.jpg) |
| Male_Adult_03 | [Maca](ferido0.jpg) | [Sentado](ferido1.jpg) |
| Male_Adult_02 | [Passo](common0.jpg) | [Golpe](common1.jpg) |
| Medical_Male_01 | [Corrida](stalker0.jpg) | [Golpe](stalker1.jpg) |
| Police_Male_02 | [Passo](brute0.jpg) | [Golpe](brute1.jpg) |

Main pausada, câmera de inspeção, clipes amostrados em 24% e 58%. O ensaio mede deslocamento da mão direita desde o primeiro quadro em metros, sem medir contato. A posição na maca foi corrigida para liberar as canelas. Os demais usam a mesma entrada para comparação. Ainda faltam pesos e contatos em movimento contínuo, identidade de 2003, desgaste e diferenciação do brute em relação ao parceiro. O traje formal da candidata não define o funcionário canônico. Nenhuma troca no elenco ativo ou na IA.
