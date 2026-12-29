# ASSET CREDITS — Dead Case: Operação Cabana 07

Todos os assets listados abaixo foram verificados quanto à licença gratuita para uso em jogos (CC0 ou Quaternius Asset License v1.0). Nenhum executável ou asset pago foi incluído.

## 1. Floresta e Natureza
- **KayKit - Forest Nature Pack**
  - URL: https://kaylousberg.itch.io/kaykit-forest
  - Licença: CC0 (sem crédito obrigatório)
  - Formatos: `.FBX`, `.GLTF`, `.OBJ` + atlas `1024x1024`
- **Quaternius — Stylized Nature MegaKit**
  - URL: https://quaternius.com/packs/stylizednaturemegakit.html
  - Licença: CC0 / QAL v1.0
  - Formatos: `.FBX`, `.OBJ`, `.glTF`, `.Blend`
- **Quaternius — Ultimate Nature Pack**
  - URL: https://quaternius.com/packs/ultimatenature.html
  - Licença: CC0 / QAL v1.0
  - Formatos: `.FBX`, `.OBJ`, `.Blend`

## 2. Cabanas, Interiores, Veículos e Props (Ambientação 2003)
- **Quaternius — Survival Pack** (53 itens de sobrevivência e primeiros socorros)
  - URL: https://quaternius.com/packs/survival.html
  - Licença: CC0 / QAL v1.0
- **Quaternius — Ultimate House Interior Pack** (123 peças de interior: portas, janelas, móveis)
  - URL: https://quaternius.com/packs/ultimatehomeinterior.html
  - Licença: CC0 / QAL v1.0
- **Quaternius — Ultimate Furniture Pack** (20 camas, cadeiras, mesas)
  - URL: https://quaternius.com/packs/ultimatefurniture.html
  - Licença: CC0 / QAL v1.0
- **Quaternius — Cars Pack** (8 veículos)
  - URL: https://quaternius.com/packs/cars.html
  - Licença: CC0 / QAL v1.0
- **Quaternius — Ultimate Guns Pack** (40 armas)
  - URL: https://quaternius.com/packs/ultimategun.html
  - Licença: CC0 / QAL v1.0

## 3. Personagens, Zumbis e Animações (Godot 4.8)
- **Quaternius — Universal Base Characters** (6 personagens base com rig humanoide)
  - URL: https://quaternius.com/packs/universalbasecharacters.html
  - Licença: CC0 / QAL v1.0
  - Formatos: `.FBX`, `.OBJ`, `.glTF`, `.Blend`
- **Quaternius — Universal Animation Library 1 & 2** (250+ animações de locomoção, combate, armas e zumbi)
  - URL 1: https://quaternius.com/packs/universalanimationlibrary.html
  - URL 2: https://quaternius.com/packs/universalanimationlibrary2.html
  - Licença: CC0 / QAL v1.0
  - Formatos: `.FBX`, `.GLB`, `.Blend`
- **Quaternius — Zombie Apocalypse Kit** (60 modelos: sobreviventes animados, zumbis, props/veículos)
  - URL: https://quaternius.com/packs/zombieapocalypsekit.html
  - Licença: CC0 / QAL v1.0
  - Formatos: `.FBX`, `.OBJ`, `.glTF`, `.Blend`

## 4. Texturas PBR (Poly Haven — CC0)
Baixar em **1K ou 2K** (ideal para o renderizador Compatibility / hardware modesto) usando mapa **Normal (GL)** `nor_gl`:
- **Solo e floresta**: `forest_ground_06`, `forest_ground_05`, `mud_forest`, `leaf_scattered_gravel`
- **Madeira e cabanas**: `wood_trunk_wall`, `wooden_rough_planks`, `weathered_planks`, `wood_peeling_paint_weathered`, `bark_brown_01`
- **Metal e ferrugem**: `rust_coarse_01`, `rusty_metal_02`, `rusty_metal_05`
- URL base: https://polyhaven.com/textures

## 5. Assets efetivamente baixados e integrados ao projeto
Todos os arquivos abaixo são **CC0** (domínio público) do Poly Haven, baixados em resolução **1K** (otimizada para `GL Compatibility`):
- **Texturas PBR (`assets/textures/polyhaven/`)**:
  - `forest_ground_06_diff_1k.jpg` + `forest_ground_06_nor_gl_1k.jpg` (aplicada em `Mat_Ground`)
  - `mud_forest_diff_1k.jpg` + `mud_forest_nor_gl_1k.jpg` (aplicada em `Mat_Road`)
  - `weathered_planks_diff_1k.jpg` + `weathered_planks_nor_gl_1k.jpg` (aplicada em `Mat_Wall`, `Mat_Wood`, `TrimMaterial`, `Tree.tscn`)
  - `rusty_metal_02_diff_1k.jpg` + `rusty_metal_02_nor_gl_1k.jpg` (aplicada em `Mat_Metal`, `RoofSheetMaterial`)
- **Modelos 3D glTF (`assets/models/polyhaven/`)**:
  - `wooden_crate_01/wooden_crate_01_1k.gltf` (Depósito, Recepção e Extração)
  - `vintage_oil_lamp/vintage_oil_lamp_1k.gltf` (Cabana 07, Recepção e Sala do Gerador)
  - `rock_moss_set_01/rock_moss_set_01_1k.gltf` (Formações rochosas nas trilhas da floresta)

## Remodelagem integrada em desenvolvimento

- Personagens humanos com malhas e esqueletos exportados em GLB. A base e os pesos vêm do MakeHuman, com licença CC0. As roupas derivam dos pacotes Shirts 01, Pants 01 e Shoes 01 da comunidade MakeHuman.
- Fontes e licenças em `tools/personagem/fonte/`. Pacotes originais em https://static.makehumancommunity.org/assets/assetpacks/shirts01.html , https://static.makehumancommunity.org/assets/assetpacks/pants01.html e https://static.makehumancommunity.org/assets/assetpacks/shoes01.html . Licença da base em https://static.makehumancommunity.org/about/license.html .
- Biblioteca Universal Animation Library 1 de Quaternius, CC0, em https://quaternius.com/packs/universalanimationlibrary.html . O GLB sem movimento de raiz foi obtido pelo espelho https://github.com/WaviestSun/atelier-packs/releases/tag/characters-1 . SHA-256 `69591853d817488edaa8fd9bf8fc1d821eaeaf789f8627b3cd23b41c4ed67997`. A licença está em `tools/personagem/fonte/ual/License.txt`.
- Galhos de abeto derivados de https://polyhaven.com/a/fir_tree_01 , CC0. O atlas original utilizado está em `assets/environment/agulhas.png` e o recorte em `ramo_abeto.png`.
- Modelos de cama, fachadas, samambaias e margem do lago gerados para o projeto por scripts em `tools/ambiente/`.

## Conjunto de patrulha da protagonista

- Polo_Patrulha.png deriva da polo CC0 de Namuhekam via Polo_Verde.png. Autoria e licença no cabeçalho de `tools/personagem/fonte/vestuario/polo/namuhekam_male_polo_shirt.mhclo`.
- Colete, mochila, ferragens, identificação vetorial, rádio, cinto e penteado são geometria original do projeto em `patrol_kit()`. A inscrição POLICE usa traços próprios. Não há fontes, marcas ou modelos externos novos.

## Anatomia e pele da patrulha

- MakeHuman, [morfologias femininas](https://github.com/makehumancommunity/makehuman/tree/master/makehuman/data/targets/macrodetails), CC0 explícita nos arquivos. Os dois arquivos em fonte/patrulha são os alvos originais caucasian-female-young e asian-female-young. Aplicação parcial, limitada ao pescoço e cabeça. Termos e titulares nos cabeçalhos originais.
- [MakeHuman System Assets](https://static.makehumancommunity.org/assets/assetpacks/makehuman_system_assets.html), pacote CC0, SHA-256 b542127a8e25547c7c29c19f2d1d2adb9a664c80396ecd694095dbc8028a0107. Ponytail01, eyebrow001, low-poly eyes e brown_eye. Texturas de cabelo e olhos reduzidas para 1024 e 512, olhos dessaturados. Cabelo encurtado e remontado pelos pesos do arquivo mhclo.
- MargaretToigo, toigo_light_skin_female_freckles, [Skins 01](https://static.makehumancommunity.org/assets/assetpacks/skins01.html), CC0, SHA-256 do pacote 7495ab99287053bd19ff1636114e64b608994d9f7437fea6cc75ea387f96dba9. Sardas.jpg reduzido para 2048 e Relevo.png derivado do gradiente de luminância a 1024. O relevo é uma aproximação artística.
- A descrição da referência TurboSquid 1235378 orientou a avaliação de proporções. Nenhum arquivo do modelo foi usado.

Sarja, lona e normal de tecido são texturas autorais de 512 px geradas por `tools/personagem/tecido_patrulha.py`. A forma de empunhadura e a pose bimanual foram criadas no gerador do projeto.

A-frame, coberturas, troncos, luminárias, painel de chaves, cortinas, suportes e eletrodutos são malhas originais em `tools/ambiente/gerar_fachadas.py`. Reutilizam as texturas Poly Haven já creditadas. Nenhuma referência visual de terceiros foi redistribuída.

Gavetas, etiquetas, ferragens e modelos digitais de coleta são composições originais em `scripts/interactable.gd`. A frente de madeira reutiliza weathered_planks da Poly Haven.

### R04 · Estudo de atendimento
[Mint, Recepcionista](https://mint.gg/pt/modelos-3d-gratis/recepcionista) · [GLB específico](https://mint.gg/free-3d-models/download/receptionist-character.glb) · CC0, conforme página em 28/12/2026. Sem autor individual identificado. Malha e texturas de origem, 19.782 triângulos, sem skin nem clipes. Adaptação Blender em tools/personagem/recepcao.py com ficha sobre o aparelho, quatro ossos e animação vigilia. Uso em tests/recepcao.gd, separado do elenco ativo.

### Vestuário dos infectados
Do mesmo [pacote oficial MakeHuman](https://static.makehumancommunity.org/assets/assetpacks/makehuman_system_assets.html) já registrado acima. Conferidos os cabeçalhos CC0 de male_casualsuit03, male_casualsuit05, short01 e short04, Data Collection AB, Joel Palmius e Jonas Hauquier. Malhas e mapas de pesos em tools/personagem/fonte/vestuario, tecido a 1024 e cabelo a 512. Adaptação de proporções, postura e movimento no gerador Blender existente, DEADCASE_VARIANT=stalker ou brute.

### Parceiro e paciente
Variantes originais do gerador com as fontes MakeHuman, short01, short04, olhos, sobrancelhas, polo, calça, botas e materiais de patrulha creditados acima. Animações próprias de caminhada e repouso na chegada e postura sentada do paciente.

### Chegada de outono
Prancha, suporte, folhagem e árvores de autoria do projeto. Mapa renderizado com DejaVu Sans pelo Inkscape a partir das coordenadas do próprio jogo. Nenhum arquivo de fonte é distribuído.

Abertura em assets/interface/janela.jpg renderizada com tests/janela.gd, madeira Poly Haven já creditada e câmera exclusiva de captura sobre o lago do projeto.

### Clareira e painel
Utilitário, baliza e quadro auxiliar em assets/environment (resgate, baliza e quadro_aux). Modelagem original desta frente em Blender 4.3.2, reproduzível por tools/ambiente/resgate.py. Identidade fictícia de Pinewood. Nenhum modelo externo incorporado nesses três GLBs.

### Ensaio isolado de personagem
Microsoft Research / Rocketbox, Security_Female_01, Copyright (c) 2020 Microsoft. [Origem](https://github.com/microsoft/Microsoft-Rocketbox/tree/0943055db6ec570bcef9f2c8b41c9e5467c808f9/Assets/Avatars/Professions/Security_Female_01) e [licença MIT integral](evidencias/rocketbox/LICENSE.md). Conversão FBX para GLB, materiais, redução de texturas e animação de flexão original. Uso apenas no ensaio documentado.

O piloto patrulha.glb em docs/evidencias/rocketbox/ual deriva da mesma Security_Female_01 MIT. Alterações de uniforme e retarget de Idle_Loop, Walk_Loop, Jog_Fwd_Loop e Crouch_Fwd_Loop da [Universal Animation Library de Quaternius](https://quaternius.com/packs/universalanimationlibrary.html), [CC0](evidencias/rocketbox/ual/UAL.txt).

Posto de rádio e bancada de registros em assets/environment/posto_radio.glb. Criação original no Blender por tools/ambiente/resgate.py. Sem modelos ou marcas externas.

### Interiores e efeitos pessoais
Modelagem original desta frente em Blender 4.3.2. Os sete GLBs bagagem, cabana_estudo, frente_07, luz_clinica, luz_registro, posto_clinico e registro em assets/environment são gerados por tools/ambiente/resgate.py. Caderno e espiral em scripts/interactable.gd com a gaveta existente. Sem dependência de anúncios comerciais ou imagens de jogos.

Complemento do piloto Rocketbox (MIT) com movimentos da mesma Universal Animation Library 1 Standard de Quaternius (CC0, licença em tools/personagem/fonte/ual). Retarget em tools/personagem/ual_rocketbox.py com sprint, agachamento parado, recarga, interação, coleta, impacto, ataques, esquiva e queda.

Margem do lago derivada de rock_moss_set_01 do Poly Haven (CC0) já creditado acima. Redução de geometria em tools/ambiente/rochas_lago.py. Material, texturas e glTF original preservados.

Ícones SVG originais para o menu de operação, atadura, munição e equipamento em assets/ui/icons. Desenhados por caminhos vetoriais sem biblioteca externa.

### Ensaio de elenco
Seis avatares Microsoft Rocketbox MIT e animações de Quaternius UAL1 CC0. [Origem, licença, modificações, arquivos e reprodução](evidencias/rocketbox/elenco/README.md).

P-03 • Vestígios de sola gerados para Dead Case em scripts/interactable.gd, sem textura externa.

O modo opcional de elenco usa os derivados Rocketbox e UAL1 creditados no ensaio, com desgaste procedural próprio em tests/tecido.gdshader.

### Plantão e resgate
Modelagem original Dead Case, Blender 4.3.2. Os objetos de cena acessorio_servico.glb, controle_turno.glb e maca_resgate.glb são gerados por tools/ambiente/plantao.py com pinewood_parts.py. Acessório fictício sem mecanismo interno. A bancada reutiliza a luminária clínica original. Nenhuma fonte externa nova. O tratamento de tecido do bruto usa a base Rocketbox já creditada no ensaio de elenco.

### Service Pistol • Poly Haven
[Service Pistol](https://polyhaven.com/a/service_pistol) de Mateusz Sadek, [CC0](https://polyhaven.com/license). Arquivos da variante glTF 1k verificados contra os MD5 da [API oficial](https://api.polyhaven.com/files/service_pistol). Blender 4.3.2 e tools/ambiente/servico_visual.py geraram servico_visual.glb, malha de cena estática com exterior A unificado, orientação e pivô adaptados ao jogo, 4.080 triângulos, uma superfície e mapas de 512 px. As imagens extraídas pelo Godot mantêm o sufixo 1k do arquivo de origem. Não há animação interna ou acessórios soltos. A interface conserva o ícone original.
