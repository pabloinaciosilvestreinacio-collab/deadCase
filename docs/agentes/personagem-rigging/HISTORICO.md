# Histórico — personagem-rigging

## 2026-12-27 — Papel criado e contrato de personagem mapeado pela coordenação

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash); a frente ainda não abriu sessão própria
- **Plano:** [`2026-12-27-personagem-rigging.md`](../../planos/executados/2026-12-27-personagem-rigging.md)
- **O que foi feito:** lidos `scripts/player.gd`, `scripts/infected.gd`, `scripts/actor.gd`, `scenes/player/Player.tscn` e cenas de atores; mapeados os caminhos de nós e as animações procedurais existentes; importado o baseline (`f144b2b`).
- **Resultado:** contrato de integração documentado; nenhum asset importado ou código alterado.
- **Commits:** `f144b2b` — feat(prototipo): importar baseline do protótipo Godot 4.8
- **Próximo passo:** primeira sessão confirmar o personagem/arquivo fonte com o humano e iniciar a importação.

## 2026-12-28 — Correção da pose do paciente (pré-rig, superada em 2026-12-29)

- **Harness/modelo:** Codex.
- **Bíblia consultada:** geometria, vestuário e época 2003.
- **Entrega:** posicionamento do quadril na borda da maca e articulação dos joelhos em `Actor.tscn` e `actor.gd` (geometria primitiva). A pose anterior deslocava e inclinava todo o corpo.
- **Validação:** Godot 4.8 importou e executou 90 frames headless; execução gráfica por 180 frames com ANGLE sem erros de script; `tests/pose_paciente.gd` confirmou quadril a 0,82 m e pés fora da maca.
- **Evidência:** [`docs/evidencias/paciente-pose.png`](../../evidencias/paciente-pose.png) (captura da enfermaria com a geometria primitiva; script `tests/capturar_paciente.gd`).
- **Commit:** `b948462` fix(personagem): apoiar paciente na borda da maca; `10f0186` fix(personagem): ajustar faixa do paciente e registrar captura.
- **Nota:** em 2026-12-29 o `Actor.tscn`/`actor.gd` foram substituídos pelo rig Quaternius; a sobrevivente ferida agora fica deitada na maca pelo `Visual` do rig (`visual.position`/`rotation_degrees` em `actor.gd`) e o teste `tests/pose_paciente.gd` foi adaptado para validar o rig.

## 2026-12-29 — Elenco 3D animado integrado (jogadora policial, NPCs e infectados)

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Plano:** [`2026-12-27-personagem-rigging.md`](../../planos/executados/2026-12-27-personagem-rigging.md)
- **Bíblia de referências:** consultada (`docs/BIBLIA_REFERENCIAS.md` + prancha `docs/referencias/biblia-de-referencias-preview.jpg`); bloco conferido: **Geometria (personagens)** — sobrevivente feminina, homem mais velho barbudo, sobrevivente tático, policial infectado, infectado de colete "POLICE", paciente de roupa clara — e **Época 2003** para o vestuário/equipamento.
- **Referências, agentes e skills:** usados a bíblia, o histórico/memórias do agente `personagem-rigging` e a imagem de referência da policial fornecida pelo humano; a skill `blender-image-to-3d` foi carregada, mas o Blender 4.2+ não está instalado na máquina, então a modelagem 3D foi feita pela pipeline procedural do repositório (texturas de variante por zonas de UV + equipamentos `CharacterGear` em código) sobre os rigs Quaternius CC0.
- **O que foi feito:**
  - Packs Quaternius CC0 (`Universal Base Characters`, `Hair_*`, `UAL1/UAL2` Standard) copiados para `assets/characters/` e créditos registrados em `docs/ASSET_CREDITS.md`.
  - Texturas procedurais das variantes (`body_police_f`, `body_npc`, `body_survivor`, `body_infected_police`, `body_infected_patient_f`, `body_infected_tactical`, normais/roughness) com `docs/em-desenvolvimento/personagem-texturas/gerar_variantes.py`.
  - `scripts/character_model.gd` (textura, cabelo, barba, gear, configurar variante), `scripts/character_animations.gd` (biblioteca UAL remapeada) e `scripts/character_gear.gd` (cinto, coldre, bolsas, algemas, distintivo, rádio, patches, colete "POLICE" e ombreiras).
  - `Player.tscn` com policial feminina (coque, uniforme naval, gear police) e 15 clipes; `Actor.tscn` com NPC barbudo e sobrevivente de camisola manchada; `Infected.tscn` com `archetype` (`auto/police/patient/tactical`) e `Cabana07.tscn` com `archetype` em `Infected_Trail` (tactical) e `Infected_Infirmary` (patient).
  - Preparada a sobrevivente ferida deitada na maca pelo rig (`visual.position = (-0.88, 0.90, 0)` e `rotation_degrees = (90, 90, 0)` em `actor.gd`) e adaptado `tests/pose_paciente.gd` para validar o rig no lugar da pose primitiva.
  - Corrigida a orientação do gear: no wrapper o personagem olha para +Z no espaço do esqueleto, então frente/trás do cinto, rádio, distintivo, coldre e rótulo "POLICE" foram espelhados para +Z; o teste em T-pose confirmou o texto legível no peito.
- **Resultado:** elenco 3D animado em jogo; `Main.tscn` headless (`--quit-after 120`) sem erros/warnings; verificação de clipes do jogador, variantes de infectados (dano/morte) e atores OK; renderizações em GL Compatibility aprovadas visualmente (elenco, close-ups, TPS da jogadora, infectado no mundo).
- **Commits:** `6be0f0b` (assets Quaternius + texturas procedurais), `4002e84` (modelo/animações/gear + wrappers), `7e68683` (cenas/scripts + `Cabana07.tscn`), commit de docs desta entrega; branch `frente/personagem-rigging` com push.
- **Próximo passo:** `coordenacao` integrar em `main`; `godot-prototipo` revisar `scripts/player.gd` (compartilhado) e o dano de arma em infectados; opcionalmente instalar Blender para refinar com `blender-image-to-3d`.

## 2026-12-29 — Integração na `main` atual (`a81309a`) autorizada pelo humano

- **Harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Bíblia de referências:** consultada de novo (`docs/BIBLIA_REFERENCIAS.md` + prancha); blocos conferidos: **Geometria (personagens)** e **Época 2003** do vestuário/equipamento.
- **Decisão humana:** o humano pediu explicitamente para trabalhar com os modelos Quaternius já entregues ("esses estão melhores") e fazer a remodelagem dos personagens na `main` atual, autorizando exceção pontual à pausa de produção do `origin/main` (`a81309a`). Sem runtime supervisionado Sol/Luna nesta exceção; nenhuma outra frente/prioridade alterada.
- **O que foi feito:** merge de `origin/main` (`a81309a`) em `frente/personagem-rigging` (`ebb50ea`), com conflito resolvido apenas em `HANDOFF.md`; incorporados os 41 commits (regras, conceitos, prioridades, contrato, testes de integração), preservando as mudanças de rig em `player.gd`, `actor.gd`, `infected.gd`, `Cabana07.tscn` (2 `archetype`) e o teste de pose do rig.
- **Validação pós-merge:** `--import`; `Main.tscn` headless `--quit-after 120` (exit 0, só warning pré-existente de UID do glTF Poly Haven); `tests/pose_paciente.gd` (`resultado=true`); `tests/integracao_cabana.gd` (31 verificações, 0 falhas, incluindo agachamento, câmera em mira, ruído/rádio, portas, conversa, documentos, resgate, decisão do sobrevivente, gerador, extração e reinício). `.import` alterados pelo import foram restaurados.
- **Integração:** `frente/personagem-rigging` e `main` atualizados por fast-forward a partir de `a81309a`; plano movido para `docs/planos/executados/2026-12-27-personagem-rigging.md` com Resultado; matriz e índice de agentes atualizados.
- **Commits:** `ebb50ea` (merge `origin/main`), commit de encerramento/documentação desta integração e push para `origin/frente/personagem-rigging` e `origin/main`.
- **Próximo passo:** revisão visual presencial humana e medição de FPS no hardware real; `godot-prototipo` revisar `player.gd` e o dano de arma em infectados; opcionalmente Blender para refinar malhas/gear.
