# Handoff — correcao-bugs

- **Papel:** diagnosticar e corrigir bugs e erros do protótipo (console do Godot, gameplay, combate, UI, personagem e cenas), mantendo o backlog em `docs/BUGS.md` com causa raiz, correção mínima e teste de regressão.
- **Status:** ativo (aguardando abertura do chat)
- **Atualizado em:** 2026-12-27
- **Último harness/modelo:** — (a definir)
- **Worktree:** `.worktrees/correcao-bugs` · **Branch:** `frente/correcao-bugs`

## Estado atual

- Nenhum bug foi corrigido ainda; o baseline (`f144b2b`) está intacto.
- Backlog inicial em [`docs/BUGS.md`](../../BUGS.md), com dois P0 abertos:
  - **BUG-001 — Erros no console no uso gráfico do Godot 4.8.** Sem log/passos registrados. A checagem headless da coordenação (importação no editor + 90 frames) passou sem erros, mas não cobre o modo gráfico nem gameplay.
  - **BUG-002 — Infectado não recebe dano de arma.** Sem passos registrados. Pistas iniciais (não confirmadas): `scripts/player.gd::_fire()` (~linha 648) exige `GameState.has_weapon` e `aiming`, lança raio de até 70 m de `camera.global_position` na direção `-camera.global_transform.basis.z`, com máscara 1, `collide_with_areas = false` e o RID do jogador excluído; se acerta, procura `take_damage()` no collider/ancestrais; o dano cai em `scripts/infected.gd::take_damage()` (~linha 337). A câmera usa `SpringArm3D` com máscara 1 e `camera.h_offset`/`v_offset` para o ombro — o `h_offset` desloca a projeção, não o transform da câmera.
- Os dois P0 foram transferidos do plano do `godot-prototipo` para esta frente; `godot-prototipo` segue com render, mundo e integração.

## Próximos passos

1. Abrir a worktree `.worktrees/correcao-bugs`, ler o plano e rodar o projeto no Godot 4.8 gráfico para capturar o log completo (BUG-001).
2. Reproduzir BUG-002 com passos claros (pegar a pistola, mirar, atirar, observar hitmarker/vida/morte) e registrar a evidência.
3. Isolar causa raiz, corrigir com patch mínimo, testar o fluxo e atualizar `docs/BUGS.md` com status/causa/teste/commit.
4. Atualizar `docs/TESTE_MANUAL.md` se o roteiro mudar e montar um roteiro mínimo de regressão.
5. Atualizar plano, histórico, memórias e handoff; commitar na branch `frente/correcao-bugs` e fazer push.

## Bloqueios e dependências

- Falta o log completo dos erros de console do modo gráfico e passos de reprodução do BUG-001; reproduzir localmente primeiro.
- Falta confirmar os passos exatos do BUG-002 (arma equipada, mira, alvo, obstáculos).
- As demais frentes ainda não entregaram código; quando entregarem, esta frente apoia a caça a regressões reportadas.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-correcao-bugs.md`](../../planos/em-execucao/2026-12-27-correcao-bugs.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Backlog:** [`docs/BUGS.md`](../../BUGS.md) · **Evidências:** [`docs/em-desenvolvimento/correcao-bugs/`](../../em-desenvolvimento/correcao-bugs/README.md)
- **Dono dos arquivos (avisar antes de patch grande):** `godot-prototipo` (gameplay, mundo, `game_state.gd`, `player.gd`, `infected.gd`, `actor.gd`), `ui` (`game_ui.gd`: HUD, menus, diálogos, prompts, minimapa, helpers/modais; `minimap.gd`; `scenes/ui/`), `interfaces-jogador` (inventário, diário, leitor de documentos e itens em `game_ui.gd`), `personagem-rigging` (rig e animações), `assets-procedurais` (assets do Asset Forge).
- **Regra de patch:** correção mínima e cirúrgica; um commit por bug com `fix(escopo): ...` e `BUG-XXX` no corpo; sem refatoração de carona, sem silenciar erros.
- **Godot:** `C:\Users\User\Downloads\Godot_v4.8-stable_win64.exe\Godot_v4.8-stable_win64_console.exe` (usado pela coordenação em modo headless; confirmar o executável gráfico na primeira sessão).
