# Correção de bugs — diagnóstico, correção e registro de erros

- **Status:** em execução
- **Dono:** `correcao-bugs`
- **Branch:** `frente/correcao-bugs` · **Worktree:** `.worktrees/correcao-bugs`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-28
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/correcao-bugs/HANDOFF.md), [`docs/BUGS.md`](../../BUGS.md), [`docs/em-desenvolvimento/correcao-bugs/`](../../em-desenvolvimento/correcao-bugs/README.md), [`docs/TESTE_MANUAL.md`](../../TESTE_MANUAL.md)
- **Bíblia de referências (leitura obrigatória):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — ao corrigir algo visível, conferir se o resultado não contraria a direção visual nem a época 2003.

## Objetivo

Centralizar o diagnóstico e a correção de bugs e erros do protótipo — console do Godot, gameplay, combate, UI, personagem e cenas — com causa raiz registrada, correção mínima, teste de regressão e backlog único em [`docs/BUGS.md`](../../BUGS.md).

## Contexto inicial (2026-12-27)

- Baseline do protótipo no commit `f144b2b`; nenhuma correção de código foi aplicada ainda.
- Godot **4.8 stable**, GL Compatibility, cena principal `scenes/Main.tscn`.
- A coordenação rodou importação no editor headless + 90 frames em cópia temporária sem erros no console. Isso **não** cobre execução gráfica nem gameplay manual.
- Dois bugs P0 estão abertos no registro, ambos vindos de relato verbal do humano e ainda sem log/passos completos:
  - **BUG-001** — erros no console no uso gráfico do Godot 4.8.
  - **BUG-002** — infectado não recebe dano de arma.
- Esses dois P0 saíram do plano do `godot-prototipo` (que segue com render, mundo e integração) e passam a ser desta frente.

## Fluxo de trabalho desta frente

1. **Receber/reportar:** todo bug entra em `docs/BUGS.md` com ID (`BUG-XXX`), status, prioridade, passos e evidência. Origem comum: humano, `HANDOFF.md` de outra frente, `docs/TESTE_MANUAL.md` ou achado durante os testes.
2. **Reproduzir:** confirmar passos em `.worktrees/correcao-bugs` (Godot 4.8 gráfico e/ou headless); salvar log/print em `docs/em-desenvolvimento/correcao-bugs/`. Se não reproduzir, registrar status `não reproduzido` com o que foi tentado.
3. **Isolar a causa raiz:** descrever em uma ou duas frases antes de editar; se a hipótese cair, registrar no histórico.
4. **Corrigir:** patch mínimo e focado no bug; sem refatoração de carona, sem silenciar erros. Um commit por bug (ou por causa raiz), com `fix(escopo): ...` e referência ao `BUG-XXX` no corpo.
5. **Testar:** repetir os passos originais, testar o fluxo vizinho e, quando viável, adicionar teste headless em `tests/` (fora de `docs/`). Atualizar `docs/TESTE_MANUAL.md` se o roteiro mudar.
6. **Encerrar:** atualizar `docs/BUGS.md` (status, causa, correção, teste, commit), `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md`; commitar na branch `frente/correcao-bugs` e fazer push para integração da `coordenacao`.

## Passos

**Progresso (2026-12-27, subagente de `correcao-bugs`, só leitura de código/logs; Godot não executado):** BUG-002 corrigido por leitura (`e9f7972`) com teste manual pendente; BUG-001 em investigação — logs gráficos do PC só mostram o aviso ambiental de ANGLE (driver Intel HD 630), nenhum erro do projeto confirmado; BUG-003 (P2, raio de `_update_interactable()`) registrado. Os itens abaixo seguem abertos até o teste manual no Godot 4.8 gráfico e o log exato do BUG-001.

### P0 — Console limpo (BUG-001)

- [ ] Abrir o projeto no Godot 4.8 (GL Compatibility), rodar `scenes/Main.tscn` e capturar o log completo dos erros (editor, importação e execução gráfica), com passos de reprodução.
- [ ] Separar erros por causa raiz (shader, cena, script, asset, engine/driver) e atualizar BUG-001 com a evidência.
- [ ] Corrigir cada causa e confirmar console limpo no fluxo principal, com evidência antes/depois.

### P0 — Dano de arma em infectados (BUG-002)

- [ ] Reproduzir com passos claros e registrar vida/hitmarker/estado do infectado antes e depois do disparo.
- [ ] Investigar `scripts/player.gd::_fire()` → raycast (máscara 1) → `scripts/infected.gd::take_damage()`, incluindo arma equipada (`GameState.has_weapon`), estado `aiming`, origem/direção do raio × mira da câmera (`h_offset`/`v_offset`), obstáculos/colisões antes do alvo, camadas e estado de morte; comparar com o corpo a corpo (`apply_melee_hit`).
- [ ] Corrigir a causa raiz e validar em todos os tipos de infectado presentes no mapa.

### P1 — Backlog e prevenção de regressões

- [ ] Manter `docs/BUGS.md` atualizado (nenhum P0/P1 sem dono, passos e status).
- [ ] Montar um roteiro mínimo de regressão (manual ou headless em `tests/`) para os bugs corrigidos.
- [ ] Acompanhar as entregas das outras frentes (`godot-prototipo`, `personagem-rigging`, `ui`, `interfaces-jogador`) e caçar regressões introduzidas por elas quando reportado ou ao revisar integrações.
- [ ] Ao corrigir bug em arquivo de outra frente, avisar no `HANDOFF.md` da frente dona e no handoff da `coordenacao`.

## Escopo e limites

- **Dono de:** `docs/BUGS.md`, artefatos em `docs/em-desenvolvimento/correcao-bugs/` e correções de bugs/erros em scripts e cenas do jogo, em caráter de patch mínimo.
- **Não é dono de:** features novas, otimização de render, redesign visual, UI nova, rigging/animações novas ou integração de assets — isso pertence às frentes `godot-prototipo`, `ui`, `interfaces-jogador`, `personagem-rigging` e `assets-procedurais`.
- **Arquivos compartilhados:** como esta frente pode tocar qualquer script, cada correção deve ser pequena e cirúrgica, com aviso à frente dona (ver escopos nos planos ativos) e à `coordenacao`. Se a solução exigir mudança estrutural, entregar diagnóstico + patch sugerido no `HANDOFF.md` da frente dona em vez de reescrever o bloco.
- **Regras de jogo:** só alterar `scripts/game_state.gd` se a causa raiz do bug estiver nele e com patch mínimo; avisar `godot-prototipo` e `interfaces-jogador` se o comportamento visível mudar.
- **Regressão introduzida por outra frente:** o bug é da frente que o introduziu; a `correcao-bugs` registra, ajuda no diagnóstico e cobra a correção, ou corrige se a frente dona pedir.
- Não commitar `.godot/`, builds, logs gigantes ou segredos; trabalhar na branch `frente/correcao-bugs`, com push ao final para integração da `coordenacao`.

## Critério de conclusão

- [ ] BUG-001 e BUG-002 corrigidos, testados e documentados em `docs/BUGS.md`.
- [ ] Nenhum P0/P1 aberto sem dono, passos de reprodução e status no registro.
- [ ] Roteiro mínimo de regressão disponível (manual ou `tests/`) e `docs/TESTE_MANUAL.md` atualizado onde couber.
- [ ] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados; commits na branch e push feitos.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">

## Atualização de 2026-12-28

BUG-003 corrigido por leitura com projeção pelo centro da tela. Importação e execução headless passaram. Validação manual de interação permanece pendente.
