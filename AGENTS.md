# AGENTS.md

Este arquivo é a porta de entrada e a fonte única de verdade para qualquer agente ou harness que trabalhe neste repositório. Leia-o inteiro antes de agir. As regras valem para todos os harnesses (OpenCode, Claude Code, Codex, Gemini CLI, Cursor etc.); o contexto importante deve ficar no repositório, não na conversa.

## Projeto

- Jogo de sobrevivência feito em Godot.
- O projeto ainda está em definição. Não presuma versão do Godot, plataforma, pilares de design, narrativa ou arquitetura; descubra no repositório ou registre a decisão quando ela for tomada.
- Documentação em português (pt-BR).

## Hierarquia

1. **Orquestrador** — o agente principal da sessão no harness. Entende o objetivo, consulta os planos, delega, integra o resultado, mantém a memória em dia e responde pelos commits. Se tiver um papel permanente (não apenas a sessão atual), também tem pasta própria.
2. **Agente de longo prazo** — papel com responsabilidade contínua e explicitamente declarada (ex.: gameplay, arte, narrativa, infraestrutura). Tem pasta própria em `docs/agentes/<slug>/` e é a referência portátil daquela frente: qualquer harness pode assumi-la lendo o handoff.
3. **Subagente** — execução delegada e isolada, efêmera por padrão. Não tem pasta nem handoff: devolve o resultado ao solicitante, que registra o que importa no próprio histórico/memória. Um subagente só ganha pasta se for promovido explicitamente a agente de longo prazo.

Regra de ouro: o papel é do agente, não do modelo ou do harness. Trocar de harness não pode apagar contexto; para isso, o estado atual precisa estar sempre no repositório.

## Estrutura

```text
AGENTS.md                  # fonte única de verdade (este arquivo)
CLAUDE.md / GEMINI.md      # atalhos para harnesses que procuram esses nomes
docs/
  agentes/
    README.md              # índice dos agentes de longo prazo e regras de memória
    _modelo/               # modelo de pasta de agente (não é um agente real)
      HANDOFF.md
      HISTORICO.md
      MEMORIAS.md
    <slug>/                # um agente de longo prazo por pasta
      HANDOFF.md
      HISTORICO.md
      MEMORIAS.md
  planos/
    _modelo.md             # modelo de plano
    em-execucao/           # planos aprovados e em andamento
    executados/            # planos concluídos ou cancelados, com resultado
  em-desenvolvimento/      # rascunhos de planos, pesquisas e artefatos em elaboração
```

Os atalhos `CLAUDE.md` e `GEMINI.md` apenas apontam para este arquivo. Não duplique regras neles.

## Memória dos agentes

Só agentes de longo prazo têm pasta própria. Cada pasta tem três arquivos, com papéis diferentes:

| Arquivo | Para que serve | Como manter |
| --- | --- | --- |
| `HANDOFF.md` | Estado atual, próximos passos, bloqueios e links para retomar o trabalho | Curto e atualizado; pode ser reescrito a cada sessão |
| `HISTORICO.md` | O que foi feito, quando, em qual harness, com qual resultado e commit | Acrescentar entradas ao final; não apagar as antigas |
| `MEMORIAS.md` | Decisões duráveis, aprendizados, restrições e preferências | Atualizar quando algo mudar; remover o que ficou obsoleto |

- Para criar um agente de longo prazo, copie `docs/agentes/_modelo/` para `docs/agentes/<slug>/`, preencha os três arquivos e registre-o na tabela de `docs/agentes/README.md`.
- Pausar ou encerrar um agente não apaga a pasta: só atualize o status no índice e no handoff.
- Subagente efêmero não cria pasta. O solicitante registra o resultado relevante no próprio `HISTORICO.md` (e em `MEMORIAS.md`, se for durável).
- Detalhes e regras de convivência: [`docs/agentes/README.md`](docs/agentes/README.md).

## Planos e artefatos

- `docs/em-desenvolvimento/`: planos ainda em rascunho, pesquisas, protótipos e artefatos em elaboração. Ainda não são compromisso de execução nem fonte de verdade.
- `docs/planos/em-execucao/`: planos aprovados e em andamento. Um plano por arquivo, com dono e critério de conclusão.
- `docs/planos/executados/`: planos concluídos ou cancelados. Ao mover, preencha a seção **Resultado** com data, entrega, commits/links e aprendizados; não apague o plano.

Fluxo: rascunho em `docs/em-desenvolvimento/` → aprovado, vai para `docs/planos/em-execucao/` → terminou, vai para `docs/planos/executados/`. Artefatos de apoio podem ficar em `docs/em-desenvolvimento/<slug>/` e ser linkados no plano; quando estabilizarem, vão para o destino definitivo do projeto. Use [`docs/planos/_modelo.md`](docs/planos/_modelo.md) como base.

## Git

O histórico do Git é parte da memória do projeto. Todo trabalho relevante termina em commit(s).

- **Antes de começar:** rode `git status --short` e `git log --oneline -5`. Não inclua nem reverta mudanças que não são suas.
- **Commits pequenos e coesos:** uma intenção por commit. Separe comportamento, refatoração e documentação quando fizer sentido.
- **Mensagem organizada (Conventional Commits):** `tipo(escopo): descrição`, com descrição curta, no imperativo e em português. Tipos comuns: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `build`.
- **Explique o porquê:** quando a motivação não for óbvia, use o corpo do commit com o que mudou e por que. Evite mensagens genéricas como `update` ou `fix things`.
- **Palco consciente:** adicione só os arquivos da sua mudança (`git add <caminhos>`) e revise `git diff --cached` antes de commitar.
- **Nunca commite:** `.godot/`, builds, saves locais, segredos, tokens ou arquivos de máquina. O `.gitignore` cobre o básico; confira mesmo assim.
- **Não reescreva histórico compartilhado** (`commit --amend`, `rebase`, `push --force`) sem combinação explícita. Em caso de dúvida, faça um novo commit.
- **Registre no histórico do agente:** o assunto do commit relevante deve constar no `HISTORICO.md` do agente responsável; o hash pode ser anotado depois, se necessário.

Exemplo de commit:

```text
docs(agentes): registrar handoff inicial do agente de gameplay

- cria a pasta do papel e os três arquivos de memória
- registra a separação entre input e inventário em MEMORIAS.md
```

## Fluxo mínimo em cada sessão

**Ao começar**

1. Leia este arquivo, o índice em `docs/agentes/README.md` e, se for um agente de longo prazo, seu `HANDOFF.md`, `MEMORIAS.md` e as últimas entradas do `HISTORICO.md`.
2. Verifique o estado do Git e os planos ativos em `docs/planos/em-execucao/`.
3. Se o trabalho nasceu agora, crie o plano a partir do modelo em `docs/em-desenvolvimento/` e promova-o para `em-execucao/` quando estiver aprovado.

**Ao terminar**

1. Atualize o plano (passos e resultado) e os artefatos em `docs/em-desenvolvimento/` que mudaram.
2. Atualize a memória: `HISTORICO.md` (nova entrada ao final), `MEMORIAS.md` (se houver decisão ou aprendizado durável) e `HANDOFF.md` (estado atual e próximos passos). Subagente efêmero devolve esse resumo ao solicitante.
3. Faça commit(s) em unidades coerentes, com o assunto relevante registrado no histórico.
4. Se o plano terminou ou foi cancelado, mova-o para `docs/planos/executados/` com a seção **Resultado** preenchida.
