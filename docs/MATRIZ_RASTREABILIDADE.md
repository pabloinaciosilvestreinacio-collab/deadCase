# Matriz de rastreabilidade — Operação Cabana 07

Base auditada em 2026-12-28, `main` no commit `b8e3885`. Os estados abaixo descrevem a leitura do código e os testes indicados. O roteiro completo está em [TESTE_MANUAL](TESTE_MANUAL.md).

| Requisito | Implementação | Verificação | Estado |
| --- | --- | --- | --- |
| Entrada e orientação | `project.godot`, `scenes/Main.tscn`, `scripts/minimap.gd` | Importação e inicialização Godot 4.8 | Parcial, falta percurso gráfico |
| Conversa e confiança | `scripts/actor.gd`, `scripts/game_state.gd` | Escolhas e retorno ao jogo | Implementado, teste manual pendente |
| Portas e passagem | `scripts/door.gd`, `scenes/props/Door.tscn` | Abrir, fechar, passar e selecionar | Parcial, seleção em revisão no BUG-003 |
| Evidências D-01 a D-06 | `scenes/world/Cabana07.tscn`, `scripts/interactable.gd` | Coletar e reler no diário | Implementado, fluxo completo pendente |
| Inventário e recursos | `scripts/game_state.gd`, `scripts/game_ui.gd` | Lotação, consumo, descarte | Parcial, validação manual pendente |
| Movimento e câmera TPS | `scripts/player.gd`, `scenes/player/Player.tscn` | Caminhar, agachar, correr e transições | Parcial, animações procedurais |
| Infectados | `scripts/infected.gd`, `scenes/actors/Infected.tscn` | Percepção, perseguição e reação | Parcial, comportamento em jogo pendente |
| Gerador e extração | `scripts/interactable.gd`, `scripts/game_state.gd` | Fusível, persistência e reinício | Implementado, teste integral pendente |
| Direção visual 2003 | [Bíblia](BIBLIA_REFERENCIAS.md), `scenes/world/` | Comparação gráfica da floresta, água e cabanas | Parcial, predominam formas primitivas |
| Modelos e animações | `scenes/player/`, `scenes/actors/` | Rig, contato dos pés e transições | Parcial, modelos e bibliotecas externas ainda não integrados nesta base |
| UI e acessibilidade | `scripts/game_ui.gd`, `scripts/minimap.gd` | Modais, escala e leitura | Parcial, teste gráfico completo pendente |
| Desempenho | `project.godot`, `scenes/world/` | FPS, mediana, p95 e draw calls em percurso fixo | Não medido nesta auditoria |

## Evidências e recursos

- Godot 4.8 stable e GL Compatibility configurados na entrada. O teste gráfico desta sessão abriu com ANGLE no Intel HD 630 e encerrou após 180 frames sem erros de script.
- A importação headless e a execução de 90 frames passaram. O menu inicial pausa o jogo, portanto esses frames não validam a missão.
- A base contém três modelos glTF do Poly Haven, seus buffers e texturas em 1K. A origem está registrada em [ASSET_CREDITS](ASSET_CREDITS.md). Os packs Quaternius citados nos créditos não estão nesta base.
- A correção da pose do paciente foi entregue em `frente/personagem-rigging`, commit `b948462`, com teste geométrico. Aguarda revisão visual e integração.
