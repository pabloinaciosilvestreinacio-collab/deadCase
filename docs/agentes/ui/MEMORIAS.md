# Memórias — ui

## Decisões

- **2026-12-27 — Escopo da frente:** `scripts/minimap.gd`, `scenes/ui/`, recursos próprios de UI e, em `scripts/game_ui.gd`, HUD, menus (início, pausa, morte, fim), diálogos, prompts, feedback de combate/dano, helpers visuais, gerenciador de modais, `_process`, `_input` e ligação de sinais em `_ready()`. Regras de jogo e `game_state.gd` não são alterados sem alinhamento.
- **2026-12-27 — Divisão com `interfaces-jogador`:** inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens passaram para a frente `interfaces-jogador`, que edita esses blocos no mesmo `scripts/game_ui.gd`. Mudanças em helpers, atalhos (`TAB`, `J`, `ESC`) ou na ligação de sinais em `_ready()` precisam ser combinadas entre as duas frentes.
- **2026-12-27 — API pública da UI preservada:** os métodos chamados por `player.gd` e outros scripts não podem sumir nem mudar de assinatura sem atualizar os chamadores em conjunto.

## Aprendizados e restrições

- `scripts/game_ui.gd` tem ~36 KB e constrói a árvore inteira em `_build_ui()`; `scenes/ui/GameUI.tscn` é só um `CanvasLayer` com script. Editar a cena no editor não mostra a UI real.
- O script usa `process_mode = PROCESS_MODE_ALWAYS` e controla mouse/modal via `GameState.modal_open`, `_show_modal()` e `_close_modal()`.
- O minimapa (`scripts/minimap.gd`) redesenha a cada frame com `queue_redraw()` e `_pulse`; candidato a revisão de custo se necessário. Ele lê `GameState` e o grupo `player`, incluindo `CameraPivot`.
- O minimapa usa coordenadas de mundo fixas: X de -48 a 48, Z de -44 a 38; construções e setores estão desenhados/mapeados em `minimap.gd` e repetidos em `player.gd::_update_sector_banner()` e `minimap.gd::_location_for()`.
- Itens e documentos exibidos vêm de `GameState` (`inventory`, `documents`) e de `ITEM_DESCRIPTIONS`/`ALL_DOCS` em `game_ui.gd`.
- A UI não deve ser reconstruída a cada frame; estilos e nós são criados uma vez em `_ready()`/`_build_ui()`.
- Erros de console relatados no jogo gráfico ainda não foram reproduzidos; a frente deve observar se algum deles vem da UI.

## Preferências e combinados

- Mudanças visuais com evidência (prints antes/depois em 1280×720 e 1600×900).
- Um commit por bloco coerente (ex.: HUD, modais, minimapa, acessibilidade).
- Trabalhar na branch `frente/ui`; integração em `main` é da `coordenacao`.
