# Agentes de longo prazo

Índice único dos papéis com responsabilidade contínua neste repositório. Subagentes efêmeros não entram aqui.

| Agente | Pasta | Papel | Status | Último harness |
| --- | --- | --- | --- | --- |
| `coordenacao` | [`coordenacao/`](coordenacao/HANDOFF.md) | Plano-mestre, escopos, handoffs, branches e integração em `main` | ativo | OpenCode / DeepSeek V4.1 Flash |
| `godot-prototipo` | [`godot-prototipo/`](godot-prototipo/HANDOFF.md) | Console limpo, combate, performance/render, mundo e integração de assets no jogo | ativo (aguardando chat) | — |
| `personagem-rigging` | [`personagem-rigging/`](personagem-rigging/HANDOFF.md) | Importação, rig e animações do personagem principal | ativo (aguardando chat) | — |
| `ui` | [`ui/`](ui/HANDOFF.md) | Finalização de HUD, menus, diálogos, prompts, minimapa e identidade visual | ativo (aguardando chat) | — |
| `interfaces-jogador` | [`interfaces-jogador/`](interfaces-jogador/HANDOFF.md) | Inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens | ativo (aguardando chat) | — |
| `correcao-bugs` | [`correcao-bugs/`](correcao-bugs/HANDOFF.md) | Diagnóstico e correção de bugs/erros, backlog em `docs/BUGS.md` e testes de regressão | ativo (aguardando chat) | — |
| `assets-procedurais` | [`assets-procedurais/`](assets-procedurais/HANDOFF.md) | Produção/catálogo de assets procedurais no Asset Forge e entrega em lotes | ativo (responsável humano) | — |

Status possíveis: `ativo`, `pausado`, `bloqueado`, `encerrado`.

Frentes de código trabalham nas branches `frente/<slug>` e nas worktrees `.worktrees/<slug>/`; a `coordenacao` integra as entregas em `main`. Os planos ativos e escopos de cada frente ficam em [`docs/planos/em-execucao/`](../planos/em-execucao/).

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
- O `HANDOFF.md` é o primeiro arquivo que outro harness deve ler ao assumir o papel, seguido de `MEMORIAS.md` e das últimas entradas de `HISTORICO.md`.
- Subagente efêmero não ganha pasta: o solicitante registra o resultado importante no próprio `HISTORICO.md` (e em `MEMORIAS.md`, se for durável).
- Se um subagente for promovido a agente de longo prazo, crie a pasta dele, registre-o no índice e anote a promoção no histórico do solicitante.
- Pausar ou encerrar um agente não apaga a pasta: atualize o status no índice e no handoff para preservar a memória.
- Regras gerais do repositório ficam no `AGENTS.md`; aqui e nas pastas dos agentes ficam apenas o que é específico de cada papel.
