# Personagem principal — importação, rigging e animações

- **Status:** em execução
- **Dono:** `personagem-rigging`
- **Branch:** `frente/personagem-rigging` · **Worktree:** `.worktrees/personagem-rigging`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-28
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/personagem-rigging/HANDOFF.md), [`docs/ASSET_CREDITS.md`](../../ASSET_CREDITS.md)
- **Bíblia de referências (leitura obrigatória):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir **geometria** (proporções, arquétipos, vestuário) e época 2003.

## Objetivo

Substituir o personagem primitivo do jogador por um personagem 3D com rig humanoide e animações mais complexas, integrado ao protótipo Godot 4.8 sem quebrar movimento, câmera, arma ou combate. NPCs e infectados só entram se o escopo for confirmado com o humano.

## Contexto inicial

- O jogador atual é primitivo (30 malhas em `scenes/player/Player.tscn`) e usa animações procedurais montadas em `scripts/player.gd` (`_build_animations()` e sobreposições em `_animate_player()`).
- Contrato de nós lido por `scripts/player.gd`: `Visual`, `Visual/Head`, `Visual/LeftArm`, `Visual/RightArm`, `Visual/LeftLeg`, `Visual/RightLeg`, `Visual/RightArm/Weapon` (com `MuzzleFlash` e `MuzzleLight`) e `AnimationPlayer`. Câmera, colisão e luz não fazem parte do `Visual`.
- Para referência futura, `infected.gd` usa `Visual`, `Visual/Head`, braços/pernas, `Torso`, `Head/EyeLeft`, `Head/EyeRight`, `AlertLabel` e `AnimationPlayer`; `actor.gd` usa `Visual/Body`, `Visual/Vest`, `Head`, braços e pernas. Não são o alvo inicial deste plano.
- Há packs locais em `C:\Users\User\Downloads` (Universal Base Characters; Universal Animation Library 1 e 2), mas eles não estão no repositório e a fonte/versão oficial ainda não foi confirmada. Confirmar com o humano antes de importar.
- Nenhum arquivo de personagem foi alterado ainda.

## Passos

- [ ] Confirmar com o humano o personagem/estilo, o arquivo fonte e a licença; registrar em `docs/ASSET_CREDITS.md`.
- [ ] Importar o modelo em formato adequado ao Godot 4.8 (preferência glTF/GLB), com pivô nos pés, frente em `-Z`, altura compatível com a cápsula (~1,85 m) e texturas em resolução moderada (1K por padrão).
- [ ] Montar/revisar o rig humanoide e o esqueleto; manter o contrato de nós acima ou documentar e aplicar o mapeamento novo nos scripts.
- [ ] Posicionar a arma na mão/braço direito e conferir alinhamento com o muzzle flash, a luz do disparo e a mira em terceira pessoa.
- [ ] Substituir as animações procedurais por uma biblioteca de animações mais rica: idle, walk, run, crouch_walk, melee 1–3, dodge, morte, mira/disparo/recarga e reações de dano (conforme aplicável).
- [ ] Desligar ou remover as trilhas procedurais substituídas para não disputar com a animação importada.
- [ ] Validar em jogo: andar, correr, agachar, pular, mirar, atirar, recarregar, corpo a corpo, esquiva, cura, morte e console limpo no Godot 4.8.
- [ ] Medir o impacto de performance do novo modelo/rig e registrar no histórico; entregar na branch com evidências (prints/descrição dos testes).

## Escopo e limites

- A frente é dona dos novos assets de personagem, da cena do jogador (`scenes/player/Player.tscn`) e dos recursos de rig/animação.
- Alterações em `scripts/player.gd`, `scripts/infected.gd` e `scripts/actor.gd` ficam restritas ao necessário para encaixar rig/animação; não mudar regras de dano, IA, input ou câmera sem alinhar com `godot-prototipo`.
- Não editar `scripts/game_ui.gd`, `scripts/minimap.gd`, `scripts/game_state.gd` nem cenas de mundo.
- Trabalhar na branch `frente/personagem-rigging`, com push ao final para integração da `coordenacao`.

## Critério de conclusão

- [ ] Personagem 3D importado, rigado e visível no lugar do primitivo.
- [ ] Animações principais funcionando em jogo e sem conflito com o sistema procedural antigo.
- [ ] Arma alinhada e combate validado (incluindo dano em infectados, em conjunto com `godot-prototipo`).
- [ ] Sem erros novos no console; impacto de performance registrado.
- [ ] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados; commits na branch e push feitos.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">

## Atualização de 2026-12-28

- Pose do paciente ajustada na borda da maca com joelhos articulados. Teste geométrico em `tests/pose_paciente.gd` passou no Godot 4.8.
- Execução gráfica de 180 frames sem erros de script. A inspeção visual e a substituição dos modelos continuam pendentes.

### Revisão em nuvem de 28/12/2026

- [x] Produzir primeira versão de patrulha na branch isolada, testar a missão e comparar as três vistas no [relatório](../../REVISAO_PATRULHA.md).
- [ ] Refinar rosto, mãos, materiais e contato do equipamento em movimento antes de replicar a outros personagens.
