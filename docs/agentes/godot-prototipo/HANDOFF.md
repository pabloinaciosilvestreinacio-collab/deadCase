# Handoff — godot-prototipo

- **Papel:** dono do protótipo Godot: console limpo, combate confiável, render mais leve, mundo visualmente menos quadrado e integração de assets/rigging no jogo.
- **Status:** ativo (aguardando abertura do chat)
- **Atualizado em:** 2026-12-27
- **Último harness/modelo:** — (a definir)
- **Worktree:** `.worktrees/godot-prototipo` · **Branch:** `frente/godot-prototipo`

## Estado atual

- Baseline do protótipo (`f144b2b`) intacto; nenhuma correção aplicada.
- Checagem da coordenação em cópia temporária: importação no editor headless + 90 frames sem erros no console. Os erros relatados no Godot gráfico ainda não foram reproduzidos.
- Leitura inicial: `scripts/player.gd` (movimento, câmera TPS, arma, melee, animações procedurais), `scripts/infected.gd` (IA, variantes, vida, animações procedurais), `scripts/game_ui.gd` (UI construída por código), cena principal `scenes/Main.tscn` → `scenes/world/Cabana07.tscn`.
- `README.md` original ainda diz que o projeto não foi aberto no Godot; não confie nessa nota para o estado atual.

## Próximos passos

1. Abrir a worktree `.worktrees/godot-prototipo`, ler o plano e rodar o projeto no Godot 4.8 gráfico para capturar o log completo dos erros de console.
2. Reproduzir e corrigir o P0 de dano de arma em infectados, registrando passos, causa raiz e teste.
3. Registrar baseline de performance e atacar os maiores custos de render.
4. Alinhar com `personagem-rigging` o encaixe do novo personagem/rig/animações e com `assets-procedurais` a integração dos lotes.
5. Atualizar plano, histórico, memórias e handoff; commitar na branch e fazer push.

## Bloqueios e dependências

- Log completo dos erros de console no Godot 4.8 gráfico ainda não fornecido; reproduzir localmente primeiro.
- Modelo/rig do personagem e assets procedurais ainda não entregues; P0 e baseline de performance não dependem deles.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Pistas iniciais (validar, não são causa confirmada):** disparo em `scripts/player.gd::_fire()` (linha ~648) lança raio de `camera.global_position` com máscara de colisão 1 e chama `take_damage()` no alvo/ancestral; `scripts/infected.gd::take_damage()` (linha ~337) é quem aplica dano de arma. A câmera usa `h_offset`/`v_offset` para o ombro e o SpringArm tem colisão; conferir se o raio sai alinhado com a mira, se algo bloqueia antes do infectado e se a arma está de fato equipada.
- **Contrato com outras frentes:** não editar `scripts/game_ui.gd`, `scripts/minimap.gd` e `scenes/ui/` (frente `ui`); mudanças em `player.gd`/`infected.gd`/`actor.gd` para rigging são compartilhadas com `personagem-rigging`.
