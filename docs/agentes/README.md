# Agentes de longo prazo

Índice único dos papéis com responsabilidade contínua neste repositório. Subagentes efêmeros não entram aqui.

> **Antes de qualquer tarefa:** todo agente (de longo prazo, orquestrador ou subagente) lê [`docs/BIBLIA_REFERENCIAS.md`](../BIBLIA_REFERENCIAS.md) e abre a prancha em [`docs/referencias/`](../referencias/biblia-de-referencias-preview.jpg). Em conflito entre texto e imagem, vale a imagem, salvo pedido explícito do humano; desvios são registrados no histórico/handoff da frente. Regra completa no [`AGENTS.md`](../../AGENTS.md#bíblia-de-referências-leitura-obrigatória).

| Agente | Pasta | Papel | Status | Último harness |
| --- | --- | --- | --- | --- |
| `coordenacao` | [`coordenacao/`](coordenacao/HANDOFF.md) | Plano-mestre, escopos, handoffs, branches e integração em `main` | ativo | OpenCode / DeepSeek V4.1 Flash |
| `godot-prototipo` | [`godot-prototipo/`](godot-prototipo/HANDOFF.md) | Render mais leve, mundo visualmente menos quadrado e integração de rigging e assets no jogo | ativo (aguardando chat) | — |
| `personagem-rigging` | [`personagem-rigging/`](personagem-rigging/HANDOFF.md) | Personagens 3D, rig, animações e equipamentos procedurais | ativo (entrega integrada em `main`) | OpenCode / DeepSeek V4.1 Flash |
| `ui` | [`ui/`](ui/HANDOFF.md) | Finalização de HUD, menus, diálogos, prompts, minimapa e identidade visual | ativo (aguardando chat) | — |
| `interfaces-jogador` | [`interfaces-jogador/`](interfaces-jogador/HANDOFF.md) | Inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens | ativo (aguardando chat) | — |
| `correcao-bugs` | [`correcao-bugs/`](correcao-bugs/HANDOFF.md) | Diagnóstico e correção de bugs/erros, backlog em `docs/BUGS.md` e testes de regressão | ativo (aguardando chat) | — |
| `pesquisa` | [`pesquisa/`](pesquisa/HANDOFF.md) | Consultoria permanente de game dev e controle de aceite por [contrato obrigatório](pesquisa/CONTRATO_DE_ACEITE.md), requisito e evidência | ativo (leitura obrigatória; consulta por lote) | Codex / portátil |
| `assets-procedurais` | [`assets-procedurais/`](assets-procedurais/HANDOFF.md) | Produção/catálogo de assets procedurais no Asset Forge e entrega em lotes | ativo (responsável humano) | — |

Status possíveis: `ativo`, `pausado`, `bloqueado`, `encerrado`.

Frentes de código trabalham nas branches `frente/<slug>` e nas worktrees `.worktrees/<slug>/`; a `coordenacao` integra as entregas em `main`. Os planos ativos e escopos de cada frente ficam em [`docs/planos/em-execucao/`](../planos/em-execucao/).

## Frentes ativas

| Frente | Branch | Worktree | Plano |
| --- | --- | --- | --- |
| `coordenacao` | `main` | pasta principal do repositório | [`2026-12-27-fase-1-prototipo.md`](../planos/em-execucao/2026-12-27-fase-1-prototipo.md) |
| `godot-prototipo` | `frente/godot-prototipo` | `.worktrees/godot-prototipo` | [`2026-12-27-prototipo-godot.md`](../planos/em-execucao/2026-12-27-prototipo-godot.md) |
| `personagem-rigging` | `frente/personagem-rigging` | `.worktrees/personagem-rigging` | [`2026-12-27-personagem-rigging.md`](../planos/executados/2026-12-27-personagem-rigging.md) (concluído) |
| `ui` | `frente/ui` | `.worktrees/ui` | [`2026-12-27-ui.md`](../planos/em-execucao/2026-12-27-ui.md) |
| `interfaces-jogador` | `frente/interfaces-jogador` | `.worktrees/interfaces-jogador` | [`2026-12-27-interfaces-jogador.md`](../planos/em-execucao/2026-12-27-interfaces-jogador.md) |
| `correcao-bugs` | `frente/correcao-bugs` | `.worktrees/correcao-bugs` | [`2026-12-27-correcao-bugs.md`](../planos/em-execucao/2026-12-27-correcao-bugs.md) |
| `assets-procedurais` | não se aplica (produção externa) | não se aplica | [`2026-12-27-assets-procedurais.md`](../planos/em-execucao/2026-12-27-assets-procedurais.md) |

## Quando criar uma pasta

Crie uma pasta em `docs/agentes/<slug>/` (minúsculo, com hífens) quando um agente ou subagente receber uma função permanente explícita — por exemplo, gameplay, arte ou infraestrutura. O papel pertence ao repositório, não ao harness nem ao modelo.

Para criar:

1. Copie `docs/agentes/_modelo/` para `docs/agentes/<slug>/`.
2. Preencha `HANDOFF.md`, `HISTORICO.md` e `MEMORIAS.md`, removendo os exemplos entre `<...>`.
3. Adicione uma linha na tabela acima.
4. Registre a criação no seu próprio histórico.

## O que guardar em cada arquivo

| Arquivo | Conteúdo | Regra |
| --- | --- | --- |
| `HANDOFF.md` | Estado atual, próximos passos, bloqueios e links de planos e arquivos | Manter curto e atualizado; pode ser reescrito a cada sessão |
| `HISTORICO.md` | O que foi feito, quando, em qual harness, com qual resultado e commit | Só acrescentar ao final; não apague entradas antigas |
| `MEMORIAS.md` | Decisões duráveis, aprendizados, restrições e preferências do projeto | Atualizar quando algo mudar; remover o que ficou obsoleto. Não é diário |

## Regras simples

- Um agente de longo prazo tem uma única pasta; o `slug` não muda quando o harness ou o modelo muda.
- O `HANDOFF.md` é o primeiro arquivo que outro harness deve ler ao assumir o papel — sempre depois de ler o `AGENTS.md`, a [`bíblia de referências`](../BIBLIA_REFERENCIAS.md) e olhar a prancha —, seguido de `MEMORIAS.md` e das últimas entradas de `HISTORICO.md`.
- Todo `HISTORICO.md` de entrega registra que a bíblia de referências foi consultada e qual bloco foi conferido; todo `HANDOFF.md` mantém o link da bíblia no topo e no contexto para retomar.
- Subagente efêmero não ganha pasta: o solicitante registra o resultado importante no próprio `HISTORICO.md` (e em `MEMORIAS.md`, se for durável).
- Se um subagente for promovido a agente de longo prazo, crie a pasta dele, registre-o no índice e anote a promoção no histórico do solicitante.
- Pausar ou encerrar um agente não apaga a pasta: atualize o status no índice e no handoff para preservar a memória.
- Regras gerais do repositório ficam no `AGENTS.md`; aqui e nas pastas dos agentes ficam apenas o que é específico de cada papel.

## Acervo de conceitos de 29/12

[Índice completo e distribuição por papel](../../dead_caseConcepts/README.md). Cada handoff possui link direto ao próprio índice; o orquestrador e a pesquisa cobram os DC-C IDs relevantes e provas na matriz/handoff. O acervo não antecipa arte em relação a P0/P4/P1 funcional e não muda o cânone.

## Trabalhadores leves (29/12 15h47)

[Receitas e distribuição por ondas](pesquisa/RECEITAS_MODELOS_LEVES.md): oito perfis efêmeros especializados e consultor de pesquisa leve. Não são novos agentes permanentes nem processos já rodando; cada um recebe um lote isolado. Coordenação mantém responsabilidade pela integração, checkpoints e aceite.

## Orquestração supervisionada (29/12, 16h54)

[Plano obrigatório](pesquisa/ORQUESTRACAO_SUPERVISIONADA.md), [receitas](pesquisa/RECEITAS_MODELOS_LEVES.md) e [status](pesquisa/STATUS_TRABALHADORES.md). Supervisor raiz 6.2 Sol/medium; 8 trabalhadores especializados e consultor pesquisa 5.6 Luna/low, no máximo dois ativos. HOLD até preflight real e liberação do monitor. Os perfis são definições, não processos ativos.
