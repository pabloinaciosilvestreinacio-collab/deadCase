# Fase 1 — Protótipo jogável da Operação Cabana 07

- **Status:** em execução
- **Dono:** `coordenacao`
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-27
- **Artefatos relacionados:** planos das frentes abaixo e [`docs/agentes/README.md`](../../agentes/README.md)

## Objetivo

Levar o protótipo atual do Dead Case a um estado mais estável, leve e apresentável: console limpo no Godot 4.8, combate funcionando (incluindo dano de arma em infectados), render mais leve, personagens com modelos 3D e animações mais ricas, UI finalizada e assets procedurais do Asset Forge integrados conforme forem entregues.

## Contexto registrado (2026-12-27)

- Baseline importado sem alterações de código de `C:\Users\User\Downloads\Dead_Case_Cabana_07_Godot_4_8_CORRIGIDO\Dead_Case_Cabana_07_Final` (commit `f144b2b`). A pasta em `Downloads` é origem/snapshot; a fonte de verdade passa a ser este repositório.
- Stack: Godot **4.8 stable**, renderer **GL Compatibility**, cena principal `scenes/Main.tscn`. O mapa principal é `scenes/world/Cabana07.tscn`, com `ArchitectureFixes.tscn` e `ModelEnhancements.tscn` instanciadas.
- Código: 8 scripts em `scripts/` (`player.gd`, `infected.gd`, `actor.gd`, `game_state.gd`, `game_ui.gd`, `interactable.gd`, `door.gd`, `minimap.gd`) e 11 cenas em `scenes/`.
- Personagens (jogador, funcionário, sobrevivente e infectados) ainda usam malhas primitivas e animações procedurais montadas em código.
- Assets no repositório: modelos e texturas **Poly Haven CC0** em 1K, mais texturas PNG locais. Os packs Quaternius/KayKit citados em `docs/ASSET_CREDITS.md` não estão versionados aqui. Nenhum asset do Asset Forge foi integrado ainda.
- Checagem da coordenação em cópia temporária: importação no editor headless + 90 frames de execução sem erros no console. Isso **não** reproduz os erros de console relatados no uso gráfico nem valida gameplay manual; os erros seguem como P0 da frente de protótipo.
- O `README.md` original ainda afirma que o projeto não foi executado no Godot; é mantido como registro histórico do pacote.

## Frentes

| Frente | Dono | Plano | Entrega principal |
| --- | --- | --- | --- |
| Estabilidade, combate e render | `godot-prototipo` | [`2026-12-27-prototipo-godot.md`](2026-12-27-prototipo-godot.md) | Console limpo, dano de arma funcionando, render mais leve e mundo menos quadrado |
| Personagem e rigging | `personagem-rigging` | [`2026-12-27-personagem-rigging.md`](2026-12-27-personagem-rigging.md) | Personagem 3D importado, rig e animações mais complexas integrados |
| UI | `ui` | [`2026-12-27-ui.md`](2026-12-27-ui.md) | HUD, menus, diálogos, prompts, minimapa e identidade visual finalizados |
| Interfaces do jogador | `interfaces-jogador` | [`2026-12-27-interfaces-jogador.md`](2026-12-27-interfaces-jogador.md) | Inventário, diário, leitor de documentos e itens revisados e finalizados |
| Assets procedurais | `assets-procedurais` | [`2026-12-27-assets-procedurais.md`](2026-12-27-assets-procedurais.md) | Assets do Asset Forge catalogados e entregues em lotes para integração |
| Coordenação | `coordenacao` | este plano | Escopos, handoffs, branches e integração em `main` |

## Ordem e dependências

1. Os P0 do protótipo (console e dano de arma) e o baseline de performance não dependem das outras frentes.
2. Personagem/rigging, UI e interfaces do jogador andam em paralelo. A integração de rig e animações em `Player.tscn`/`Infected.tscn` e nos scripts de personagem é feita em coordenação com `godot-prototipo`.
3. `ui` e `interfaces-jogador` editam o mesmo `scripts/game_ui.gd` em blocos diferentes: `ui` fica com HUD, menus, diálogos, prompts, minimapa, identidade visual, helpers e gerenciador de modais; `interfaces-jogador` fica com inventário, diário, leitor de documentos e apresentação/ações dos itens. Mudanças em helpers, atalhos (`TAB`, `J`, `ESC`) ou na ligação de sinais em `_ready()` são combinadas entre as duas frentes antes de integrar.
4. Assets procedurais entram em lotes catalogados; a integração no jogo é feita por `godot-prototipo` (ou por quem a coordenação designar), um lote por commit.
5. Cada frente de código trabalha na branch `frente/<slug>` e em sua worktree `.worktrees/<slug>/`. A integração em `main` é incremental, feita pela `coordenacao` após o teste mínimo da entrega.

## Critério de conclusão da fase

- [ ] Console limpo no fluxo principal do jogo no Godot 4.8 (editor, importação e gameplay), com evidência registrada.
- [ ] Infectados recebem dano de arma consistentemente, incluindo hitmarker, redução de vida e morte.
- [ ] Render com custo reduzido de forma mensurável (baseline e depois) sem perda visual relevante.
- [ ] Personagem principal com modelo 3D, rig e animações mais ricas integrado ao jogador.
- [ ] UI finalizada e validada nos fluxos principais.
- [ ] Inventário, diário, leitor de documentos e apresentação dos itens finalizados e validados.
- [ ] Ao menos um lote de assets procedurais catalogado e integrado.
- [ ] Planos, handoffs e históricos das frentes atualizados e branches integradas em `main`.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">
