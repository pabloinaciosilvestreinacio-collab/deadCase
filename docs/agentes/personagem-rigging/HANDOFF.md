# Handoff — personagem-rigging

- **Papel:** importar os personagens para o Godot 4.8, montar/revisar rig humanoide e animações mais complexas e integrá-los ao jogador, NPCs e infectados.
- **Status:** ativo — entrega integrada em `main` em 2026-12-29; plano em `docs/planos/executados/`
- **Atualizado em:** 2026-12-29
- **Último harness/modelo:** OpenCode / DeepSeek V4.1 Flash
- **Worktree:** `.worktrees/personagem-rigging` · **Branch:** `frente/personagem-rigging`
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir sobretudo o bloco **geometria** (proporções, arquétipos e vestuário) e a época 2003.

## Estado atual

- Personagens 3D integrados e animados no protótipo (jogadora, NPCs e infectados), substituindo as malhas primitivas.
- **Jogadora:** policial feminina — corpo `Superhero_Female_FullBody`, textura `variants/body_police_f.png` (uniforme naval, gola alta, botas pretas), cabelo `Hair_Buns` tingido castanho escuro, equipamento `gear = "police"` (cinto de serviço, fivela, coldre à direita, porta-carregadores, bolsas, algemas, distintivo no peito direito, rádio com antena no peito esquerdo, patches de ombro). 15 clipes UAL (`idle`, `walk`, `run`, `crouch_walk`, `crouch_idle`, `aim`, `shoot`, `reload`, `jump`, `melee_1..3`, `dodge`, `death`, `hit`).
- **NPC `employee`:** homem barbudo (`Hair_SimpleParted` + `Hair_Beard`, tons grisalhos) com `variants/body_npc.png`; animações `idle`/`talk`. **`injured_survivor`:** mulher de camisola clara manchada (`body_survivor.png`, `Hair_Long`), deitada de costas na maca pelo próprio rig (`visual.position`/`rotation_degrees` em `actor.gd`; a antiga pose primitiva de 2026-12-28 foi substituída).
- **Infectados (`Infected.tscn`):** `archetype` exportado (`auto`/`police`/`patient`/`tactical`; `auto` segue `variant`: common→police, stalker→patient, brute→tactical). `police` = `body_infected_police.png` + `Hair_SimpleParted` + `gear = "police"`; `patient` = base feminina + `body_infected_patient_f.png` + `Hair_Long`; `tactical` = base masculina + `body_infected_tactical.png` + `Hair_Buzzed` + `gear = "tactical"` (colete com "POLICE" e ombreiras). Animações `idle`/`walk`/`attack`/`hit`/`death`. Vida/velocidade/dano continuam vindo de `variant`.
- `scenes/world/Cabana07.tscn` recebeu **apenas** duas propriedades `archetype`: `Infected_Trail = "tactical"` e `Infected_Infirmary = "patient"`.
- Validação (pós-merge com `origin/main` `a81309a`, commit `ebb50ea`): `--import`, `Main.tscn` headless `--quit-after 120` (exit 0; só o warning pré-existente de UID do glTF Poly Haven), `tests/pose_paciente.gd` (`resultado=true`) e `tests/integracao_cabana.gd` (31 verificações, 0 falhas). Renderizações em GL Compatibility (antes do merge) confirmaram elenco, close-ups, jogadora em terceira pessoa e infectado no mundo. Sem medição formal de FPS (malhas ~15–25k triângulos + 4–6 materiais por personagem; texturas 1K).
- **Integração em `main`:** fast-forward de `origin/main` para o commit de encerramento desta entrega em 2026-12-29, sob autorização explícita do humano (ver seção de exceção abaixo). Plano movido para `docs/planos/executados/2026-12-27-personagem-rigging.md`.

## Próximos passos

1. `godot-prototipo`: revisar `scripts/player.gd` (compartilhado) — mudanças restritas a rig/animações/arma (`PLAYER_CLIPS`, `WEAPON_ROOT`, `_build_animations`, `_animate_player`, `_fire` usando `project_ray_normal` do centro da tela) — e validar o bug de dano das armas em infectados junto com o novo rig.
2. Humano/QA: revisão visual presencial e medição de FPS no hardware real com o elenco novo na build padrão.
3. Avaliar em rodada futura, se o humano instalar Blender 4.2+, refinar malhas/equipamentos com a skill `blender-image-to-3d` a partir da imagem de referência da policial.
4. Opcional: adicionar mochila procedural à sobrevivente (arquétipo "sobrevivente com mochila" da bíblia) e mais variedade à horda.

## Bloqueios e dependências

- Nenhum bloqueio para a entrega atual.
- Blender 4.2+ não está instalado na máquina; a skill `blender-image-to-3d` não pôde ser executada (ver MEMORIAS.md).
- O bug de dano de arma em infectados segue com `godot-prototipo`/`correcao-bugs`.

## Contexto para retomar

- **Plano (concluído):** [`docs/planos/executados/2026-12-27-personagem-rigging.md`](../../planos/executados/2026-12-27-personagem-rigging.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Assets:** `assets/characters/{base,hair,animations,variants}/`; **cenas:** `scenes/characters/humanoid_{male,female}.tscn`, `scenes/player/Player.tscn`, `scenes/actors/{Actor,Infected}.tscn`.
- **Scripts da frente:** `scripts/character_model.gd`, `scripts/character_animations.gd`, `scripts/character_gear.gd`.
- **Gerador de texturas:** `docs/em-desenvolvimento/personagem-texturas/gerar_variantes.py` (+ máscaras `zonas_masculino.png` / `zonas_feminino.png`).
- **Testes/evidências:** `tests/pose_paciente.gd` (adaptado ao rig) e `tests/capturar_paciente.gd`; evidência pré-rig em `docs/evidencias/paciente-pose.png`.
- **Orientação do rig:** o wrapper `humanoid_*.tscn` deixa o personagem olhando para **+Z** no espaço do esqueleto; a frente do gear é **+Z** e a direita é **-X** (o `Player`/`Infected`/`Actor` cuidam da rotação em relação ao corpo).
- **Contrato do jogador em `player.gd`:** `$Visual`, `$AnimationPlayer`, arma em `Visual/Model/Body/Armature/Skeleton3D/HandR/Weapon` (`MuzzleFlash`, `MuzzleLight`).
- **Escopo compartilhado:** `player.gd` também é editado por `godot-prototipo`; não editar UI, `game_state.gd`, `minimap.gd` ou cenas de mundo (exceção já registrada: 2 `archetype` em `Cabana07.tscn`).

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/personagem-rigging.md) e [catálogo](../../../dead_caseConcepts/README.md). Use as pranchas 03/05/32/17 primeiro como referências de movimento, transição e contato. Só depois, no marco de arte, trate as pranchas de anatomia/roupa/LOD e escolha de variante feminina. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.

## Exceção autorizada pelo humano — 29/12/2026

O humano autorizou explicitamente, nesta sessão, usar os modelos Quaternius já entregues e integrar a remodelagem dos personagens na `main` atual, como exceção à pausa de produção do `origin/main` (a81309a). Registro obrigatório: decisão humana direta no chat ("você pode trabalhar lá com esses modelos que já me deu, pois esses estão melhores; quero a remodelagem dos personagens lá"); runtime supervisionado Sol/Luna não se aplica a esta exceção pontual. Nenhuma outra frente ou prioridade foi alterada.
