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
- **Personagens 3D (`assets/characters/`) — Quaternius, CC0 / QAL v1.0:**
  - `assets/characters/base/`: corpos `Superhero_Male_FullBody.gltf` e `Superhero_Female_FullBody.gltf` (Universal Base Characters) com atlas, normal e roughness; licença em `LICENSE_Quaternius_UniversalBaseCharacters.txt`.
  - `assets/characters/hair/`: `Hair_Buns`, `Hair_Long`, `Hair_SimpleParted`, `Hair_Buzzed` e `Hair_Beard` (glTF + texturas `T_Hair_1/2`) do mesmo pacote.
  - `assets/characters/animations/`: `UAL1_Standard.glb` e `UAL2_Standard.glb` (Universal Animation Library 1 e 2, variante Standard sem root motion); licença em `LICENSE_Quaternius_UAL.txt`.
  - `assets/characters/variants/`: texturas de corpo por arquétipo (policial, NPC, sobrevivente e infectados) geradas proceduralmente por `docs/em-desenvolvimento/personagem-texturas/gerar_variantes.py` a partir dos atlas Quaternius.
  - Equipamentos procedurais (cinto de serviço, coldre, bolsas, rádio, distintivo, patches e colete tático "POLICE") são gerados em código por `scripts/character_gear.gd`; não há assets externos adicionais.
