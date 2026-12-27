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
- Combate por arma: `player.gd::_fire()` exige `GameState.has_weapon` e `aiming`, raio de até 70 m de `camera.global_position` na direção `-camera.global_transform.basis.z`, máscara 1, `collide_with_areas = false`, RID do jogador excluído; procura `take_damage()` no collider/ancestrais; dano em `infected.gd::take_damage()`. Corpo a corpo usa `_execute_melee_hit()` → `apply_melee_hit()` (fluxo separado, útil para comparar).
- Câmera: `SpringArm3D` com máscara 1, `camera.h_offset`/`v_offset` para o ombro e checagem lateral por raycast em `_update_camera()`; `h_offset` desloca a projeção, não o transform da câmera.
- UI quase toda em `scripts/game_ui.gd` (`_build_ui()`); `scenes/ui/GameUI.tscn` é mínimo. `minimap.gd` desenha em `_draw()` com coordenadas fixas de mundo.
- Jogador, NPCs e infectados são primitivos com animações procedurais em código; o contrato de nós de `player.gd`/`infected.gd`/`actor.gd` está nas memórias de `personagem-rigging`.
- Documentação em `docs/` tem `.gdignore`; logs e prints de investigação ficam em `docs/em-desenvolvimento/correcao-bugs/`, nomeados por ID do bug.

## Preferências e combinados

- Registrar passos de reprodução, causa raiz e teste antes de fechar um bug; sem causa raiz confirmada, não declarar correção.
- Evidência objetiva: log relevante, print ou teste headless; evitar dumps gigantes no Git.
- Trabalhar na branch `frente/correcao-bugs`; integração em `main` é da `coordenacao`.
