# Personagem principal e elenco — rigging, animações e modelagem procedural

- **Status:** concluído — entrega integrada em `main` em 2026-12-29
- **Dono:** `personagem-rigging`
- **Branch:** `frente/personagem-rigging` · **Worktree:** `.worktrees/personagem-rigging`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-29
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/personagem-rigging/HANDOFF.md), [`docs/ASSET_CREDITS.md`](../../ASSET_CREDITS.md), [`gerar_variantes.py`](../../em-desenvolvimento/personagem-texturas/gerar_variantes.py)
- **Bíblia de referências (leitura obrigatória):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — bloco **geometria** (proporções, arquétipos, vestuário) e época 2003.

## Objetivo

Substituir as malhas primitivas de jogador, NPCs e infectados por personagens 3D com rig humanoide Quaternius (CC0) e animações ricas, com **modelagem procedural** de texturas e equipamentos:

- **Jogadora:** policial feminina conforme a imagem de referência do humano — cabelo castanho escuro em coque, jaqueta naval azul-marinho com patch dourado "POLICE" no ombro, rádio no peito, cinto de serviço com coldre/bolsas, calça cargo azul-marinho, botas pretas de combate, pele bronzeada.
- **NPCs e infectados:** arquétipos do bloco **geometria** da bíblia (sobrevivente com mochila, homem mais velho barbudo, sobrevivente armado, infectado tático de colete "POLICE", policial infectado, paciente de roupa clara de enfermaria, horda).

## Contexto

- Os packs Quaternius (`Universal Base Characters`, `UAL1` e `UAL2` Standard) foram copiados para `assets/characters/` com licença CC0; os corpos ficam em `base/`, cabelos/barba em `hair/` e os clipes em `animations/`.
- O rig tem 65 ossos, ~1,80 m; no wrapper `Model` o personagem olha para **+Z** no espaço do esqueleto (frente do gear = +Z; direita = -X). A cena `Player.tscn` herda essa orientação e o `player.gd` continua tratando `-Z` como frente do `CharacterBody3D`.
- `scripts/character_animations.gd` monta a `AnimationLibrary` em runtime remapeando as trilhas da UAL para o esqueleto do corpo.
- `scripts/character_model.gd` envolve o corpo, aplica textura normal/roughness, cabelo/barba e os equipamentos procedurais de `scripts/character_gear.gd` (cinto, coldre, bolsas, rádio, distintivo, patches, colete tático "POLICE").
- Texturas de variante são geradas por `docs/em-desenvolvimento/personagem-texturas/gerar_variantes.py` (Pillow), repintando o atlas por região com a paleta de cada arquétipo e adicionando sujeira/sangue procedurais.
- A skill `blender-image-to-3d` foi avaliada, mas o Blender 4.2+ não está instalado na máquina; a modelagem 3D ficou na pipeline procedural em Godot de modelagem (texturas por zona de UV + gear por osso) sobre os rigs Quaternius CC0.

## Passos

- [x] Importar packs Quaternius CC0 e registrar em `docs/ASSET_CREDITS.md`.
- [x] Montar rig humanoide (masculino/feminino), biblioteca de animações e arma presa ao osso `hand_r`.
- [x] Adaptar `player.gd`, `infected.gd` e `actor.gd` ao novo rig sem mudar dano/IA/input/câmera.
- [x] Desenhar mapeamento de arquétipos da bíblia para jogadora, NPCs e infectados.
- [x] Gerar texturas procedurais das variantes (policial, NPC barbudo, sobrevivente, infectado policial, paciente, tático).
- [x] Implementar equipamentos procedurais por ossos (policial, tático) e barba do NPC.
- [x] Trocar `Player.tscn` para o corpo feminino de policial e atualizar `Infected.gd`/`Actor.gd` para os arquétipos.
- [x] Validar em jogo: animações, arma, variantes de infectados, NPCs e sobrevivente; console limpo no Godot 4.8.
- [x] Registrar leitura da bíblia (bloco conferido), atualizar plano/memória, commitar e fazer push da branch.

## Escopo e limites

- A frente é dona dos novos assets de personagem, das cenas `scenes/player/Player.tscn`, `scenes/actors/*.tscn`, `scenes/characters/*.tscn` e dos scripts de rig/modelo/gear.
- Alterações em `scripts/player.gd`, `scripts/infected.gd` e `scripts/actor.gd` ficam restritas ao necessário para encaixar rig/animação/variantes; não mudar regras de dano, IA, input ou câmera.
- `scripts/player.gd` é compartilhado com `godot-prototipo`; avisar no handoff.
- Não editar `scripts/game_ui.gd`, `scripts/minimap.gd`, `scripts/game_state.gd`, nem cenas de mundo (única exceção: duas propriedades `archetype` em `scenes/world/Cabana07.tscn`, documentadas no handoff).
- Trabalhar na branch `frente/personagem-rigging`, com push ao final para integração da `coordenacao`.

## Critério de conclusão

- [x] Jogadora policial, NPCs e infectados visíveis com os arquétipos da bíblia e equipamentos procedurais.
- [x] Animações principais funcionando em jogo e sem conflito com o sistema procedural antigo.
- [x] Arma alinhada e combate validado (incluindo dano em infectados).
- [x] Sem erros novos no console; impacto de performance registrado.
- [x] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados; commits na branch e push feitos.

## Resultado (preencher ao mover para executados/)

- **Data:** 2026-12-29
- **Entregue:** jogadora policial feminina (corpo feminino Quaternius, cabelo em coque, uniforme naval, cinto de serviço com coldre/bolsas/algemas, distintivo, rádio com antena e patches de ombro), NPC funcionário barbudo, sobrevivente ferida de camisola manchada e infectados com arquétipos `police`/`patient`/`tactical` (colete escuro com "POLICE" e ombreiras). Todos com animações UAL1/UAL2 (jogador: 15 clipes; infectados: idle/walk/attack/hit/death; NPC: idle/talk) e arma presa ao osso `hand_r`.
- **Commits/links:** `6be0f0b` (packs Quaternius CC0 + texturas procedurais), `4002e84` (CharacterModel/CharacterAnimations/CharacterGear + wrappers), `7e68683` (integração de cenas/scripts + 2 `archetype` em `Cabana07.tscn`), `a8a2ac6` (docs/memória/teste da entrega), `ebb50ea` (merge com `origin/main` `a81309a`, preservando 31 verificações de `tests/integracao_cabana.gd`) e commit de encerramento desta integração.
- **Integração e aceite:** autorizada explicitamente pelo humano no chat em 2026-12-29 ("usar esses modelos que já me deu... quero a remodelagem dos personagens lá"), como exceção pontual à pausa de produção do `origin/main` (`a81309a`); registrada em `HANDOFF.md`/`HISTORICO.md`/`MEMORIAS.md` da frente. Validação pós-merge: `--import`, `Main.tscn` headless `--quit-after 120` (exit 0, apenas o warning pré-existente de UID do glTF Poly Haven), `tests/pose_paciente.gd` (resultado=true) e `tests/integracao_cabana.gd` (31 verificações, 0 falhas). Prioridade: P1/P4 funcional (elenco 3D); bíblia conferida no bloco **geometria** e **época 2003**. Sem medição formal de FPS e sem revisão gráfica presencial humana após o merge.
- **Aprendizados duráveis:** ver [`MEMORIAS.md`](../../agentes/personagem-rigging/MEMORIAS.md) (frente do modelo = +Z no esqueleto; `BoneAttachment3D` sob nó filho exige `use_external_skeleton` + `external_skeleton` + `bone_name` após entrar na árvore; `archetype` separado de `variant`; Blender ausente na máquina).
