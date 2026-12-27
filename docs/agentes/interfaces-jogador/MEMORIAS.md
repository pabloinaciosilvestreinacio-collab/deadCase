# Memórias — interfaces-jogador

## Decisões

- **2026-12-27 — Frente separada da `ui`:** `interfaces-jogador` cuida do inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens; `ui` mantém HUD, tela inicial, pausa, morte, fim de missão, diálogos, prompts, minimapa, feedback de combate/dano, identidade visual e helpers compartilhados. As duas frentes editam `scripts/game_ui.gd`, então trabalham em branches/worktrees próprias e a integração é da `coordenacao`.
- **2026-12-27 — Regras de jogo fora do escopo:** `scripts/game_state.gd` e `scripts/interactable.gd` não são editados por esta frente; pedidos de sinal/dado novo vão para o `HANDOFF.md` e são alinhados com `godot-prototipo`/`coordenacao`.
- **2026-12-27 — Extração para scripts próprios:** permitida se combinada com `ui`; `_ready()`, `_build_ui()` e os helpers visuais continuam sendo o ponto de encontro das duas frentes.

## Aprendizados e restrições

- `scripts/game_ui.gd` constrói toda a UI por código (`_build_ui()`); a cena `scenes/ui/GameUI.tscn` é só um `CanvasLayer` com script.
- Inventário: 8 slots fixos (`GameState.INVENTORY_CAPACITY`), grade 4×2, `selected_slot_index`; `_on_inventory_changed` é ligado ao sinal `GameState.inventory_changed` e também atualiza `med_count_label` do HUD (`[H] CURA: N`); `TAB` abre/fecha; `USAR [H]` só aparece para `medkit`/`bandage` e chama `player._use_medical_item()`; `DESCARTAR` aparece para tudo exceto `pistol` e chama `GameState.consume_item(sid, 1)`.
- Itens atuais: `pistol` (9MM), `ammo_9mm` (MUN), `medkit` (KIT+), `bandage` (ATD), `fuse` (FUS), `service_key` (CHV). `ITEM_DESCRIPTIONS` fica em `game_ui.gd`; `GameState.add_item` empilha munição (`kind == "ammo"`) e respeita o limite de 8 slots, notificando "Inventário cheio" quando não cabe.
- Diário: `ALL_DOCS` fixo em `game_ui.gd` com 6 documentos (D-01 a D-06); `_on_journal_changed` cruza `GameState.documents` com `ALL_DOCS` e mostra "??? (Não localizado)" para os não encontrados; `selected_doc_id` + `journal_open_btn` chamam `GameState.open_journal_document()`; `J` abre/fecha.
- Documentos: `_on_document_opened(title, content)` reage a `GameState.document_opened` (disparado na coleta em `interactable.gd` e na abertura pelo diário) e abre `document_panel`; o painel não tem rolagem própria de texto nem memória da origem.
- `_show_modal()` pausa a árvore, marca `GameState.modal_open` e mostra o mouse; `_close_modal()` restaura o mouse capturado quando a missão não terminou. Esses métodos e o `_input()` pertencem à frente `ui`.
- Estilo visual dos painéis usa helpers de `game_ui.gd` (`_make_center_panel`, `_flat_box`, `_styled_button`, `_label`, `_divider`); mudanças nesses helpers precisam de alinhamento com `ui`.

## Preferências e combinados

- Mudanças visuais com evidência (prints antes/depois em 1280×720 e 1600×900).
- Um commit por bloco coerente (ex.: inventário, diário, leitor de documentos, itens).
- Trabalhar na branch `frente/interfaces-jogador`; integração em `main` é da `coordenacao`.
