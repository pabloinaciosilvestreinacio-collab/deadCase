# Handoff — personagem-rigging

- **Papel:** importar o personagem principal para o Godot 4.8, montar/revisar rig humanoide e animações mais complexas e integrá-los ao jogador do protótipo.
- **Status:** ativo (aguardando abertura do chat)
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** — (a definir)
- **Worktree:** `.worktrees/personagem-rigging` · **Branch:** `frente/personagem-rigging`
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir sobretudo o bloco **geometria** (proporções, arquétipos e vestuário) e a época 2003.

## Estado atual

- Nada foi importado ou alterado ainda. O jogador continua com 30 malhas primitivas em `scenes/player/Player.tscn`.
- As animações atuais são procedurais, criadas em `scripts/player.gd`: `_build_animations()` monta `idle`, `walk`, `run`, `crouch_walk`, `death`, `melee_1`, `melee_2`, `melee_3` e `dodge`; `_animate_player()` aplica sobreposições de mira, recarga, agachamento e reação.
- Há packs locais em `C:\Users\User\Downloads` (`Universal Base Characters`, `Universal Animation Library[Standard]`, `Universal Animation Library 2[Standard]`), mas eles **não** estão no repositório e a fonte/versão oficial não foi confirmada. Confirmar com o humano antes de importar.
- Escopo inicial: personagem do jogador. NPCs (`Actor.tscn`) e infectados (`Infected.tscn`) só entram se o humano confirmar.

## Próximos passos

1. Confirmar com o humano o personagem/estilo, o arquivo fonte e a licença; registrar em `docs/ASSET_CREDITS.md`.
2. Importar o modelo mantendo escala compatível com a cápsula (~1,85 m), pivô nos pés, frente em `-Z` e texturas moderadas (1K por padrão).
3. Montar/revisar o rig e o esqueleto, preservando os caminhos de nós usados por `player.gd` ou documentando o remapeamento.
4. Ajustar a arma em `Visual/RightArm/Weapon` (e `MuzzleFlash`/`MuzzleLight`) e trocar as animações procedurais por animações mais ricas, sem deixar os dois sistemas brigando.
5. Validar em jogo (andar, correr, agachar, pular, mirar, atirar, recarregar, melee, esquiva, cura e morte), medir impacto de performance e registrar evidências.
6. Atualizar plano, histórico, memórias e handoff; commitar na branch e fazer push.

## Bloqueios e dependências

- Falta confirmar com o humano qual asset de personagem usar e se NPCs/infectados entram nesta frente.
- O bug de dano de arma em infectados está sendo investigado por `godot-prototipo`; o teste de combate com a arma no novo rig depende desse alinhamento.
- O resultado visual final também depende dos assets procedurais do Asset Forge, se forem usados no personagem.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-personagem-rigging.md`](../../planos/em-execucao/2026-12-27-personagem-rigging.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Contrato de nós do jogador em `scripts/player.gd`:** `$Visual`, `$Visual/Head`, `$Visual/LeftArm`, `$Visual/RightArm`, `$Visual/LeftLeg`, `$Visual/RightLeg`, `$Visual/RightArm/Weapon`, `$Visual/RightArm/Weapon/MuzzleFlash`, `$Visual/RightArm/Weapon/MuzzleLight` e `$AnimationPlayer`.
- **Referência para o futuro (NPCs/infectados):** `infected.gd` usa `Visual/Torso`, `Visual/Head/EyeLeft`, `Visual/Head/EyeRight` nas variantes e `visual.scale` para porte; `actor.gd` usa `Visual/Body`, `Visual/Vest`, `Head`, braços e pernas. Não alterar sem necessidade.
- **Escopo compartilhado:** `player.gd` também é editado por `godot-prototipo`; mexer só no necessário para rig/animação e avisar no handoff. Não editar UI, `game_state.gd` ou cenas de mundo.

## Atualização de 2026-12-28

A pose sentada do paciente foi ajustada em `Actor.tscn` e `actor.gd`. O teste geométrico está em `tests/pose_paciente.gd`. A execução gráfica abriu com ANGLE, sem inspeção manual da pose. A substituição dos modelos e a integração de animações continuam pendentes.

Próximo passo da frente é verificar a origem e licença dos modelos e bibliotecas locais e testar a compatibilidade dos esqueletos em cópia isolada antes de integrar.

## Evidência gráfica de 2026-12-28

A pose foi inspecionada na [captura da enfermaria](../../evidencias/paciente-pose.png). O personagem ainda usa geometria primitiva. A substituição do modelo continua pendente.

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/personagem-rigging.md) e [catálogo](../../../dead_caseConcepts/README.md). Use as pranchas 03/05/32/17 primeiro como referências de movimento, transição e contato. Só depois, no marco de arte, trate as pranchas de anatomia/roupa/LOD e escolha de variante feminina. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.
