# Histórico — correcao-bugs

## 2026-12-27 — Papel criado e backlog inicial de bugs registrado pela coordenação

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash); a frente ainda não abriu sessão própria
- **Plano:** [`2026-12-27-correcao-bugs.md`](../../planos/em-execucao/2026-12-27-correcao-bugs.md)
- **O que foi feito:** criados a frente `correcao-bugs`, o backlog [`docs/BUGS.md`](../../BUGS.md) e a pasta de evidências `docs/em-desenvolvimento/correcao-bugs/`; registrados os P0 BUG-001 (erros no console no modo gráfico) e BUG-002 (infectado não recebe dano de arma), transferidos do plano do `godot-prototipo`; criadas branch `frente/correcao-bugs` e worktree `.worktrees/correcao-bugs`.
- **Resultado:** frente de correção de bugs documentada e pronta para chat próprio; nenhum código do jogo alterado e nenhum bug corrigido ainda.
- **Commits:** `docs(agentes): criar frente de correção de bugs e registro de erros`
- **Próximo passo:** primeira sessão capturar o log gráfico (BUG-001) e reproduzir o dano de arma em infectados (BUG-002).

## 2026-12-27 — Diagnóstico do BUG-002 (corrigido por leitura), evidências do BUG-001 e registro do BUG-003

- **Harness/modelo:** subagente de `correcao-bugs` (OpenCode / DeepSeek V4.1 Flash)
- **Plano:** [`2026-12-27-correcao-bugs.md`](../../planos/em-execucao/2026-12-27-correcao-bugs.md)
- **O que foi feito (só leitura de código e dos logs já existentes no disco; Godot não executado e nenhum teste rodado, a pedido do humano):**
  - **BUG-002 (corrigido):** causa raiz em `scripts/player.gd::_fire()` — o raio saía de `camera.global_position` em `-camera.global_transform.basis.z`, mas a câmera fica sobre o ombro via `camera.h_offset` (~0,64 normal / ~0,80 mirando) e `camera.v_offset` (~0,16 / ~0,14). No Godot 4 os offsets deslocam o transform ajustado/frustum da câmera (`Camera3D::_get_adjusted_camera_transform`) sem mover o transform do nó, então o raio ficava paralelo à mira e deslocado ~0,80 m à esquerda e ~0,14 m abaixo, passando ao lado da cápsula do infectado. Patch mínimo em `_fire()`: origem e direção do centro da tela via `camera.project_ray_origin()`/`project_ray_normal(get_viewport().get_visible_rect().size * 0.5)`; mantidos alcance 70 m, máscara 1, `collide_with_areas = false`, exclusão do jogador e o fluxo `take_damage()` + hitmarker. O caminho de dano em `infected.gd` foi conferido e está íntegro.
  - **BUG-001 (em investigação):** logs gráficos existentes em `%APPDATA%\Godot\app_userdata\Dead Case - Operacao Cabana 07\logs\` (16:39–16:54) e na pasta com acento (13:26–13:29) não têm nenhum `ERROR:`; só o aviso de engine sobre driver OpenGL 3.3 antigo (Intel HD Graphics 630) trocando para ANGLE. Logs com `ERROR: Node not found: "Body"` (`door.gd:15/16`) são do protótipo antigo `Dead_Case_Prototype_0_1` (26–27/12) e não se aplicam ao `door.gd`/`Door.tscn` atuais. Revisão estática de scripts, cenas, `project.godot` e `.import` não achou causa confirmável no projeto; hipóteses registradas em `docs/BUGS.md` e evidência em `docs/em-desenvolvimento/correcao-bugs/BUG-001-logs-2026-12-27.md`.
  - **BUG-003 (novo, P2, aberto):** `player.gd::_update_interactable()` tem o mesmo desalinhamento de raio por `h_offset`/`v_offset`; na prática é contornado pelo fallback de proximidade por grupo. Não corrigido nesta sessão.
- **Resultado:** BUG-002 corrigido por leitura (teste manual pendente no Godot 4.8 gráfico); BUG-001 segue em investigação aguardando o texto exato do erro pelo humano; BUG-003 registrado. Nenhum teste executado.
- **Commits:** `e9f7972` — `fix(combate): alinhar raio do disparo à mira sobre o ombro`; `docs(bugs): registrar correção do BUG-002, evidência do BUG-001 e BUG-003`
- **Próximo passo:** humano validar o BUG-002 no Godot 4.8 gráfico (infectados comum/stalker/brute; hitmarker/vida/morte; tiros no cenário) e enviar o log/mensagem exata do BUG-001 (ou confirmar que é só o aviso de ANGLE do driver).

## 2026-12-28 — BUG-003

- **Bíblia consultada:** iconografia e ambiência.
- Corrigida a projeção do raio de interação em `player.gd`. O fallback existente foi preservado.
- Godot 4.8 importou o projeto e executou 90 frames headless sem erros de parser. Seleção de portas, documentos e atores em gameplay permanece pendente.
- **Commit:** fix(interacao): alinhar seleção ao centro da tela.
