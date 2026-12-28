# Protótipo Godot — render, mundo e integração

- **Status:** em execução
- **Dono:** `godot-prototipo`
- **Branch:** `frente/godot-prototipo` · **Worktree:** `.worktrees/godot-prototipo`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-28
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/godot-prototipo/HANDOFF.md), [`docs/TESTE_MANUAL.md`](../../TESTE_MANUAL.md)
- **Bíblia de referências (leitura obrigatória):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir **ambiência**, **mood cores** e época 2003 antes de mexer em mundo/render.

## Objetivo

Deixar o render mais leve, o mundo visualmente menos quadrado e integrar o personagem riggado, a UI final e os assets procedurais ao protótipo, em coordenação com as demais frentes. Bugs e erros do jogo existente (console, dano de arma em infectados etc.) são da frente `correcao-bugs`.

## Contexto inicial

- Baseline intacto no commit `f144b2b`; nenhuma alteração de código foi aplicada ainda.
- Godot 4.8 stable, GL Compatibility, cena principal `scenes/Main.tscn`.
- Em 2026-12-27 os P0 de console limpo e dano de arma em infectados passaram para a frente [`correcao-bugs`](2026-12-27-correcao-bugs.md) (BUG-001 e BUG-002 em [`docs/BUGS.md`](../../BUGS.md)). Esta frente não é dona desse backlog.

## Passos

### P1 — Render mais leve

- [ ] Registrar baseline de desempenho no PC de referência (FPS/tempo de quadro, draw calls, luzes, sombras e picos) na cena inicial e em combate.
- [ ] Revisar sombras direcionais, luzes, materiais, número de `MeshInstance3D` (árvores, estruturas, personagens), distâncias de visibilidade e opções de qualidade do GL Compatibility.
- [ ] Otimizar (ex.: `MultiMesh` para árvores, materiais compartilhados, agrupamento de malhas, corte de luzes/sombras sem perda visual) e registrar o ganho mensurável antes/depois.

**Progresso parcial (2026-12-27, subagente de `godot-prototipo`) — simplificação inicial feita por leitura/edição de cenas, sem executar o Godot, sem testes e sem medir FPS (pedido explícito do humano). Nenhum item acima foi marcado como concluído porque não há medição:**

- `project.godot`: atlas de sombra direcional e posicional reduzidos de 4096 para 2048.
- `scenes/Main.tscn`: `DirectionalLight3D` mantém sombra, com 2 splits (`directional_shadow_mode = 1`), distância máxima de 60 m e `shadow_blur = 1.5`.
- `scenes/props/Tree.tscn`: `visibility_range_end = 80.0` com fade de 10 m (`visibility_range_fade_mode = 1`) nos 7 `MeshInstance3D`; `cast_shadow = 0` em `RootA`, `RootB` e `Canopy4`; colisão preservada. `MultiMesh` não foi tentado (arriscado sem abrir o editor) e fica como próximo passo.
- `scenes/player/Player.tscn`: `Flashlight` sem sombra (`shadow_enabled = false`) e `cast_shadow = 0` em 8 malhas pequenas do personagem.
- `scenes/world/ModelEnhancements.tscn`: `cast_shadow = 0` nas 121 malhas de detalhe; as 2 `OmniLight3D` já estavam sem sombra.
- `scenes/world/ArchitectureFixes.tscn`: `cast_shadow = 0` em 11 malhas de detalhe; as 5 `OmniLight3D` já estavam sem sombra.
- `scenes/world/Cabana07.tscn`: `cast_shadow = 0` em 26 malhas de piso/estrada/trilha e props pequenos.
- `scenes/props/Interactable.tscn`, `scenes/actors/Infected.tscn`, `scenes/actors/Actor.tscn`: `cast_shadow = 0` em malhas minúsculas.
- Validação: só revisão textual dos `.tscn` (IDs de recursos, `load_steps` e chaves sem duplicidade; nós referenciados por scripts e colisões intactos).
- **Pendente:** baseline antes×depois no PC de referência (comparar com `c265ecd`), validação visual no Godot gráfico (lanterna sem sombra, fade das árvores a 70–80 m, sombra direcional até 60 m), `MultiMesh` para as árvores, `cast_shadow = 0` nos glTF instanciados (5 caixotes e 3 lamparinas) e demais otimizações listadas acima.

### P1 — Mundo visualmente menos quadrado

- [ ] Substituir primitivos do cenário por modelos 3D onde houver maior impacto visual, começando pelos assets disponíveis (Poly Haven) e depois pelos lotes do Asset Forge.
- [ ] Melhorar iluminação, composição, proporções e detalhes do mapa, preservando colisões e o fluxo da missão.
- [ ] Integrar o personagem riggado e as animações entregues por `personagem-rigging`; preservar o contrato de nós ou atualizar os scripts em conjunto.

### P1 — Integração de assets procedurais

- [ ] Integrar lotes do Asset Forge catalogados por `assets-procedurais`, um lote por commit, registrando créditos/licenças em `docs/ASSET_CREDITS.md`.

## Escopo e limites

- Não editar `scripts/game_ui.gd`, `scripts/minimap.gd` e `scenes/ui/` (pertencem a `ui` e `interfaces-jogador`) sem combinar; pedidos de gancho de UI vão para o `HANDOFF.md`.
- Alterações em `scripts/player.gd`, `scripts/infected.gd`, `scripts/actor.gd` e nas cenas de personagem para encaixar rig/animações devem preservar a lógica de combate, IA e input; alinhar com `personagem-rigging` antes de mexer.
- Bugs e erros do jogo existente são registrados em [`docs/BUGS.md`](../../BUGS.md) e tratados por `correcao-bugs`; regressões introduzidas por esta frente são corrigidas aqui mesmo.
- Não commitar `.godot/` nem builds; trabalho na branch `frente/godot-prototipo`, com push ao final para integração da `coordenacao`.

## Critério de conclusão

- [ ] Ganho de performance registrado (baseline × depois).
- [ ] Mundo com melhorias visuais relevantes e assets integrados documentados.
- [ ] Personagem riggado e UI final integrados sem quebrar o fluxo principal (P0 de console e dano de arma acompanhados em `docs/BUGS.md`).
- [ ] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados; commits na branch e push feitos.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">
