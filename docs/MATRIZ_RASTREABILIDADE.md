# Matriz de rastreabilidade — Operação Cabana 07

Base auditada em 2026-12-28, `main` no commit `b8e3885`. Os estados abaixo descrevem a leitura do código e os testes indicados. O roteiro completo está em [TESTE_MANUAL](TESTE_MANUAL.md).

| Requisito | Implementação | Verificação | Estado |
| --- | --- | --- | --- |
| Entrada e orientação | `project.godot`, `scenes/Main.tscn`, `scripts/minimap.gd` | Importação e inicialização Godot 4.8 | Parcial, falta percurso gráfico |
| Conversa e confiança | `scripts/actor.gd`, `scripts/game_state.gd` | Escolhas e retorno ao jogo | Implementado, teste manual pendente |
| Portas e passagem | `scripts/door.gd`, `scenes/props/Door.tscn` | Abrir, fechar, passar e selecionar | Parcial, seleção em revisão no BUG-003 |
| Evidências D-01 a D-06 | `scenes/world/Cabana07.tscn`, `scripts/interactable.gd` | Coletar e reler no diário | Implementado, fluxo completo pendente |
| Inventário e recursos | `scripts/game_state.gd`, `scripts/game_ui.gd` | Lotação, consumo, descarte | Parcial, validação manual pendente |
| Movimento e câmera TPS | `scripts/player.gd`, `scenes/player/Player.tscn` | Caminhar, agachar, correr e transições | Parcial, com animações UAL no rig Quaternius; percurso gráfico completo pendente |
| Infectados | `scripts/infected.gd`, `scenes/actors/Infected.tscn` | Percepção, perseguição e reação | Parcial, comportamento em jogo pendente |
| Gerador e extração | `scripts/interactable.gd`, `scripts/game_state.gd` | Fusível, persistência e reinício | Implementado, teste integral pendente |
| Direção visual 2003 | [Bíblia](BIBLIA_REFERENCIAS.md), `scenes/world/` | Comparação gráfica da floresta, água e cabanas | Parcial, predominam formas primitivas |
| Modelos e animações (P1/P4 funcional) | `scenes/player/`, `scenes/actors/`, `scenes/characters/`, `scripts/character_{model,animations,gear}.gd` | Rig Quaternius + clipes UAL; `tests/pose_paciente.gd`; `tests/integracao_cabana.gd` (31/31); render GL Compatibility (pré-merge); sem FPS formal | Implementado na `main` em 2026-12-29 (`ebb50ea` + encerramento); revisão gráfica presencial e FPS no hardware real pendentes |
| UI e acessibilidade | `scripts/game_ui.gd`, `scripts/minimap.gd` | Modais, escala e leitura | Parcial, teste gráfico completo pendente |
| Desempenho | `project.godot`, `scenes/world/` | FPS, mediana, p95 e draw calls em percurso fixo | Não medido nesta auditoria |

## Evidências e recursos

- Godot 4.8 stable e GL Compatibility configurados na entrada. O teste gráfico desta sessão abriu com ANGLE no Intel HD 630 e encerrou após 180 frames sem erros de script.
- A importação headless e a execução de 90 frames passaram. O menu inicial pausa o jogo, portanto esses frames não validam a missão.
- A base contém três modelos glTF do Poly Haven, seus buffers e texturas em 1K, e os packs Quaternius CC0 em `assets/characters/` (packs `Universal Base Characters`, cabelos e `UAL1`/`UAL2` Standard). As origens e licenças estão registradas em [ASSET_CREDITS](ASSET_CREDITS.md).
- A pose do paciente foi inicialmente corrigida em `b948462` (geometria primitiva) e depois substituída pelo rig Quaternius: a sobrevivente fica deitada na maca via `Visual` e `tests/pose_paciente.gd` valida o rig (`resultado=true` em 2026-12-29). Integrada à `main` em 2026-12-29 por decisão explícita do humano (ver `docs/agentes/personagem-rigging/HISTORICO.md`).
