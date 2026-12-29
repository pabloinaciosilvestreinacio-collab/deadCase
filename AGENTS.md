# AGENTS.md

Este arquivo é a porta de entrada e a fonte única de verdade para qualquer agente ou harness que trabalhe neste repositório. Leia-o inteiro antes de agir. As regras valem para todos os harnesses (OpenCode, Claude Code, Codex, Gemini CLI, Cursor etc.); o contexto importante deve ficar no repositório, não na conversa.

## Projeto

- **Dead Case — Operação Cabana 07**: jogo de sobrevivência em **Godot 4.8**, renderer **GL Compatibility**, cena principal `scenes/Main.tscn`.
- Fase atual: **protótipo 1**, com frentes paralelas de protótipo Godot, personagem/rigging, UI e assets procedurais (Asset Forge). Estado, prioridades e donos ficam nos planos ativos, não aqui.
- O projeto Godot vive na raiz deste repositório (`project.godot`, `scenes/`, `scripts/`, `assets/`). `docs/` é documentação e não é recurso do jogo.
- Documentação e commits em português (pt-BR).

## Bíblia de referências (leitura obrigatória)

- [`docs/BIBLIA_REFERENCIAS.md`](docs/BIBLIA_REFERENCIAS.md) descreve a direção visual do jogo; a prancha original fica em [`docs/referencias/biblia-de-referencias.png`](docs/referencias/biblia-de-referencias.png), com preview leve em [`docs/referencias/biblia-de-referencias-preview.jpg`](docs/referencias/biblia-de-referencias-preview.jpg).
- **Todo agente — de longo prazo, orquestrador ou subagente — lê `docs/BIBLIA_REFERENCIAS.md` e abre a prancha (ou o preview) antes de criar, alterar ou avaliar qualquer coisa neste repositório**, mesmo em tarefas que pareçam só de código. O orquestrador inclui essa leitura no briefing de todo subagente.
- Em conflito entre texto (docs, código, descrição) e imagem, **vale a imagem**, salvo pedido explícito do humano em contrário; registre o desvio no `HISTORICO.md`/`HANDOFF.md` da frente.
- Ao registrar uma entrega, indique no histórico/handoff que a bíblia foi consultada e qual bloco foi conferido (iconografia/UI, mood cores, geometria, ambiência ou época 2003).
- Não edite nem substitua os arquivos de `docs/referencias/` por conta própria: mudanças na bíblia passam pela `coordenacao` e pelo humano.

## Conceitos visuais por agente (leitura obrigatória)

- [Acervo `dead_caseConcepts/`](dead_caseConcepts/README.md): 30 pranchas de DEAD CASE catalogadas, com índice por papel e IDs DC-C. A pasta contém referências, não assets da build. Em nova sessão leia o índice e, em cada lote, abra as pranchas pertinentes ao papel; também para engenharia, QA e subagentes. Inclua os IDs no briefing e no registro de aceite. O catálogo indica o conteúdo a aproveitar, as divergências de cânone e a prova necessária. Não copie textos ou nomes inventados. Os 3 arquivos de CONVERGE são explicitamente fora do escopo. A Bíblia original e as decisões humanas mais recentes continuam governando; as prioridades atuais e o cânone não mudam. Na frente de produção, consulte `origin/main` se ainda não tiver o índice e as pranchas, sem reset/merge automático.

## Prioridades e tomada de decisão (leitura obrigatória)
 
- **Todos os agentes, inclusive orquestradores e subagentes, devem ler o [plano de prioridades P0–P7 da Operação Cabana 07](docs/planos/em-execucao/2026-12-28-cabana07-prioridades.md) antes de decidir, planejar, executar ou revisar uma tarefa.** O orquestrador inclui o link e a prioridade aplicável em cada delegação. Consulte também a [matriz de rastreabilidade](docs/MATRIZ_RASTREABILIDADE.md), `docs/BUGS.md`, o handoff e a direção de produção (`docs/PRODUCAO_07.md`, quando presente na branch).
- Se estiver em uma frente que ainda não recebeu o plano, consulte a versão publicada em `origin/main` ou no GitHub, sem sobrescrever alterações locais. Incorpore a documentação quando for seguro, sem reset, rebase ou push forçado. Não abra outra frente de planejamento para isso.
- **Consulta obrigatória ao agente de pesquisa:** leia [handoff](docs/agentes/pesquisa/HANDOFF.md), [memórias](docs/agentes/pesquisa/MEMORIAS.md), [base de conhecimento](docs/agentes/pesquisa/BASE_DE_CONHECIMENTO.md) e o [guia pesquisado integral](docs/em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md) ao iniciar a produção; releia os trechos pertinentes antes de cada decisão relevante. Quando suportado, delegue consultas de design, arte, assets/animações, engenharia, UX, áudio e QA ao perfil Codex `dead_case_research` ([configuração](.codex/agents/dead-case-research.toml)); se indisponível, assuma esse perfil de leitura diretamente. Registre parecer/evidência e decisão no handoff; o agente é consultor, não bloqueia o ciclo nem cria uma nova frente de produção. Não invoque outro agente para cada alteração trivial.
- **Controle de aceite obrigatório — contrato conjunto (29/12):** Todo agente/orquestrador deve ler [docs/agentes/pesquisa/CONTRATO_DE_ACEITE.md](docs/agentes/pesquisa/CONTRATO_DE_ACEITE.md) antes de iniciar/retomar e consultar a tabela P0–P7, IDs de auditoria, ordem atual e §4 em cada lote. Na primeira retomada leia integralmente; depois consulte as seções pertinentes, sem repetir pesquisa. O agente `dead_case_research` passa a confrontar decisões humanas, evidência da build padrão e critérios de aceite em decisões relevantes/revisão de marco; na falta do perfil execute a mesma checklist diretamente. Registre na matriz/handoff ID P + IDs de auditoria, SHA, evidência, estado e próxima ação. Não marcar aprovado apenas por código, piloto, print ou teste automático. Se reprovado, corrigir e continuar a tarefa elegível, sem perder escopo. P0/P7 contínuos; P4 e P1 funcional primeiro, remodelagem 3D ampla adiada, todos P0–P7 preservados. Se a frente não tiver o contrato, consultar origin/main e incorporar só documentos/configuração de forma segura.
- **Campanha narrativa futura ADORMECIDA (decisão humana em 28/12/2026, 23h25):** V2, V3, tratamento V4 e pipeline narrativo de estúdio ficam preservados em `docs/em-desenvolvimento/` como pesquisa arquivada para depois. Não aprofundá-los, implementá-los ou incorporar suas propostas ao cânone, nem exigir a consulta nesta fase, até pedido explícito de reativação. A Cabana 07, cânone confirmado e P0–P7 continuam normalmente, inclusive investigações, puzzles, documentos e UI já aprovados. O consultor de pesquisa permanece ativo para as prioridades atuais.
- Use as skills de game design, level/arte, engenharia Godot, pipeline de assets, UX e QA/produção conforme a tarefa. Se alguma não estiver instalada, aplique os critérios equivalentes do plano. Respeite o pedido explícito mais recente do humano, a Bíblia visual, o cânone e as dependências; corrija desvios reversíveis com testes, preservando as outras frentes.
- **Economia de contexto na produção (29/12):** use [dead-case-production-cycle](.agents/skills/dead-case-production-cycle/SKILL.md) para retomar e fechar cada lote P0–P7; consulte [dead-case-research-focus](.agents/skills/dead-case-research-focus/SKILL.md) quando uma decisão exigir pesquisa. Se as skills não estiverem instaladas no harness, leia os arquivos diretamente. Preserve as leituras obrigatórias na entrada da sessão e releia somente os trechos pertinentes durante o lote. Consulte o [relatório de 11h34](docs/em-desenvolvimento/2026-12-29-relatorio-producao-1134.md) para o checkpoint de referência; confirme sempre o HEAD atual. Não reabra planejamento, não reduza critérios de aceite e não faça merge de produção automaticamente.
- Cada decisão e entrega informa evidência, lacuna, prioridade, próxima ação e critério reproduzível no handoff/matriz. Não confunda teste automatizado, percurso humano, qualidade artística e desempenho no hardware real. **Não encerre a produção apenas porque um plano foi escrito ou testes automatizados passaram.** Registre progresso e siga para a próxima implementação elegível até cumprir o objetivo ou haver bloqueio real.
 
## Delegação supervisionada — decisão humana de 29/12, 16h54

**Produção PAUSADA até pré-validação e liberação externa.** Leia [ORQUESTRACAO_SUPERVISIONADA.md](docs/agentes/pesquisa/ORQUESTRACAO_SUPERVISIONADA.md) e [RECEITAS_MODELOS_LEVES.md](docs/agentes/pesquisa/RECEITAS_MODELOS_LEVES.md). Esta decisão prevalece sobre as instruções anteriores de retomada/fallback: supervisor principal GPT-6.2 Sol/medium/Standard; trabalhadores GPT-5.6 Luna/low/Standard, até dois slots ativos. O supervisor é o agente principal da mesma thread; não crie supervisor duplicado. Somente preflight de leitura quando a quota liberar. Antes de código, exigir comprovante do runtime (supervisor e dois trabalhadores, modelos/esforço e IDs observáveis, escopos disjuntos, skills, HEAD/contrato) e liberação explícita do monitor. Se não comprovado, HOLD, não substituir por execução serial no supervisor e não mudar modelo automaticamente.
 
Skills obrigatórias conforme objetivo: [supervised-delivery](.agents/skills/dead-case-supervised-delivery/SKILL.md), [debug-verify](.agents/skills/dead-case-debug-verify/SKILL.md), [review-gate](.agents/skills/dead-case-review-gate/SKILL.md). P0 antes de novas mecânicas, após P0 P4/P1 funcional, IA/loop e depois arte/UX, P7 contínuo. Checkpoints no ponto seguro a cada ~5min ativos e nos marcos. Não iniciar novas sessões, não delegar tarefa trivial, não repetir contexto nem relaxar aceite. Preflight e liberação não autorizam mudança de campanha.


## Hierarquia

1. **Orquestrador** — o agente principal da sessão no harness. Entende o objetivo, consulta os planos, delega, integra o resultado, mantém a memória em dia e responde pelos commits. Se tiver um papel permanente (não apenas a sessão atual), também tem pasta própria.
2. **Agente de longo prazo** — papel com responsabilidade contínua e explicitamente declarada (ex.: gameplay, arte, narrativa, infraestrutura). Tem pasta própria em `docs/agentes/<slug>/` e é a referência portátil daquela frente: qualquer harness pode assumi-la lendo o handoff.
3. **Subagente** — execução delegada e isolada, efêmera por padrão. Não tem pasta nem handoff: devolve o resultado ao solicitante, que registra o que importa no próprio histórico/memória. Um subagente só ganha pasta se for promovido explicitamente a agente de longo prazo.

Regra de ouro: o papel é do agente, não do modelo ou do harness. Trocar de harness não pode apagar contexto; para isso, o estado atual precisa estar sempre no repositório.

## Estrutura

```text
AGENTS.md                  # fonte única de verdade (este arquivo)
CLAUDE.md / GEMINI.md      # atalhos para harnesses que procuram esses nomes
project.godot, scenes/, scripts/, assets/   # protótipo Godot 4.8
docs/
  .gdignore                # docs não são recursos do jogo
  TESTE_MANUAL.md          # roteiro de validação (origem: pacote inicial)
  ASSET_CREDITS.md         # créditos e licenças (origem: pacote inicial)
  BUGS.md                  # backlog único de bugs e erros (dono: correcao-bugs)
  BIBLIA_REFERENCIAS.md    # direção visual oficial (leitura obrigatória)
  referencias/             # prancha original + preview da bíblia (não editar)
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

## Trabalho paralelo e branches

- `main` é a linha de integração. Cada frente ativa tem um `slug` e trabalha na branch `frente/<slug>`; a `coordenacao` integra as branches em `main`.
- Quando houver mais de um chat na mesma máquina, cada frente de código usa sua própria worktree em `.worktrees/<slug>/` (ignorada pelo Git e pelo Godot), aberta como diretório do chat. Não edite a worktree de outra frente.
- Escopos por frente estão nos planos ativos. Não altere arquivos de outra frente sem combinar; se precisar, registre o pedido no `HANDOFF.md` e avise a `coordenacao`.
- Ao terminar uma entrega, a frente atualiza plano, `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` (se houver algo durável), commita na própria branch e faz `git push -u origin frente/<slug>`. A integração em `main` é feita pela `coordenacao` (ou por quem ela autorizar), com os testes mínimos do plano.

## Fluxo mínimo em cada sessão

**Ao começar**

1. Leia este arquivo inteiro e, em seguida, [`docs/BIBLIA_REFERENCIAS.md`](docs/BIBLIA_REFERENCIAS.md); abra a prancha original ou o preview de `docs/referencias/` antes de agir. Se você for subagente, o orquestrador garante que esse material está no seu briefing.
2. Leia o [plano P0–P7](docs/planos/em-execucao/2026-12-28-cabana07-prioridades.md), a matriz, os bugs, os planos ativos e o handoff para definir a próxima ação. Leia o índice em `docs/agentes/README.md` e, se for um agente de longo prazo, seu `HANDOFF.md`, `MEMORIAS.md` e as últimas entradas do `HISTORICO.md`.
3. Verifique o estado do Git (`git status`, branch/worktree atual) e os planos ativos em `docs/planos/em-execucao/`.
4. Se o trabalho nasceu agora, crie o plano a partir do modelo em `docs/em-desenvolvimento/` e promova-o para `em-execucao/` quando estiver aprovado.

**Ao terminar**

1. Atualize o plano (passos e resultado) e os artefatos em `docs/em-desenvolvimento/` que mudaram.
2. Atualize a memória: `HISTORICO.md` (nova entrada ao final, incluindo que a bíblia de referências foi consultada e como), `MEMORIAS.md` (se houver decisão ou aprendizado durável) e `HANDOFF.md` (estado atual e próximos passos). Subagente efêmero devolve esse resumo ao solicitante.
3. Faça commit(s) em unidades coerentes, com o assunto relevante registrado no histórico.
4. Se o plano terminou ou foi cancelado, mova-o para `docs/planos/executados/` com a seção **Resultado** preenchida.

## Procedimentos de desenvolvimento

Para tarefas de desenvolvimento de jogos, consulte primeiro a skill `router` quando instalada e siga a orientação selecionada. Preserve Godot 4.8 e as regras de escopo deste arquivo.
