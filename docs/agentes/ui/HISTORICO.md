# Histórico — ui

## 2026-12-27 — Papel criado e UI atual mapeada pela coordenação

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash); a frente ainda não abriu sessão própria
- **Plano:** [`2026-12-27-ui.md`](../../planos/em-execucao/2026-12-27-ui.md)
- **O que foi feito:** lidos `scripts/game_ui.gd`, `scripts/minimap.gd` e `scenes/ui/GameUI.tscn`; levantados telas, estados, API pública chamada pelo jogo e coordenadas do minimapa; importado o baseline (`f144b2b`).
- **Resultado:** escopo e contrato da UI documentados; nenhuma alteração de UI feita.
- **Commits:** `f144b2b` — feat(prototipo): importar baseline do protótipo Godot 4.8
- **Próximo passo:** primeira sessão capturar as telas atuais e iniciar a revisão de identidade e layout.

## 2026-12-27 — Escopo de inventário/diário/documentos transferido para `interfaces-jogador`

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash)
- **Plano:** [`2026-12-27-ui.md`](../../planos/em-execucao/2026-12-27-ui.md)
- **O que foi feito:** a pedido do humano, criada a frente `interfaces-jogador` para inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens; plano, handoff, memórias e escopo de `ui` ajustados para refletir a divisão no `scripts/game_ui.gd` compartilhado.
- **Resultado:** `ui` segue com HUD, menus, diálogos, prompts, minimapa, identidade visual, helpers e modais; `interfaces-jogador` assume as telas de inventário/diário/documentos e os itens.
- **Commits:** `docs(agentes): criar frente de interfaces do jogador (inventário, diário e documentos)`
- **Próximo passo:** alinhar com `interfaces-jogador` a direção visual e as mudanças em helpers/atalhos antes de editar `game_ui.gd`.

## 28/12/2026 — Ícones e seleção visual

- Ícones SVG próprios integrados ao HUD e ao inventário.
- Rótulos de interação 3D aparecem apenas para o objeto selecionado, reduzindo sobreposição no cenário.
- A validação gráfica integrada passou com 31 verificações.
