# Histórico — godot-prototipo

## 2026-12-27 — Papel criado e baseline analisado pela coordenação

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash); a frente ainda não abriu sessão própria
- **Plano:** [`2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **O que foi feito:** inspeção estática de `scripts/` e `scenes/`; contagem de malhas, luzes e corpos; execução headless em cópia temporária (importação no editor + 90 frames) sem erros no console; importação do baseline (`f144b2b`).
- **Resultado:** baseline versionado e pronto para diagnóstico; nenhum código de jogo alterado.
- **Commits:** `f144b2b` — feat(prototipo): importar baseline do protótipo Godot 4.8
- **Próximo passo:** primeira sessão da frente reproduzir os erros de console e o bug de dano de arma no Godot gráfico.

## 2026-12-27 — P0 de console e dano de arma transferidos para `correcao-bugs`

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash)
- **Plano:** [`2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **O que foi feito:** a pedido do humano, criada a frente `correcao-bugs` com backlog em `docs/BUGS.md`; BUG-001 (erros de console no modo gráfico) e BUG-002 (infectado não recebe dano de arma) saíram deste plano e passaram para aquela frente; plano, handoff, memórias e histórico do `godot-prototipo` ajustados para focar em render, mundo e integração.
- **Resultado:** `godot-prototipo` segue com performance/render, melhorias visuais, integração de rigging e assets; correção de bugs/erros existentes fica com `correcao-bugs`.
- **Commits:** `docs(agentes): criar frente de correção de bugs e registro de erros`
- **Próximo passo:** primeira sessão registrar o baseline de performance e iniciar a otimização do render.
