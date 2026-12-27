# Agentes de longo prazo

Índice único dos papéis com responsabilidade contínua neste repositório. Subagentes efêmeros não entram aqui.

| Agente | Pasta | Papel | Status | Último harness |
| --- | --- | --- | --- | --- |
| — | — | Nenhum agente de longo prazo registrado ainda. | — | — |

Status possíveis: `ativo`, `pausado`, `bloqueado`, `encerrado`.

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
