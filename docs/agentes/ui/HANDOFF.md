# Handoff — ui

- **Papel:** finalizar a interface geral do protótipo (HUD, menus de início/pausa/morte/fim, diálogos, prompts, minimapa, feedback de combate/dano e identidade visual), com legibilidade e baixo custo. **Inventário, diário de evidências, leitor de documentos e itens** são da frente [`interfaces-jogador`](../interfaces-jogador/HANDOFF.md) desde 2026-12-27.
- **Status:** ativo (aguardando abertura do chat)
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** — (a definir)
- **Worktree:** `.worktrees/ui` · **Branch:** `frente/ui`
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir sobretudo **iconografia e UI**, **mood cores** e a época 2003.

## Estado atual

- Nada foi alterado pela frente ainda. A UI é construída praticamente toda por código em `scripts/game_ui.gd` (`_build_ui()`); `scenes/ui/GameUI.tscn` é mínimo (raiz `CanvasLayer` com script).
- `scripts/minimap.gd` é um `Control` desenhado com `_draw()`: usa coordenadas fixas do mundo (`WORLD_MIN/MAX`, construções e setores), `GameState` e o grupo `player`.
- Telas/estados existentes: início, HUD (objetivo, vida, stamina, arma/munição, item médico, postura, lanterna, prompt de interação, mensagens, banner de setor, minimapa), pausa, inventário de 8 espaços, diário, leitor de documento, diálogo, morte e fim de missão.
- Estilo atual: painéis escuros translúcidos com acento âmbar, inspiração survival horror; funcional, ainda sem revisão final de identidade, responsividade ou acessibilidade.

## Próximos passos

1. Abrir a worktree `.worktrees/ui`, rodar o jogo e capturar o estado atual das telas em 1280×720 e 1600×900.
2. Mapear telas/estados e definir uma direção visual curta (paleta, tipografia, ícones, espaçamento, hierarquia).
3. Revisar HUD em jogo e os modais da frente (início, pausa, diálogo, morte, fim de missão), incluindo estados vazios, navegação, foco e mouse/teclado. Inventário, diário e leitor de documentos ficam com `interfaces-jogador`.
4. Corrigir responsividade, contraste e feedback de combate/dano; reduzir desperdício por frame.
5. Validar o fluxo completo, atualizar `docs/TESTE_MANUAL.md` com os pontos de UI e registrar evidências.
6. Atualizar plano, histórico, memórias e handoff; commitar na branch e fazer push.

## Bloqueios e dependências

- Nenhum bloqueio técnico para começar. A direção de arte da UI pode ser alinhada com o humano.
- Ícones/artes procedurais do Asset Forge, se forem usados na UI, dependem da frente `assets-procedurais`; não bloquear a revisão estrutural por isso.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-ui.md`](../../planos/em-execucao/2026-12-27-ui.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **API pública que deve ser preservada:** `show_interaction_prompt`, `hide_interaction_prompt`, `set_aiming`, `show_hitmarker`, `flash_damage`, `set_stamina`, `set_stance`, `set_flashlight_state`, `show_sector_banner`, `set_player_status`, `show_death` (chamadas por `player.gd`/outros via `has_method`).
- **Dependências externas lidas pela UI:** sinais e campos de `GameState` (`inventory_changed`, `journal_changed`, `objective_changed`, `message_requested`, `document_opened`, `dialogue_opened`, `dialogue_closed`, `mission_finished`, `trust_changed`, `modal_open`, `inventory`, `documents`, `objective_text`, `INVENTORY_CAPACITY`, etc.) e o grupo `player` (posição, `CameraPivot`).
- **Escopo:** editar `scripts/minimap.gd`, `scenes/ui/`, recursos próprios de UI e, em `scripts/game_ui.gd`, HUD, menus (início, pausa, morte, fim), diálogos, prompts, feedback de combate/dano, helpers visuais, gerenciador de modais, `_process`, `_input` e a ligação de sinais em `_ready()`. Inventário, diário, leitor de documentos e itens pertencem a `interfaces-jogador` — não editar sem alinhar. Não alterar regras de jogo, `game_state.gd` ou scripts de personagem/mundo sem alinhar com `godot-prototipo`/`coordenacao`.
- **Fronteira com `interfaces-jogador`:** as duas frentes editam `scripts/game_ui.gd`; se mudar um helper (`_flat_box`, `_styled_button`, `_make_center_panel`, `_label`, `_divider`, `_show_modal`, `_close_modal`), um atalho (`TAB`, `J`, `ESC`) ou a ligação de sinais em `_ready()`, registre no `HANDOFF.md` para a outra frente e para a `coordenacao`.
- **Bugs e erros:** registre em [`docs/BUGS.md`](../../BUGS.md) (dono `correcao-bugs`) ou avise a `coordenacao`; patches mínimos da `correcao-bugs` em `game_ui.gd` chegam com aviso no handoff. Regressões introduzidas por esta frente são corrigidas aqui.
- **Coordenadas do minimapa:** `WORLD_MIN_X=-48`, `WORLD_MAX_X=48`, `WORLD_MIN_Z=-44`, `WORLD_MAX_Z=38`; setores em `player.gd::_update_sector_banner()` e `minimap.gd::_location_for()` precisam continuar coerentes com o mapa.

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/ui.md) e [catálogo](../../../dead_caseConcepts/README.md). Use HUD, menu, configurações, inventário e atmosfera como referência de linguagem comum. Não transformar elementos de cenário em UI intrusiva; teste 720p/540p, foco e preferências. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.
