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
| BUG-001 | em investigação | P0 | Erros no console no uso gráfico do Godot 4.8 | `correcao-bugs` | — |
| BUG-002 | corrigido | P0 | Infectado não recebe dano de arma | `correcao-bugs` | `e9f7972` |
| BUG-003 | aberto | P2 | Raio de seleção de interação desalinhado da mira por `h_offset`/`v_offset` | `correcao-bugs` | — |

## Entradas

### BUG-001 — Erros no console no uso gráfico do Godot 4.8

- **Status:** em investigação
- **Prioridade:** P0
- **Reportado por / em:** humano, 2026-12-27 (relato verbal; sem log anexado)
- **Dono:** `correcao-bugs`
- **Passos para reproduzir:** abrir o projeto no Godot 4.8 (GL Compatibility), rodar `scenes/Main.tscn` no modo gráfico e jogar o fluxo principal; copiar o log completo do editor/execução.
- **Esperado:** nenhum erro no console.
- **Obtido:** segundo o relato, há erros de console no uso gráfico; a mensagem exata ainda não foi registrada pelo humano.
- **Evidência:** revisão (somente leitura) dos logs de execução gráfica já existentes no PC em 27/12/2026:
  - `%APPDATA%\Godot\app_userdata\Dead Case - Operacao Cabana 07\logs\` (16:39–16:54): nenhuma linha `ERROR:`; só o aviso de engine `WARNING: Your video card drivers are known to have low quality OpenGL 3.3 support, switching to ANGLE` (Intel HD Graphics 630, driver 27.20.100.8280) e a linha `OpenGL API OpenGL ES 3.0 (ANGLE ...) - Compatibility`; um log de 16:54 traz apenas saída de diagnóstico de assets (sem erros).
  - `...\Dead Case - Operação Cabana 07\logs\` (13:26–13:29): mesmo conteúdo (só o aviso de ANGLE).
  - Logs com `ERROR: Node not found: "Body"` (`res://scripts/door.gd:15`/`:16`) e `[PORTA CELEIRO] Malha da porta nao encontrada: Barn_Door2` estão em `...\Dead_Case_Prototype_0_1\logs\` (26–27/12) e vêm do protótipo antigo em `C:/Users/User/Documents/dead-case-prototype-0-1`, não do baseline atual: o `scripts/door.gd` atual referencia `$Hinge`, `$Hinge/DoorBody`, `$Hinge/DoorBody/CollisionShape3D` e `$InteractionArea`, todos presentes em `scenes/props/Door.tscn`.
  - Resumo em `docs/em-desenvolvimento/correcao-bugs/BUG-001-logs-2026-12-27.md`. A checagem headless da coordenação (importação no editor + 90 frames) também passou sem erros; isso não cobre o modo gráfico nem gameplay.
  - Revisão estática de `scripts/`, `scenes/`, `project.godot` e `.import`: todos os `ext_resource` e caminhos `@onready` existem; não há shaders ou `.tres` próprios; nenhum `.import` com `valid=false`; os 90 frames headless não exercitam gameplay (o menu inicial pausa a árvore).
- **Causa raiz:** não confirmada. Nenhum erro atribuível ao projeto foi encontrado por leitura nem nos logs gráficos disponíveis. O único aviso de console registrado no PC é ambiental (driver OpenGL 3.3 antigo → o engine troca para ANGLE), não vem do projeto e não há correção de código a aplicar; não silenciar. Hipóteses restantes, não confirmadas (confirmar com o log do humano): `Environment` de `Main.tscn` com `glow_enabled`/`fog_enabled`/`tonemap_mode = 2` em GL Compatibility; glTF `vintage_oil_lamp` com `KHR_materials_specular`/`KHR_materials_ior` e `alphaMode = BLEND`; `Label3D` com `billboard`/`outline_size` em `interactable.gd`/`infected.gd`; `set_script()` em runtime no minimapa (`game_ui.gd::_build_ui`) e `InputMap` criado em runtime em `player.gd`; mensagens do editor/importação que não vão para `user://logs`.
- **Correção:** nenhuma aplicada (sem causa confirmada no projeto).
- **Teste/regressão:** pendente de confirmação manual no Godot 4.8 gráfico. Pedir ao humano o texto exato das mensagens e os passos (execução ou editor), separar o aviso de ANGLE (driver) de erros do projeto e salvar o output do terminal do editor se for o caso; só então corrigir e confirmar console limpo no fluxo principal.
- **Commit:** —

### BUG-002 — Infectado não recebe dano de arma

- **Status:** corrigido (por leitura; teste manual pendente)
- **Prioridade:** P0
- **Reportado por / em:** humano, 2026-12-27 (relato verbal; sem passos registrados)
- **Dono:** `correcao-bugs`
- **Passos para reproduzir (a confirmar):** pegar a pistola no depósito, mirar (RMB) e atirar (LMB) em um infectado; observar hitmarker, redução de vida e morte.
- **Esperado:** o disparo acerta o infectado, aplica dano, mostra hitmarker e leva à morte quando a vida zera.
- **Obtido:** segundo o relato, o infectado não recebe dano com arma.
- **Evidência (leitura de código, sem executar o Godot):** `scripts/player.gd::_update_camera()` posiciona a câmera sobre o ombro via `camera.h_offset` (~0,64 normal / ~0,80 mirando) e `camera.v_offset` (~0,16 / ~0,14). No Godot 4, `h_offset`/`v_offset` deslocam o transform ajustado/frustum da câmera (`Camera3D::_get_adjusted_camera_transform`: origem + `basis.x * h_offset` + `basis.y * v_offset`) sem mover `camera.global_transform`; `camera.project_ray_origin()`/`project_ray_normal()` usam esse transform ajustado. `_fire()` lançava o raio de `camera.global_position` na direção `-camera.global_transform.basis.z`: um raio paralelo à mira, deslocado ~0,80 m para a esquerda e ~0,14 m para baixo, que passa ao lado da cápsula do infectado (raio 0,42 m; brute 0,42 × 1,22 ≈ 0,51 m) na altura do peito. O restante do caminho de dano está íntegro: infectados em collision layer 1, raio com máscara 1, `collide_with_areas = false`, RID do jogador excluído (jogador em layer 2), `infected.gd::take_damage()` reduz 44 de vida por tiro, zera layers, toca `death` e notifica; o corpo a corpo (`_execute_melee_hit()` → `apply_melee_hit()`) funciona por buscar inimigos por grupo.
- **Causa raiz:** raio do disparo em `scripts/player.gd::_fire()` desalinhado do centro real da tela por ignorar `h_offset`/`v_offset` da câmera.
- **Correção:** em `_fire()`, origem e direção do raio passam a vir do centro da tela com `camera.project_ray_origin(screen_center)` e `camera.project_ray_normal(screen_center)`, com `screen_center = get_viewport().get_visible_rect().size * 0.5` (inclui `h_offset`/`v_offset`, FOV e shake). Mantidos alcance de 70 m, máscara 1, `collide_with_areas = false`, `exclude = [get_rid()]` e o fluxo `take_damage()` + hitmarker.
- **Teste/regressão:** pendente de confirmação manual no Godot 4.8 gráfico (não executado por pedido do humano): (1) pegar a pistola no depósito, mirar e atirar em infectado comum, stalker e brute; conferir hitmarker, redução de vida (44 por tiro), morte e animação `death`; (2) confirmar que tiros na parede/chão continuam acertando o cenário e que atirar sem arma ou sem mira não dispara; (3) confirmar que o tiro acerta onde o retículo aponta (à direita do personagem, sobre o ombro).
- **Commit:** `e9f7972` — `fix(combate): alinhar raio do disparo à mira sobre o ombro`

### BUG-003 — Raio de seleção de interação desalinhado da mira por `h_offset`/`v_offset`

- **Status:** corrigido por leitura, validação manual pendente
- **Prioridade:** P2
- **Reportado por / em:** `correcao-bugs` (achado durante a leitura do BUG-002), 2026-12-27
- **Dono:** `correcao-bugs` (arquivo de `godot-prototipo`: `scripts/player.gd`)
- **Passos para reproduzir:** iniciar a operação e posicionar um objeto interativo (item, documento, ator, porta) na linha de mira; observar se o raio seleciona o alvo sob o retículo.
- **Esperado:** o alvo sob o retículo é selecionado pelo raio de `_update_interactable()`.
- **Obtido (por leitura):** `scripts/player.gd::_update_interactable()` ainda lança o raio de `camera.global_position` em `-camera.global_transform.basis.z`, também deslocado da mira (~0,64–0,80 m à esquerda, ~0,14–0,16 m abaixo) por `h_offset`/`v_offset`. Na prática o fluxo não quebra porque há fallback de proximidade por distância e ângulo da câmera sobre os grupos `interactables`/`doors`, que encontra o alvo mesmo sem o raio.
- **Causa raiz:** mesmo desalinhamento do BUG-002 no raio de `_update_interactable()` (`scripts/player.gd`).
- **Correção:** o raio usa a origem e a direção projetadas no centro da tela. O fallback de proximidade foi preservado.
- **Teste/regressão:** confirmar seleção de portas, itens, documentos, atores e painel do gerador com E antes/depois; se o raio for alinhado, validar também que paredes continuam bloqueando a seleção.
- **Commit:** —
