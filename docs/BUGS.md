# Registro de bugs e erros

Backlog único de bugs e erros do protótipo Dead Case. A frente [`correcao-bugs`](agentes/correcao-bugs/HANDOFF.md) mantém este registro; qualquer frente pode reportar um bug aqui ou no `HANDOFF.md` da coordenação. Regras de fluxo e prioridades estão no plano [`2026-12-27-correcao-bugs.md`](planos/em-execucao/2026-12-27-correcao-bugs.md).

## Status e prioridade

- **Status:** `aberto` · `em investigação` · `corrigido` · `não reproduzido` · `não é bug` · `duplicado`
- **Prioridade:**
  - `P0` — trava o jogo ou o fluxo principal, crash, perda de progresso, erro repetitivo no console ou combate quebrado.
  - `P1` — atrapalha um fluxo relevante, com contorno possível.
  - `P2` — cosmético, raro ou de baixo impacto.

## Resumo

| ID | Status | Prioridade | Título | Dono | Commit |
| --- | --- | --- | --- | --- | --- |
| BUG-001 | aberto | P0 | Erros no console no uso gráfico do Godot 4.8 | `correcao-bugs` | — |
| BUG-002 | aberto | P0 | Infectado não recebe dano de arma | `correcao-bugs` | — |

## Entradas

### BUG-001 — Erros no console no uso gráfico do Godot 4.8

- **Status:** aberto
- **Prioridade:** P0
- **Reportado por / em:** humano, 2026-12-27 (relato verbal; sem log anexado)
- **Dono:** `correcao-bugs`
- **Passos para reproduzir:** abrir o projeto no Godot 4.8 (GL Compatibility), rodar `scenes/Main.tscn` no modo gráfico e jogar o fluxo principal; copiar o log completo do editor/execução.
- **Esperado:** nenhum erro no console.
- **Obtido:** segundo o relato, há erros de console no uso gráfico; a mensagem exata ainda não foi registrada.
- **Evidência:** a registrar em `docs/em-desenvolvimento/correcao-bugs/`. A checagem headless da coordenação (importação no editor + 90 frames) não mostrou erros; isso não cobre execução gráfica nem gameplay.
- **Causa raiz:** a investigar.
- **Correção:** a preencher.
- **Teste/regressão:** a preencher; confirmar console limpo no fluxo principal.
- **Commit:** —

### BUG-002 — Infectado não recebe dano de arma

- **Status:** aberto
- **Prioridade:** P0
- **Reportado por / em:** humano, 2026-12-27 (relato verbal; sem passos registrados)
- **Dono:** `correcao-bugs`
- **Passos para reproduzir (a confirmar):** pegar a pistola no depósito, mirar (RMB) e atirar (LMB) em um infectado; observar hitmarker, redução de vida e morte.
- **Esperado:** o disparo acerta o infectado, aplica dano, mostra hitmarker e leva à morte quando a vida zera.
- **Obtido:** segundo o relato, o infectado não recebe dano com arma.
- **Evidência:** a registrar em `docs/em-desenvolvimento/correcao-bugs/`.
- **Pistas iniciais (não confirmadas):** `scripts/player.gd::_fire()` (linha ~648 no baseline) exige `GameState.has_weapon` e `aiming`, lança raio de até 70 m a partir de `camera.global_position` na direção `-camera.global_transform.basis.z`, com máscara 1, `collide_with_areas = false` e o RID do jogador excluído; ao acertar, procura `take_damage()` no collider e nos ancestrais. O dano de arma cai em `scripts/infected.gd::take_damage()` (linha ~337). A câmera usa `SpringArm3D` com máscara 1 e `camera.h_offset`/`v_offset` para o ombro — o `h_offset` desloca a projeção, não o transform da câmera; validar alinhamento do raio com a mira, obstáculos/colisões antes do alvo, camadas de colisão e estado de morte.
- **Causa raiz:** a investigar.
- **Correção:** a preencher.
- **Teste/regressão:** a preencher; cobrir todos os tipos de infectado presentes no mapa. O corpo a corpo (`_execute_melee_hit()` → `apply_melee_hit()`) é um fluxo separado e pode servir de comparação.
- **Commit:** —
