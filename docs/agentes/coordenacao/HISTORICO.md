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

## 2026-12-28 — Bíblia de referências visual incorporada como leitura obrigatória

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** [`2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Bíblia consultada nesta sessão:** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha [`docs/referencias/biblia-de-referencias-preview.jpg`](../../referencias/biblia-de-referencias-preview.jpg) (blocos iconografia/UI, mood cores, geometria, ambiência e nota de época 2003).
- **O que foi feito:** a pedido do humano, copiada a prancha `F:\bibliaRferencias.png` para [`docs/referencias/biblia-de-referencias.png`](../../referencias/biblia-de-referencias.png) (SHA-256 `8C38BE9E4FE456632C357371FC0EAF7C1009C170B79FC93FABA22A0CFF1C297A`) com preview JPEG leve [`biblia-de-referencias-preview.jpg`](../../referencias/biblia-de-referencias-preview.jpg); criado [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) descrevendo os blocos, a época 2003, a governança e como cada frente aplica a bíblia; transformada a consulta em leitura obrigatória para todo agente (longo prazo, orquestrador e subagente) em `AGENTS.md`, `docs/agentes/README.md`, modelos de `HANDOFF.md`/`MEMORIAS.md`/plano, handoffs e planos das sete frentes e nota do `README.md` da raiz.
- **Resultado:** bíblia versionada em `main` e regra de consulta obrigatória registrada em todos os pontos de entrada; nenhum código do jogo alterado.
- **Commits:** `docs(agentes): adicionar bíblia de referências como leitura obrigatória`
- **Próximo passo:** sincronizadas `frente/ui`, `frente/interfaces-jogador`, `frente/correcao-bugs` e `frente/godot-prototipo` com `main` (fast-forward e push, a partir de `696e910`). Falta `frente/personagem-rigging`, cuja worktree tem alterações locais não commitadas em scripts/cenas do personagem: o chat da frente deve preservar o trabalho e incorporar `main` antes de continuar, ou ler a bíblia na pasta principal. Cobrar a consulta registrada no histórico a cada entrega.

## 2026-12-28 — Auditoria Codex

- Bíblia consultada nos blocos de geometria, ambiência, iconografia e época 2003.
- Criada a [matriz de rastreabilidade](../../MATRIZ_RASTREABILIDADE.md) com limites dos testes. Godot 4.8 abriu em GL Compatibility com ANGLE.
- A frente de rigging publicou `b948462` para a pose do paciente. Revisão visual e integração permanecem pendentes.
- Foram consultadas as skills router, godot-dev-director e godot-game-verification. Blender não foi localizado no PATH nem em Program Files.

## 2026-12-28 — Integração Cabana 07

- Bíblia consultada nos blocos de geometria, ambiência e iconografia/UI.
- Auditadas e integradas as branches de rigging, bugs e coordenação. O [relatório](../../RELATORIO_INTEGRACAO.md) registra mudanças e limites.
- Acrescentados ruído por passos, distração pelo rádio e sequência do gerador. A decisão do sobrevivente agora é protegida contra repetição.
- Godot 4.8 gráfico concluiu 31 verificações automatizadas. O controle de janela ficou indisponível e o percurso manual permanece pendente.

## 2026-12-28 — Prioridades Cabana 07 como leitura obrigatória

- Bíblia e preview consultados nos quatro blocos (iconografia/UI, mood cores, geometria, ambiência e época 2003). Revisão independente das seis disciplinas de game dev confirmou lacuna de P0–P7 em AGENTS.md.
- Versionado o [plano P0–P7](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md) e vinculado ao AGENTS.md e índices. Inclui rejeição dos modelos, gerador/extração, investigações, critérios de decisão e aceite. Apenas documentação, sem alterar cenário, código ou branch de produção.
- Próximo passo: a frente de produção lê/incorpora esta documentação com segurança ao retomar, preservando seu checkpoint e os testes.

## 2026-12-28 — Agente de pesquisa permanente

- Bíblia revisada no texto e preview (geometria, ambiência, paleta, iconografia e época 2003). Criado o papel [pesquisa](../pesquisa/HANDOFF.md) a pedido do humano, com perfil Codex, memória, histórico, índice de pesquisa e ligação obrigatória ao guia integral no AGENTS.md.
- Consultor em leitura e recomendação; sem alterações ao jogo ou à frente cloud. Próximo passo: consultar na retomada e incorporar documentação sem descartar o checkpoint.
