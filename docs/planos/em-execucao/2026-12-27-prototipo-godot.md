# Protótipo Godot — estabilidade, combate e render

- **Status:** em execução
- **Dono:** `godot-prototipo`
- **Branch:** `frente/godot-prototipo` · **Worktree:** `.worktrees/godot-prototipo`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-27
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/godot-prototipo/HANDOFF.md), [`docs/TESTE_MANUAL.md`](../../TESTE_MANUAL.md)

## Objetivo

Deixar o protótipo jogável sem erros no console, com combate confiável (incluindo dano de arma em infectados) e render mais leve, preparando o terreno para receber o personagem riggado, a UI final e os assets procedurais.

## Contexto inicial

- Baseline intacto no commit `f144b2b`; nenhuma correção de código foi aplicada ainda.
- Godot 4.8 stable, GL Compatibility, cena principal `scenes/Main.tscn`.
- A coordenação rodou importação headless + 90 frames em cópia temporária sem erros no console. Os erros relatados pelo humano no uso gráfico ainda não têm log nem passos de reprodução registrados.
- O bug relatado do infectado que não recebe dano de arma não foi reproduzido ainda.

## Passos

### P0 — Console limpo

- [ ] Abrir o projeto no Godot 4.8 (GL Compatibility), rodar `scenes/Main.tscn` e copiar o log completo dos erros (editor, importação e execução).
- [ ] Registrar cada erro no `HISTORICO.md` com passos de reprodução e causa raiz antes de corrigir.
- [ ] Corrigir sem silenciar erros e confirmar console limpo no fluxo principal.

### P0 — Dano de arma em infectados

- [ ] Reproduzir com passos claros: pegar a pistola no depósito, mirar (RMB), atirar (LMB) em um infectado e observar hitmarker, vida e morte.
- [ ] Investigar o fluxo `scripts/player.gd::_fire()` → raycast com máscara 1 → `scripts/infected.gd::take_damage()`. Validar arma equipada (`GameState.has_weapon`), origem/direção do raio em relação à mira, obstáculos/colisões antes do alvo, camadas de colisão e estado de morte.
- [ ] Corrigir a causa raiz e cobrir com teste manual ou automatizado; confirmar que o dano e a morte do infectado funcionam em todos os tipos de infectado presentes no mapa.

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

- Não editar `scripts/game_ui.gd`, `scripts/minimap.gd` e `scenes/ui/` (pertencem à frente `ui`) sem combinar; pedidos de gancho de UI vão para o `HANDOFF.md`.
- Alterações em `scripts/player.gd`, `scripts/infected.gd`, `scripts/actor.gd` e nas cenas de personagem para encaixar rig/animações devem preservar a lógica de combate, IA e input; alinhar com `personagem-rigging` antes de mexer.
- Não commitar `.godot/` nem builds; trabalho na branch `frente/godot-prototipo`, com push ao final para integração da `coordenacao`.

## Critério de conclusão

- [ ] Erros de console do fluxo principal identificados e corrigidos, com evidência antes/depois.
- [ ] Dano de arma em infectados funcionando e documentado no teste manual.
- [ ] Ganho de performance registrado (baseline × depois).
- [ ] Mundo com melhorias visuais relevantes e assets integrados documentados.
- [ ] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados; commits na branch e push feitos.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">
