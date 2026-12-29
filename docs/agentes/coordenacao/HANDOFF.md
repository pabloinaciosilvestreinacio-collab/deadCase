# Handoff — coordenacao

- **Papel:** manter o plano-mestre, escopos, handoffs, branches e a integração em `main`; não implementa código do jogo.
- **Status:** ativo
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg).

## Estado atual

- Baseline do protótipo importado **sem alterações de código** para a raiz do repositório no commit `f144b2b` (origem: `C:\Users\User\Downloads\Dead_Case_Cabana_07_Godot_4_8_CORRIGIDO\Dead_Case_Cabana_07_Final`).
- Fase 1 registrada: plano-mestre, seis planos de frente e sete pastas de agente (esta, `godot-prototipo`, `personagem-rigging`, `ui`, `interfaces-jogador`, `correcao-bugs`, `assets-procedurais`).
- **Bíblia de referências visual versionada** em [`docs/referencias/`](../../referencias/biblia-de-referencias.png) (original + preview) e descrita em [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md); a consulta antes de qualquer tarefa é leitura obrigatória para todos os agentes, inclusive subagentes, registrada no `AGENTS.md`, no índice de agentes, nos handoffs e nos planos das frentes. Em conflito entre texto e imagem, vale a imagem, salvo pedido explícito do humano; mudanças na bíblia passam pela `coordenacao` e pelo humano.
- Backlog único de bugs e erros em `docs/BUGS.md`, sob a frente `correcao-bugs`; BUG-001 (console no modo gráfico) e BUG-002 (dano de arma em infectados) são os P0 abertos.
- `main` é a linha de integração; as frentes de código usam branches `frente/<slug>` em worktrees `.worktrees/<slug>/`.
- Checagem headless do baseline em cópia temporária: importação no editor + 90 frames de execução sem erros no console. Os erros relatados no uso gráfico **não** foram reproduzidos nem resolvidos.
- Nenhuma correção de código, UI, rigging ou asset foi aplicada pela coordenação.

## Próximos passos

1. Abrir os chats nas worktrees correspondentes: `.worktrees/godot-prototipo`, `.worktrees/personagem-rigging`, `.worktrees/ui`, `.worktrees/interfaces-jogador` e `.worktrees/correcao-bugs`. Em 2026-12-28, `ui`, `interfaces-jogador`, `correcao-bugs` e `godot-prototipo` foram sincronizadas com `main` (já com a bíblia). A worktree `.worktrees/personagem-rigging` está em `d09edc5` com alterações locais não commitadas em `scripts/player.gd`, `actor.gd`, `infected.gd` e cenas de personagem: antes de continuar, o chat da frente deve preservar esse trabalho e incorporar `main` (ou consultar a bíblia na pasta principal). O trabalho de Asset Forge acontece nos repositórios externos, também guiado pela bíblia, e é acompanhado pelo plano de `assets-procedurais`.
2. Receber os handoffs das frentes, revisar as branches `frente/*` e integrar em `main` após o teste mínimo de cada entrega. `ui` e `interfaces-jogador` editam o mesmo `scripts/game_ui.gd` em blocos diferentes: conferir se helpers, atalhos e a ligação de sinais em `_ready()` estão coerentes ao integrar as duas branches. `correcao-bugs` pode tocar qualquer script/cena: revisar se o patch é mínimo, se tem aval da frente dona e se `docs/BUGS.md` foi atualizado.
3. Cobrar do humano: log completo dos erros de console no Godot 4.8 gráfico e links dos repositórios do Asset Forge.
4. Atualizar este handoff e o plano-mestre a cada integração relevante.

## Bloqueios e dependências

- Log completo dos erros de console (Godot 4.8 gráfico/gameplay) ainda não fornecido.
- URLs dos repositórios do Asset Forge ainda não registradas.
- Fonte/versão exata do personagem a importar precisa ser confirmada com o humano.
- O bug de dano de arma em infectados ainda não foi reproduzido com passos registrados.

## Contexto para retomar

- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Backlog de bugs:** [`docs/BUGS.md`](../../BUGS.md)
- **Índice de agentes:** [`docs/agentes/README.md`](../README.md)
- **Baseline:** commit `f144b2b`; estrutura inicial de memória: commit `668cc3d`.
- **Mapa:** `scenes/Main.tscn` → `scenes/world/Cabana07.tscn`; lógica em `scripts/`.

## Atualização de 2026-12-28

A auditoria está em [MATRIZ_RASTREABILIDADE](../../MATRIZ_RASTREABILIDADE.md). Revisar a pose do paciente na branch `frente/personagem-rigging` antes de integrar. A campanha completa e a comparação visual permanecem pendentes.

## Integração de 2026-12-28

As três frentes foram integradas com verificação gráfica automatizada. Consulte o [relatório](../../RELATORIO_INTEGRACAO.md) para os limites e as tarefas pendentes. O próximo passo é o teste manual integral e a integração de modelos e animações.

## Atualização — 28/12, 21h52 Fortaleza

O [plano obrigatório P0–P7](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md) orienta toda decisão. A frente cloud avançou até `c920302` e está bloqueada por quota; continuar o passo reserva/chave e rota de serviço na retomada, com foco artístico em personagens, gerador e extração. Não reiniciar Studio. Consultar HEAD e matriz atuais. O plano complementa os registros de integração históricos acima.

## Atualização — 28/12, 22h08 Fortaleza

Criado o consultor permanente [pesquisa](../pesquisa/HANDOFF.md), com base completa de referências, memórias e perfil Codex `dead_case_research`. A produção consulta o agente antes de decisões relevantes, sempre subordinada ao plano P0–P7; ler a pesquisa diretamente se o perfil não estiver disponível. Não reiniciar Studio ou interromper tarefa elegível. O guia integral e o agente estão em main; incorporar os commits de documentação com segurança ao retomar a frente cloud.

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/coordenacao.md) e [catálogo](../../../dead_caseConcepts/README.md). Fazer a distribuição por lote, guardar conflitos, garantir que as referências de todas as especialidades apareçam no aceite sem abrir nova frente. Verificar P0/P7 contínuos e P4/P1 funcional primeiro. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.
