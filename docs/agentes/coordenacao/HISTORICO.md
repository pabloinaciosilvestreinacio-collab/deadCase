# Histórico — coordenacao

## 2026-12-27 — Estrutura inicial de memória e Git

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** sem plano (fundação do repositório)
- **O que foi feito:** criados `AGENTS.md`, pasta de agentes com modelo, estrutura de planos e `docs/em-desenvolvimento/`; Git local inicializado e remoto `origin` conectado.
- **Resultado:** base de governança publicada em `main`.
- **Commits:** `668cc3d` — docs(agentes): estruturar memória, planos e fluxo de trabalho
- **Próximo passo:** registrar o projeto Godot e a fase 1.

## 2026-12-27 — Fase 1 registrada e baseline importado

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** [`2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **O que foi feito:** inspecionado o pacote Godot 4.8 em `Downloads` (cenas, scripts, documentação e assets); importado o baseline sem alterar código (`f144b2b`); executada checagem headless em cópia temporária (importação no editor + 90 frames) sem erros no console; criados plano-mestre, quatro planos de frente, cinco pastas de agente e regra de trabalho paralelo por branch/worktree; atualizados `AGENTS.md`, índice de agentes, `.gitignore`, `docs/.gdignore` e nota no `README.md`.
- **Resultado:** frentes de protótipo Godot, personagem/rigging, UI e assets procedurais documentadas e prontas para chats separados; nenhum código do jogo alterado.
- **Commits:** `f144b2b` — feat(prototipo): importar baseline do protótipo Godot 4.8; `docs(projeto): registrar fase 1, frentes ativas e handoffs`
- **Próximo passo:** abrir os chats nas worktrees e integrar as entregas conforme forem chegando.

## 2026-12-27 — Frente `interfaces-jogador` criada

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** [`2026-12-27-interfaces-jogador.md`](../../planos/em-execucao/2026-12-27-interfaces-jogador.md)
- **O que foi feito:** a pedido do humano, criada a frente `interfaces-jogador` (inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens), com plano, pasta de agente, branch `frente/interfaces-jogador` e worktree `.worktrees/interfaces-jogador`; escopo de `ui` ajustado para HUD, menus, diálogos, prompts, minimapa, identidade visual, helpers e modais; plano-mestre e índice de agentes atualizados com a divisão do `scripts/game_ui.gd`.
- **Resultado:** seis pastas de agente e cinco planos de frente ativos; nenhum código do jogo alterado.
- **Commits:** `docs(agentes): criar frente de interfaces do jogador (inventário, diário e documentos)`
- **Próximo passo:** abrir o chat da nova frente em `.worktrees/interfaces-jogador`.

## 2026-12-27 — Frente `correcao-bugs` e backlog `docs/BUGS.md` criados

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** [`2026-12-27-correcao-bugs.md`](../../planos/em-execucao/2026-12-27-correcao-bugs.md)
- **O que foi feito:** a pedido do humano, criada a frente `correcao-bugs` (diagnóstico e correção de bugs/erros), com pasta de agente, branch `frente/correcao-bugs` e worktree `.worktrees/correcao-bugs`; criado o backlog único [`docs/BUGS.md`](../../BUGS.md) com BUG-001 (erros no console no modo gráfico) e BUG-002 (infectado não recebe dano de arma), transferidos do `godot-prototipo`; criada a pasta de evidências `docs/em-desenvolvimento/correcao-bugs/`; atualizados `AGENTS.md`, índice de agentes, plano-mestre, plano/handoff/memórias/histórico do `godot-prototipo` e memória da coordenação.
- **Resultado:** sete pastas de agente e seis planos de frente ativos; nenhum código do jogo alterado e nenhum bug corrigido ainda.
- **Commits:** `docs(agentes): criar frente de correção de bugs e registro de erros`
- **Próximo passo:** abrir o chat da nova frente em `.worktrees/correcao-bugs`.

## 2026-12-27 — Índices e entrada do repositório consolidados

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** [`2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **O que foi feito:** corrigido o papel desatualizado do `godot-prototipo` no índice de agentes; adicionada a tabela de frentes ativas (branch, worktree e plano) em `docs/agentes/README.md`; adicionado o índice de planos ativos em `docs/planos/em-execucao/README.md`; atualizada a nota de organização do `README.md` da raiz para apontar agentes, planos e `docs/BUGS.md`; conferidos links e estado do Git.
- **Resultado:** todos os agentes, planos, branches e o backlog de bugs têm um ponto de entrada único e coerente no repositório.
- **Commits:** `docs(projeto): consolidar índices de agentes, planos e entrada do repositório`
- **Próximo passo:** abrir os chats das frentes nas worktrees e integrar as entregas conforme chegarem.
