# Handoff — godot-prototipo

- **Papel:** dono do protótipo Godot: render mais leve, mundo visualmente menos quadrado e integração de assets/rigging no jogo. Bugs e erros do jogo existente são da frente [`correcao-bugs`](../correcao-bugs/HANDOFF.md).
- **Status:** ativo (aguardando abertura do chat)
- **Atualizado em:** 2026-12-27
- **Último harness/modelo:** — (a definir)
- **Worktree:** `.worktrees/godot-prototipo` · **Branch:** `frente/godot-prototipo`

## Estado atual

- Baseline do protótipo (`f144b2b`) intacto; nenhuma alteração aplicada.
- Em 2026-12-27 os P0 de console limpo (BUG-001) e dano de arma em infectados (BUG-002) passaram para a frente `correcao-bugs`; o backlog fica em [`docs/BUGS.md`](../../BUGS.md).
- Checagem da coordenação em cópia temporária: importação no editor headless + 90 frames sem erros no console; não cobre o modo gráfico nem gameplay.
- Leitura inicial: `scripts/player.gd` (movimento, câmera TPS, arma, melee, animações procedurais), `scripts/infected.gd` (IA, variantes, vida, animações procedurais), `scripts/game_ui.gd` (UI construída por código), cena principal `scenes/Main.tscn` → `scenes/world/Cabana07.tscn`.
- `README.md` original ainda diz que o projeto não foi aberto no Godot; não confie nessa nota para o estado atual.

## Próximos passos

1. Abrir a worktree `.worktrees/godot-prototipo`, ler o plano e rodar o projeto no Godot 4.8 gráfico para registrar o baseline de performance (cena inicial e combate).
2. Atacar os maiores custos de render e registrar o ganho antes/depois.
3. Melhorar o visual do mundo (substituir primitivos por modelos 3D, iluminação, composição) e integrar o personagem riggado entregue por `personagem-rigging` e os lotes de `assets-procedurais`.
4. Atualizar plano, histórico, memórias e handoff; commitar na branch e fazer push.

## Bloqueios e dependências

- Modelo/rig do personagem e assets procedurais ainda não entregues; o baseline de performance e as melhorias de mundo não dependem deles.
- Bugs/erros do jogo existente: registrar em `docs/BUGS.md` e avisar `correcao-bugs`; regressões introduzidas por esta frente são corrigidas aqui.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Bugs e erros:** backlog único em [`docs/BUGS.md`](../../BUGS.md), dono `correcao-bugs`; pistas do BUG-002 (dano de arma em infectados) estão na entrada do bug. Não corrigir bug do jogo existente por conta própria sem combinar: registrar/avisar `correcao-bugs`.
- **Contrato com outras frentes:** não editar `scripts/game_ui.gd`, `scripts/minimap.gd` e `scenes/ui/` (frentes `ui` e `interfaces-jogador`); mudanças em `player.gd`/`infected.gd`/`actor.gd` para rigging são compartilhadas com `personagem-rigging`; patches de `correcao-bugs` nesses arquivos chegam com aviso no handoff.
