# Handoff — interfaces-jogador

- **Papel:** cuidar das interfaces voltadas ao jogador — inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens — em coordenação com a frente `ui` (que mantém HUD, menus, diálogos, minimapa e identidade visual).
- **Status:** ativo (aguardando abertura do chat)
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** — (a definir)
- **Worktree:** `.worktrees/interfaces-jogador` · **Branch:** `frente/interfaces-jogador`
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir sobretudo **iconografia e UI** (grades, ícones de itens, painéis e leitor) e a época 2003.

## Estado atual

- Nada foi alterado pela frente ainda. O código dessas telas vive em `scripts/game_ui.gd` (construído por `_build_ui()`), que é compartilhado com `ui`.
- **Inventário:** `inventory_panel`, grade 4×2 (`inventory_grid`) com 8 slots (`GameState.INVENTORY_CAPACITY`), cartão de detalhes (`inventory_detail_title/desc`), ações (`inventory_actions_box`), rodapé com confiança (`inventory_trust_label`). Abre com `TAB` via `_show_inventory()`; `_on_inventory_changed(items)` monta a grade e é também ligado ao sinal `GameState.inventory_changed`. Botões: `USAR [H]` para `medkit`/`bandage` (chama `player._use_medical_item()`) e `DESCARTAR` para tudo exceto `pistol` (`GameState.consume_item(sid, 1)`).
- **Diário:** `journal_panel` (800×490), progresso `X / 6 EVIDÊNCIAS`, `journal_list` montada a partir de `ALL_DOCS` (D-01 a D-06) cruzado com `GameState.documents`, prévia (`journal_preview_title/body`) e `journal_open_btn` → `GameState.open_journal_document(selected_doc_id)`. Abre com `J` via `_show_journal()`; `_on_journal_changed(entries)`.
- **Leitor de documentos:** `document_panel` (690×510, papel envelhecido), `document_title_label`, `document_content_label`; `_on_document_opened(title, content)` é chamado pelo sinal `GameState.document_opened` (coleta em `interactable.gd` ou abertura pelo diário).
- **Itens:** `ITEM_DESCRIPTIONS` (6 ids: `pistol`, `ammo_9mm`, `medkit`, `bandage`, `fuse`, `service_key`), `_item_color()`, `_item_badge()`; texto dos slots montado em `_on_inventory_changed` (`BADGE\nNome\nxQtd`).
- Linhas de código no baseline: `ALL_DOCS`/`ITEM_DESCRIPTIONS` no topo de `game_ui.gd`; bloco de inventário em `_build_ui()` começa em `# --- INVENTÁRIO ...` (~linha 324), diário (~378) e documentos (~429); handlers `_show_inventory()` (~662), `_show_journal()` (~667), `_item_color()` (~678), `_item_badge()` (~686), `_on_inventory_changed()` (~696), `_on_journal_changed()` (~760), `_on_document_opened()` (~798). Os números podem mudar após edições.
- Estilo atual: painéis escuros translúcidos com acento âmbar; funcional, sem revisão final de layout, foco/teclado, rolagem de textos longos ou identidade própria.

## Próximos passos

1. Abrir a worktree `.worktrees/interfaces-jogador`, ler o plano e rodar o jogo no Godot 4.8 para capturar o estado atual do inventário, diário e leitor de documentos em 1280×720 e 1600×900.
2. Mapear os fluxos de coleta, uso, descarte, inventário cheio, leitura e fechamento (incluindo pausa da árvore, mouse e retorno ao jogo/diário).
3. Definir com `ui` o alinhamento visual (paleta, tipografia, botões) e a fronteira de edição no `game_ui.gd` compartilhado antes de mexer em helpers.
4. Revisar e melhorar inventário, diário, leitor de documentos e apresentação/ações dos itens, mantendo as regras em `game_state.gd` intactas.
5. Validar, registrar evidências, atualizar `docs/TESTE_MANUAL.md` na parte dessas telas, atualizar plano/histórico/memórias/handoff, commitar na branch e fazer push.

## Bloqueios e dependências

- Nenhum bloqueio técnico para começar.
- Depende de alinhamento com `ui` para helpers compartilhados, atalhos (`TAB`, `J`, `ESC`), gerenciador de modais e identidade visual.
- Se precisar de dado/sinal novo em `GameState` (ex.: descrição de item vinda do estado, lista de documentos dinâmica), registrar o pedido no handoff para alinhar com `godot-prototipo`/`coordenacao` — não editar `game_state.gd` por conta própria.
- Ícones/artes procedurais do Asset Forge, se forem usados aqui, dependem de `assets-procedurais`.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-interfaces-jogador.md`](../../planos/em-execucao/2026-12-27-interfaces-jogador.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Plano e handoff da frente `ui` (fronteira de escopo):** [`2026-12-27-ui.md`](../../planos/em-execucao/2026-12-27-ui.md) e [`docs/agentes/ui/HANDOFF.md`](../ui/HANDOFF.md)
- **Dados e regras lidos (não alterar):** `scripts/game_state.gd` — `INVENTORY_CAPACITY = 8`, `inventory` (dicionários `{id, name, kind, quantity}`), `documents` (`{id, title, content}`), sinais `inventory_changed`, `journal_changed`, `document_opened`, `trust_changed`; funções `add_item`, `consume_item`, `use_medical_item`, `add_document`, `open_document`, `open_journal_document`, `get_trust`, `notify`.
- **Quem emite os fluxos:** `scripts/interactable.gd` (~linhas 151–156) chama `GameState.add_item` / `add_document` + `open_document`; `scripts/player.gd` usa a tecla `H` (`_use_medical_item`, ~linha 686) e `scripts/actor.gd` (~linha 108) consome item médico via `GameState.use_medical_item()`.
- **Pontos a validar na primeira sessão (observações, não causas confirmadas):** descarte de item com quantidade > 1 remove uma unidade e notifica "Item descartado." sem dizer qual; após descartar, o slot selecionado pode ficar além do fim da lista (o handler já cai no estado "SLOT VAZIO"); `USAR [H]` no inventário chama o jogador, que pode falhar se a vida estiver cheia (conferir feedback); `_on_document_opened` não guarda de onde o documento foi aberto (ao fechar, volta ao jogo, não ao diário); `document_content_label` não tem rolagem própria se o texto passar da altura do painel; `ALL_DOCS` é fixo em `game_ui.gd` e precisa ficar em sincronia com os documentos espalhados pelo mapa.
- **Escopo compartilhado:** `scripts/game_ui.gd` também é editado por `ui`; helper/atalho/modal não mudam sem alinhamento. Integração em `main` é da `coordenacao`.
- **Bugs e erros:** registre em [`docs/BUGS.md`](../../BUGS.md) (dono `correcao-bugs`) ou avise a `coordenacao`; patches mínimos da `correcao-bugs` nestas telas chegam com aviso no handoff. Regressões introduzidas por esta frente são corrigidas aqui.

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/interfaces-jogador.md) e [catálogo](../../../dead_caseConcepts/README.md). Cruze inventário, documentos, investigações, objetos e interação. Preserve IDs dos casos A–G e comportamento de save; leia a imagem antes de implementar a tela ou item relacionado. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.
