# Handoff — correcao-bugs

- **Papel:** diagnosticar e corrigir bugs e erros do protótipo (console do Godot, gameplay, combate, UI, personagem e cenas), mantendo o backlog em `docs/BUGS.md` com causa raiz, correção mínima e teste de regressão.
- **Status:** ativo (aguardando validação manual no Godot gráfico)
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** subagente de `correcao-bugs` (OpenCode / DeepSeek V4.1 Flash)
- **Worktree:** `.worktrees/correcao-bugs` · **Branch:** `frente/correcao-bugs`
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir se a correção não contraria visual, UI, paleta ou época 2003.

## Estado atual

- Backlog em [`docs/BUGS.md`](../../BUGS.md):
  - **BUG-002 — Infectado não recebe dano de arma: `corrigido` por leitura (teste manual pendente).** Causa raiz: `scripts/player.gd::_fire()` lançava o raio de `camera.global_position` em `-camera.global_transform.basis.z`, mas a câmera fica sobre o ombro via `camera.h_offset` (~0,64–0,80 m) e `camera.v_offset` (~0,14–0,16 m); no Godot 4 os offsets deslocam o transform ajustado/frustum da câmera sem mover o transform do nó, então o raio passava ~0,80 m à esquerda e ~0,14 m abaixo do retículo, ao lado da cápsula do infectado. Patch: `_fire()` usa `camera.project_ray_origin()`/`project_ray_normal(get_viewport().get_visible_rect().size * 0.5)`; mantidos alcance 70 m, máscara 1, `collide_with_areas = false`, `exclude = [get_rid()]` e o fluxo `take_damage()` + hitmarker. Commit `e9f7972`.
  - **BUG-001 — Erros no console no uso gráfico do Godot 4.8: `em investigação`.** Os logs gráficos existentes no PC (`%APPDATA%\Godot\app_userdata\Dead Case - Operacao Cabana 07\logs\`, 16:39–16:54, e a pasta com acento, 13:26–13:29) não têm nenhum `ERROR:`; só o aviso de engine/driver `low quality OpenGL 3.3 support, switching to ANGLE` (Intel HD Graphics 630, driver 27.20.100.8280). Logs com `ERROR: Node not found: "Body"` (`door.gd:15/16`) são do protótipo antigo `Dead_Case_Prototype_0_1` e não valem para o `door.gd`/`Door.tscn` atuais. Revisão estática não achou causa confirmável no projeto; hipóteses e evidência em `docs/BUGS.md` e `docs/em-desenvolvimento/correcao-bugs/BUG-001-logs-2026-12-27.md`.
  - **BUG-003 — Raio de seleção de interação desalinhado da mira (novo, P2, `aberto`):** `player.gd::_update_interactable()` ainda usa `camera.global_position`/`-camera.global_transform.basis.z` (mesmo desalinhamento por `h_offset`/`v_offset`); contornado pelo fallback de proximidade por grupo. Não corrigido.
- Nenhum teste foi executado e o Godot não foi rodado nesta sessão (pedido explícito do humano); tudo foi feito por leitura de código e dos logs já existentes no disco.

## Avisos a outras frentes

- **`godot-prototipo`, `interfaces-jogador` e `coordenacao`:** `scripts/player.gd` foi alterado em `_fire()` (commit `e9f7972`, BUG-002 — raio do tiro pelo centro real da tela via `project_ray_origin`/`project_ray_normal`, por causa de `h_offset`/`v_offset`). Patch mínimo, sem refatoração. `_update_interactable()` no mesmo arquivo ainda usa o raio antigo (BUG-003 registrado, não alterado). Nenhuma alteração em `infected.gd`, `actor.gd`, `game_state.gd`, `door.gd`, `interactable.gd`, `game_ui.gd`, `minimap.gd` nem em `scenes/`.

## Próximos passos

1. Humano validar manualmente no Godot 4.8 gráfico o BUG-002: pegar a pistola no depósito, mirar (RMB) e atirar em infectado comum, stalker e brute; conferir hitmarker, redução de vida (44 por tiro), morte/animação `death`, tiros no cenário e que atirar sem arma/sem mira não dispara. Confirmar que o tiro acerta o retículo (à direita do personagem).
2. Humano enviar o texto exato dos "erros no console" do BUG-001 e os passos (execução ou editor); confrontar com o aviso de ANGLE do driver e, se houver erro do projeto, corrigir e confirmar console limpo no fluxo principal.
3. Avaliar/corrigir o BUG-003 (`_update_interactable`) junto com `godot-prototipo`, se o fluxo de interação pedir; validar seleção de portas/itens/documentos/atores/gerador.
4. Montar roteiro mínimo de regressão (manual ou `tests/`) e atualizar `docs/TESTE_MANUAL.md` se necessário; só então considerar o plano da frente concluído (BUG-001 e BUG-002 testados).

## Bloqueios e dependências

- Falta o log/mensagem exata do BUG-001 visto pelo humano (o `user://logs` não guarda o console do editor) e o teste manual no Godot 4.8 gráfico; sem isso o BUG-001 não sai de `em investigação` e o BUG-002 não é fechado como validado.
- O único aviso de console registrado no PC é ambiental (driver Intel HD 630 antigo → ANGLE), não é erro do projeto e não deve ser silenciado no código.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-correcao-bugs.md`](../../planos/em-execucao/2026-12-27-correcao-bugs.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Backlog:** [`docs/BUGS.md`](../../BUGS.md) · **Evidências:** [`docs/em-desenvolvimento/correcao-bugs/`](../../em-desenvolvimento/correcao-bugs/README.md)
- **Dono dos arquivos (avisar antes de patch grande):** `godot-prototipo` (gameplay, mundo, `game_state.gd`, `player.gd`, `infected.gd`, `actor.gd`), `ui` (`game_ui.gd`: HUD, menus, diálogos, prompts, minimapa, helpers/modais; `minimap.gd`; `scenes/ui/`), `interfaces-jogador` (inventário, diário, leitor de documentos e itens em `game_ui.gd`), `personagem-rigging` (rig e animações), `assets-procedurais` (assets do Asset Forge).
- **Regra de patch:** correção mínima e cirúrgica; um commit por bug com `fix(escopo): ...` e `BUG-XXX` no corpo; sem refatoração de carona, sem silenciar erros.
- **Godot:** `C:\Users\User\Downloads\Godot_v4.8-stable_win64.exe\Godot_v4.8-stable_win64_console.exe` (usado pela coordenação em modo headless; confirmar o executável gráfico na primeira sessão).

## Atualização de 2026-12-28

O BUG-003 recebeu correção de projeção do raio em `player.gd`. A importação e 90 frames headless passaram. Falta validar seleção e obstáculos em gameplay gráfico.

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/correcao-bugs.md) e [catálogo](../../../dead_caseConcepts/README.md). Use câmera/física, locomoção, interações, IA, extração e loop como roteiros de regressão da build padrão. Não aprovar uma correção só por semelhança visual. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.
