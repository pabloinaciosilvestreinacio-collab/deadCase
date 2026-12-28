# Patrulha · anatomia e movimento

Revisão de 28/12/2026 a partir de 42a26df. Modelo e teste em 9123d7a. A direção de geometria da Bíblia e a descrição da referência de uniforme fornecida por Pablo orientaram o trabalho. Avaliação artística em aberto.

| Base 42a26df | Revisão |
| --- | --- |
| ![Anterior](evidencias/patrulha/anterior.png) | ![Close](evidencias/patrulha/close.png) |

## Seleção da base

Comparei duas morfologias femininas adultas CC0 sobre a topologia MakeHuman, preservando o esqueleto e o UV. É uma comparação de formas da mesma família de malhas. Usei as mesmas sardas, câmera e luz para isolar diferenças de anatomia. Os dois estudos abaixo são intermediários, com o erro de encaixe do cabelo que motivou a correção.

| Estudo A | Estudo B |
| --- | --- |
| ![A](evidencias/patrulha/estudo-a.png) | ![B](evidencias/patrulha/estudo-b.png) |

Escolhi A pelo contorno mais definido do nariz e do queixo e pela menor correção vertical para preservar os pivôs. B exigia compensação de 1,505 unidades da malha de origem contra 0,50 em A. Os objetos de cabelo e sobrancelha tinham coordenadas de outra pose. A versão atual os monta pelas referências baricêntricas e deslocamentos do arquivo de vestuário. O cabelo usa recorte de transparência e a pele recebeu mapa de cor e relevo, com rugosidade 0,58. As ombreiras da polo foram estreitadas. O colete e a mochila compartilham normal de tecido. [Créditos e fontes](ASSET_CREDITS.md).

## Movimento na missão

| Repouso | Corrida |
| --- | --- |
| ![Repouso](evidencias/patrulha/repouso.png) | ![Corrida](evidencias/patrulha/corrida.png) |
| Agachamento | Mira |
| ![Agachada](evidencias/patrulha/agachada.png) | ![Mira](evidencias/patrulha/mira.png) |

![Perfil](evidencias/patrulha/perfil.png)

O clipe anterior de mira abaixava os braços uma vez por ciclo. A nova pose mantém os cotovelos flexionados e aproxima as mãos. A pistola virtual segue o punho direito e a forma Empunhadura flexiona os dedos na mira. O raio, dano, câmera, colisão e movimentação não foram alterados. A distância entre a origem da arma e o punho foi 0,085 m e o produto escalar das direções da arma e da câmera foi 1,0. Isso mede alinhamento, não contato dos dedos.

A mão esquerda ainda fica atrás da empunhadura em perfil. Os olhos permanecem fixos, há contraste excessivo nos cílios e pouca mobilidade dos ombros. A pistola ainda é uma representação provisória. Falta observar a transição de mira em inclinações extremas e o contato dos pés. Não propagar aos demais personagens.

## Reprodução

Blender 4.3.2, Godot 4.8 stable GL Compatibility, Xvfb e Mesa llvmpipe. O Blender avisou sobre a seleção do primeiro sampler nas texturas com alfa. Conferi a máscara de cabelo na importação. As imagens TPS usam o controlador e a câmera da missão. As vistas de inspeção usam câmera adicional, sem luz extra. As entradas são simuladas. O teste avança a física entre vistas com renderização suspensa. A taxa fixa serve à reprodução, não mede desempenho.

```sh
python tools/personagem/tecido_patrulha.py
blender -b --python-exit-code 1 -P tools/personagem/gerar_protagonista.py
godot --headless --import
godot --headless --script tests/verificar_personagem.gd
godot --headless --script tests/pose_paciente.gd
godot --headless --script tests/integracao_cabana.gd
godot --audio-driver Dummy --resolution 640x360 --script tests/integracao_cabana.gd
godot --audio-driver Dummy --fixed-fps 30 --resolution 960x540 --script tests/patrulha.gd -- /tmp/patrulha-
```

Importação sem erros, 19 ossos, 26 clipes obrigatórios verificados, oito amostras da pose do paciente e 31 verificações de integração em cada modo sem falhas. A malha passou de 36.912 para 39.056 triângulos e o GLB de 4,83 para cerca de 9,5 MiB, com 32 animações. Faltam medições em 4 GB e i3-7100, LOD e percurso manual. Não houve validação de áudio.
