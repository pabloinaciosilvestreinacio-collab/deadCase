# Interfaces do jogador — inventário, diário, documentos e itens

- **Status:** em execução
- **Dono:** `interfaces-jogador`
- **Branch:** `frente/interfaces-jogador` · **Worktree:** `.worktrees/interfaces-jogador`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-28
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/interfaces-jogador/HANDOFF.md), [`docs/TESTE_MANUAL.md`](../../TESTE_MANUAL.md), plano [`2026-12-27-ui.md`](2026-12-27-ui.md)
- **Bíblia de referências (leitura obrigatória):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir **iconografia e UI** (grades, ícones, painéis, leitor) e época 2003.

## Objetivo

Finalizar as interfaces que o jogador usa para consultar e gerenciar o que carrega e descobre: **inventário**, **diário de evidências**, **leitor de documentos** e a apresentação/ações dos **itens** (descrição, ícone/badge, uso, descarte, feedback de coleta e inventário cheio), com boa legibilidade, navegação clara e coerência visual com o restante da UI.

## Contexto inicial (2026-12-27)

- Toda a UI é construída por código em `scripts/game_ui.gd` (`_build_ui()`); `scripts/game_ui.gd` é compartilhado com a frente `ui`, que cuida de HUD, menus, diálogos, prompts, minimapa e identidade visual.
- **Inventário:** painel `INVENTÁRIO TÁTICO` (780×470), grade 4×2 de 8 slots (`GameState.INVENTORY_CAPACITY`), painel de detalhes e ações; abre/fecha com `TAB`; `_show_inventory()`, `_on_inventory_changed()`, `selected_slot_index`; ações `USAR [H]` (itens médicos, via `player._use_medical_item()`) e `DESCARTAR` (`GameState.consume_item`); rodapé com confiança dos NPCs; o mesmo `_on_inventory_changed` também atualiza o contador de cura do HUD (`med_count_label`).
- **Diário:** painel `DIÁRIO DE INVESTIGAÇÃO • AMSC / PINEWOOD` (800×490), progresso `X / 6 EVIDÊNCIAS`, lista montada a partir de `ALL_DOCS` (6 documentos fixos: D-01 a D-06), prévia e botão `ABRIR DOCUMENTO COMPLETO`; abre/fecha com `J`; `_show_journal()`, `_on_journal_changed()`, `selected_doc_id`.
- **Documentos:** leitor `ARQUIVO CONFIDENCIAL • PINEWOOD ECO RESORT (2003)` (690×510, papel envelhecido); `_on_document_opened()` é chamado pelo sinal `GameState.document_opened` quando um documento é coletado (`interactable.gd`) ou aberto pelo diário (`GameState.open_journal_document`).
- **Itens:** metadados fixos em `game_ui.gd` — `ITEM_DESCRIPTIONS`, `_item_color()`, `_item_badge()`; itens atuais: `pistol`, `ammo_9mm`, `medkit`, `bandage`, `fuse`, `service_key`. Coleta e inventário cheio são tratados em `GameState.add_item()` (regras fora desta frente).
- Estilo atual: painéis escuros translúcidos com acento âmbar e inspiração survival horror; funcional, sem revisão final de layout, navegação por teclado, rolagem de textos longos ou identidade própria para estas telas.
- Nenhuma alteração foi feita ainda.

## Passos

- [ ] Mapear os fluxos atuais de ponta a ponta: coleta (`interactable.gd` → `GameState.add_item` → `inventory_changed`), inventário cheio, uso (tecla `H` e botão `USAR`), descarte, coleta de documento (`add_document` + `open_document`), abertura pelo diário, fechamento com `ESC`/`TAB`/`J`, pausa da árvore e captura do mouse.
- [ ] Revisar o inventário: grade, seleção, detalhes, ações disponíveis por tipo de item, estado após usar/descartar, quantidade, foco e navegação por teclado, legibilidade e estados vazios.
- [ ] Revisar o diário: progresso, evidências ainda não encontradas, seleção, prévia, abertura do documento completo, retorno ao diário e estado sem evidências.
- [ ] Revisar o leitor de documentos: leitura confortável de textos longos (quebra, rolagem se necessário), título, fechamento e retorno ao estado anterior (diário ou jogo).
- [ ] Revisar a apresentação dos itens: descrições (cobrem todos os itens existentes?), badges/cores, distinção visual entre categorias, coerência com `GameState` e com o que aparece no HUD.
- [ ] Melhorar a apresentação visual dessas telas (layout, tipografia, espaçamento, ícones/badges), alinhada à direção visual da frente `ui` e barata para o renderer GL Compatibility.
- [ ] Validar em 1280×720 e 1600×900 e ao redimensionar; testar coleta, uso, descarte, leitura e fechamento no fluxo completo, com console limpo.
- [ ] Registrar evidências (prints/descrição dos testes) e atualizar `docs/TESTE_MANUAL.md` na parte de inventário/diário/documentos, coordenando com `ui`.

## Escopo e limites

- **Dono destas partes de `scripts/game_ui.gd`:** `ALL_DOCS`, `ITEM_DESCRIPTIONS`, `_item_color`, `_item_badge`, `_show_inventory`, `_show_journal`, `_on_inventory_changed`, `_on_journal_changed`, `_on_document_opened`, variáveis dos painéis de inventário/diário/documento (incluindo `selected_slot_index` e `selected_doc_id`) e o bloco correspondente de `_build_ui()`.
- **Fica com `ui`:** HUD, tela inicial, pausa, morte, fim de missão, diálogos, prompts, minimapa, feedback de combate/dano, identidade visual geral e os helpers compartilhados (`_glass_style`, `_flat_box`, `_divider`, `_styled_button`, `_make_center_panel`, `_label`, `_show_modal`, `_close_modal`, `_process`, `_input`).
- Como as duas frentes editam o mesmo arquivo, cada uma trabalha na sua branch/worktree e a integração em `main` é feita pela `coordenacao`. Não alterar helpers, atalhos de teclado ou o gerenciador de modais sem alinhar com `ui`; se um helper mudar de assinatura, avisar no `HANDOFF.md`.
- Extrair o código destas telas para scripts próprios em `scripts/ui/` é permitido se for combinado com `ui` (o `_ready()` que conecta sinais e o `_build_ui()` continuam sendo o ponto de encontro).
- Não alterar regras de jogo, `scripts/game_state.gd`, `scripts/interactable.gd`, `scripts/player.gd` ou cenas de mundo; se precisar de um sinal, campo ou comportamento novo, registre o pedido no `HANDOFF.md` para alinhar com `godot-prototipo`/`coordenacao`.
- Não editar `scripts/minimap.gd` nem `scenes/ui/GameUI.tscn` sem alinhar com `ui`.
- Trabalhar na branch `frente/interfaces-jogador`, com push ao final para integração da `coordenacao`.

## Critério de conclusão

- [ ] Inventário, diário e leitor de documentos revisados e funcionando no fluxo principal.
- [ ] Itens com descrição, representação visual e ações coerentes com as regras atuais (inclusive uso médico e descarte).
- [ ] Layout íntegro em 1280×720 e 1600×900, com navegação por mouse e teclado.
- [ ] Nenhum erro de console atribuído a essas telas.
- [ ] `docs/TESTE_MANUAL.md` atualizado na parte de inventário/diário/documentos.
- [ ] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados; commits na branch e push feitos.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">
