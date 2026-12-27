# Memórias — godot-prototipo

## Decisões

- **2026-12-27 — Prioridades da frente:** baseline e otimização de render, mundo menos quadrado, integração de rigging e assets procedurais (P1 no plano da frente). Os P0 de console limpo e dano de arma em infectados passaram para `correcao-bugs` (BUG-001 e BUG-002 em `docs/BUGS.md`).
- **2026-12-27 — Bugs e regressões:** bugs do jogo existente são registrados em `docs/BUGS.md` e tratados por `correcao-bugs`; regressões introduzidas por esta frente são corrigidas aqui mesmo.
- **2026-12-27 — Simplificação de render sem execução do Godot:** o humano pediu explicitamente para não rodar testes nem medir FPS nesta etapa; a primeira passada de render foi feita só por edição de cenas/config. Ganho não medido não é tratado como concluído: baseline × depois continua pendente no plano.
- **2026-12-27 — Árvores sem `MultiMesh` por enquanto:** reescrever as 28 instâncias de `Tree.tscn` como `MultiMeshInstance3D` à mão (sem abrir o editor) foi considerado arriscado; a primeira passada usou `visibility_range_end`/fade e `cast_shadow = 0` nas partes pequenas. Migrar para `MultiMesh` (mantendo as colisões nos `StaticBody3D` de tronco) fica como próximo passo.

## Aprendizados e restrições

- Stack: Godot 4.8 stable, GL Compatibility, cena principal `scenes/Main.tscn`. `docs/.gdignore` mantém a documentação fora dos recursos do jogo.
- Combate por arma: `scripts/player.gd::_fire()` exige `GameState.has_weapon` e `aiming`, lança raio de até 70 m a partir de `camera.global_position` na direção `-camera.global_transform.basis.z`, com máscara 1, `collide_with_areas = false` e apenas o RID do jogador excluído; ao acertar, procura `take_damage()` no collider e nos ancestrais. O dano de arma cai em `scripts/infected.gd::take_damage()`; o corpo a corpo usa `_execute_melee_hit()` → `apply_melee_hit()`.
- Câmera: `SpringArm3D` com máscara 1, `camera.h_offset`/`v_offset` para o ombro e checagem lateral por raycast em `_update_camera()`. O `h_offset` desloca a projeção, não o transform da câmera — validar se o raio do disparo continua coerente com a mira.
- Infecção: `infected.gd` cria `idle`, `walk`, `attack`, `death` e `hit` em `_build_animations()`; variantes `stalker`/`brute` dependem de `Visual/Torso`, `Visual/Head/EyeLeft` e `Visual/Head/EyeRight`. Substituir o rig exige preservar ou remapear esses caminhos.
- Jogador: `Player.tscn` tem 30 malhas; `player.gd` referencia `Visual`, `Visual/Head`, `Visual/RightArm/Weapon` (+ `MuzzleFlash`, `MuzzleLight`), braços/pernas e `AnimationPlayer`, além de criar as animações procedurais em código.
- Mundo: `Cabana07.tscn` instancia 28 `Tree.tscn` (7 malhas cada = 196 `MeshInstance3D`), além de muitas `MeshInstance3D` e `StaticBody3D` separadas; `ArchitectureFixes.tscn` tem 5 `OmniLight3D` (todas já com `shadow_enabled = false`) e `ModelEnhancements.tscn` tem 2 `OmniLight3D` (também já sem sombra) e 121 malhas. Candidatos a investigar no custo de render, sem conclusão medida ainda.
- Sombras no baseline: só o `DirectionalLight3D` de `Main.tscn` (padrão: 4 splits, 100 m, atlas 4096) e a `Flashlight` (SpotLight3D do jogador, `shadow_enabled = true`) projetavam sombra. Em 2026-12-27: direcional com `directional_shadow_mode = 1` (2 splits), `directional_shadow_max_distance = 60.0`, `shadow_blur = 1.5`; `project.godot` com `lights_and_shadows/directional_shadow/size=2048` e `lights_and_shadows/positional_shadow/atlas_size=2048`; lanterna sem sombra (trade-off visual reversível numa linha de `Player.tscn`). Tudo sem medição ainda.
- Propriedades úteis em `.tscn` (Godot 4): `cast_shadow = 0` (Off) em `MeshInstance3D`; `visibility_range_end`, `visibility_range_end_margin` e `visibility_range_fade_mode = 1` (Self) em `GeometryInstance3D`. Cenas do mundo usam CRLF, UTF-8 sem BOM; ao editar por script, preservar isso e não mexer em `load_steps` (só muda se entrar/sair recurso).
- Checagem headless limpa não descarta erros gráficos (shaders, drivers, luzes) nem bugs de gameplay.
- `game_ui.gd` é da frente `ui`; `player.gd` chama métodos da UI via `call`/`has_method` — a API pública da UI deve ser preservada.

## Preferências e combinados

- Registrar cada correção com causa raiz, teste e commit próprio; não silenciar erros de console.
- Medir performance antes/depois e registrar o número no histórico.
- Trabalhar só na branch `frente/godot-prototipo`; integração em `main` é da `coordenacao`.
