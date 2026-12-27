# Protótipo Godot — render, mundo e integração

- **Status:** em execução
- **Dono:** `godot-prototipo`
- **Branch:** `frente/godot-prototipo` · **Worktree:** `.worktrees/godot-prototipo`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-27
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/godot-prototipo/HANDOFF.md), [`docs/TESTE_MANUAL.md`](../../TESTE_MANUAL.md)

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
