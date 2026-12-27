# Memórias — correcao-bugs

## Decisões

- **2026-12-27 — Frente dedicada a bugs/erros:** `correcao-bugs` é dona do backlog `docs/BUGS.md`, dos artefatos em `docs/em-desenvolvimento/correcao-bugs/` e de patches mínimos para bugs/erros em scripts e cenas. Features, otimização, redesign, rigging e integração de assets continuam com as frentes donas.
- **2026-12-27 — P0 transferidos:** BUG-001 (console no modo gráfico) e BUG-002 (dano de arma em infectados) saíram do plano do `godot-prototipo` e passaram para esta frente.
- **2026-12-27 — Arquivos compartilhados:** patch de bug em arquivo de outra frente é permitido se for pequeno e cirúrgico, com aviso no `HANDOFF.md` da frente dona e no handoff da `coordenacao`; se exigir mudança estrutural, entregar diagnóstico + patch sugerido para a frente dona.
- **2026-12-27 — Regressão de outra frente:** o bug é de quem o introduziu; esta frente registra, ajuda no diagnóstico e cobra a correção, ou corrige a pedido da frente dona.
- **2026-12-27 — Um bug por commit:** `fix(escopo): ...` com `BUG-XXX` no corpo; sem refatoração de carona e sem silenciar erros de console.

## Aprendizados e restrições

- Stack: Godot 4.8 stable, GL Compatibility, cena principal `scenes/Main.tscn`; mapa em `scenes/world/Cabana07.tscn`.
- Checagem headless (importação no editor + 90 frames) passou sem erros em 27/12/2026; não cobre execução gráfica (shaders, driver, luzes) nem gameplay manual. Não declarar "console limpo" sem teste gráfico.
- Combate por arma: `player.gd::_fire()` exige `GameState.has_weapon` e `aiming`, raio de até 70 m, máscara 1, `collide_with_areas = false`, RID do jogador excluído; procura `take_damage()` no collider/ancestrais; dano em `infected.gd::take_damage()` (44 por tiro). Desde o BUG-002 (commit `e9f7972`) a origem e a direção do raio vêm de `camera.project_ray_origin()`/`project_ray_normal(get_viewport().get_visible_rect().size * 0.5)`, não mais de `camera.global_position`/`-camera.global_transform.basis.z`. Corpo a corpo usa `_execute_melee_hit()` → `apply_melee_hit()` (fluxo separado, por grupo, útil para comparar).
- Câmera: `SpringArm3D` com máscara 1, `camera.h_offset`/`v_offset` para o ombro (0,64/0,16 normal; 0,80/0,14 mirando) e checagem lateral por raycast em `_update_camera()`. No Godot 4, `h_offset`/`v_offset` deslocam o transform ajustado/frustum da câmera (`_get_adjusted_camera_transform`: origem + `basis.x * h_offset` + `basis.y * v_offset`) sem mover `camera.global_transform`. Qualquer raio de mira (tiro, seleção, interação) deve usar `project_ray_origin`/`project_ray_normal` no centro da tela; `-camera.global_transform.basis.z` a partir de `camera.global_position` fica deslocado ~0,64–0,80 m à esquerda e ~0,14–0,16 m abaixo. `_update_interactable()` ainda usa o raio antigo (BUG-003, contornado pelo fallback de proximidade).
- Console no PC de referência: todo run gráfico aqui (Intel HD Graphics 630, driver 27.20.100.8280) imprime `WARNING: Your video card drivers are known to have low quality OpenGL 3.3 support, switching to ANGLE.`; é aviso do engine/driver, não erro do projeto, e não deve ser silenciado. `user://logs/godot.log` registra as execuções do jogo (não o console do editor/importação); logs do protótipo antigo `Dead_Case_Prototype_0_1` (`door.gd:15/16 Body not found`) não se aplicam ao baseline atual.
- UI quase toda em `scripts/game_ui.gd` (`_build_ui()`); `scenes/ui/GameUI.tscn` é mínimo. `minimap.gd` desenha em `_draw()` com coordenadas fixas de mundo.
- Jogador, NPCs e infectados são primitivos com animações procedurais em código; o contrato de nós de `player.gd`/`infected.gd`/`actor.gd` está nas memórias de `personagem-rigging`.
- Documentação em `docs/` tem `.gdignore`; logs e prints de investigação ficam em `docs/em-desenvolvimento/correcao-bugs/`, nomeados por ID do bug.

## Preferências e combinados

- Registrar passos de reprodução, causa raiz e teste antes de fechar um bug; sem causa raiz confirmada, não declarar correção.
- Evidência objetiva: log relevante, print ou teste headless; evitar dumps gigantes no Git.
- Trabalhar na branch `frente/correcao-bugs`; integração em `main` é da `coordenacao`.
