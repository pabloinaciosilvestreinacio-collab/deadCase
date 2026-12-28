# Memórias — coordenacao

## Decisões

- **2026-12-27 — Fonte de verdade do protótipo:** este repositório (`deadCase`) é a fonte de verdade; o pacote em `C:\Users\User\Downloads\Dead_Case_Cabana_07_Godot_4_8_CORRIGIDO` é origem/snapshot e não deve ser editado como se fosse o projeto.
- **2026-12-27 — Integração por branches:** `main` é a linha de integração; frentes de código usam `frente/<slug>` em worktrees `.worktrees/<slug>/`; a integração em `main` é feita pela `coordenacao` após teste mínimo.
- **2026-12-27 — Escopos das frentes:** `godot-prototipo` responde por render, mundo e integração de rigging/assets; `personagem-rigging` por modelo, rig e animações; `ui` por HUD, menus, diálogos, prompts, minimapa, identidade visual, helpers e gerenciador de modais em `scripts/game_ui.gd`/`scripts/minimap.gd`/`scenes/ui/`; `interfaces-jogador` por inventário, diário de evidências, leitor de documentos e apresentação/ações dos itens no mesmo `scripts/game_ui.gd` (blocos distintos, integração conjunta pela coordenação); `correcao-bugs` pelo backlog `docs/BUGS.md` e por patches mínimos de bugs/erros em qualquer script/cena, com aviso à frente dona; `assets-procedurais` produz fora e entrega em lotes; `coordenacao` integra e mantém a memória.
- **2026-12-27 — Regressão é de quem introduziu:** cada frente corrige bugs/regressões do próprio trabalho; `correcao-bugs` registra, ajuda no diagnóstico e cobra a correção, ou corrige a pedido da frente dona. Os P0 de console e dano de arma em infectados passaram do `godot-prototipo` para `correcao-bugs`.
- **2026-12-27 — README original:** mantido como registro histórico do pacote; o status real do projeto fica nos planos, handoffs e históricos.
- **2026-12-28 — Bíblia de referências obrigatória:** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) + prancha em `docs/referencias/` são leitura obrigatória para todo agente (inclusive subagentes) antes de qualquer tarefa; em conflito entre texto e imagem, vale a imagem, salvo pedido explícito do humano, e o desvio é registrado. Os arquivos de `docs/referencias/` não são editados por frentes: mudanças passam pela `coordenacao` e pelo humano.

## Aprendizados e restrições

- Stack do baseline: Godot 4.8 stable, GL Compatibility, cena principal `scenes/Main.tscn`; mapa principal em `scenes/world/Cabana07.tscn`.
- Checagem headless em 27/12/2026 (importação no editor + 90 frames) passou sem erros, mas não cobre erros gráficos nem gameplay manual. Não declarar "console limpo" no jogo real com base só nisso.
- A UI é construída inteira em `scripts/game_ui.gd` (`_build_ui()`); `scenes/ui/GameUI.tscn` é mínimo.
- Jogador, NPCs e infectados são primitivos com animações procedurais em código; o rigging precisa respeitar ou atualizar os caminhos de nós usados pelos scripts.
- Assets versionados: Poly Haven CC0 em 1K e texturas PNG locais. Os packs Quaternius/KayKit citados em `docs/ASSET_CREDITS.md` não estão no repositório.
- O `.gitignore` já cobre `.godot/`, builds, segredos e `.worktrees/`; `docs/.gdignore` impede o Godot de importar a documentação.

## Preferências e combinados

- Documentação e commits em português, com pouca burocracia e uma intenção por commit.
- A coordenação organiza, registra e integra; não implementa correções de jogo.
- Toda frente registra o que fez no próprio `HISTORICO.md` e deixa o `HANDOFF.md` pronto para outro harness assumir.
