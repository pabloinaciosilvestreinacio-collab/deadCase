# Memórias — personagem-rigging

## Decisões

- **2026-12-27 — Escopo ampliado (confirmado pelo humano):** jogador, NPCs (`Actor.tscn`), sobrevivente da maca e infectados (`Infected.tscn`). Fonte: packs Quaternius CC0 locais (`Universal Base Characters`, `UAL1`/`UAL2` Standard sem root motion) versionados em `assets/characters/`. Não usar `FBX-2026...`/`MCO_Demo_Pack_v2`.
- **2026-12-28 — Rig e animações:** rigs `Superhero_Male_FullBody`/`Superhero_Female_FullBody` (65 ossos, ~1,80 m) em wrappers `humanoid_male.tscn`/`humanoid_female.tscn`; clipes UAL1/UAL2 carregados em runtime e remapeados por `CharacterAnimations.build_library`; arma presa por `BoneAttachment3D` no osso `hand_r`.
- **2026-12-28 — Modelagem procedural em Godot:** texturas de variante por zonas de UV (script Pillow `gerar_variantes.py`, sem numpy) e equipamentos por osso em código (`CharacterGear`); sem dependência de arquivos externos.
- **2026-12-29 — Arquétipos de infectado separados do combate:** `variant` continua só com números (vida/velocidade/dano); `archetype` (`auto`/`police`/`patient`/`tactical`) define visual e escala. `Cabana07.tscn` ganhou `archetype` em `Infected_Trail` (tactical) e `Infected_Infirmary` (patient) — exceção combinada.
- **2026-12-29 — Skill Blender avaliada:** `blender-image-to-3d` exige Blender 4.2+ headless, ausente na máquina; a modelagem seguiu procedural em Godot. Se o humano instalar Blender, a skill pode refinar malhas/gear a partir da imagem da policial.
- **2026-12-29 — Modelos Quaternius aprovados pelo humano e integrados na `main`:** o humano decidiu no chat que os modelos Quaternius já entregues "estão melhores" e autorizou a remodelagem dos personagens na `main` atual (exceção pontual à pausa de produção do `origin/main` `a81309a`, registrada no HANDOFF/HISTORICO). A `main` passou a conter o elenco 3D animado (jogadora policial, NPCs e infectados) no lugar das malhas primitivas; a *frente* `frente/remodelagem-personagem` (MakeHuman) não foi integrada nem descartada — segue parada em `origin/frente/remodelagem-personagem`.

## Aprendizados e restrições

- **Paciente na maca (pós-rig):** a maca tem topo a 0,82 m; com o rig Quaternius a sobrevivente fica deitada de costas via `Visual` (`position (-0.88, 0.90, 0)`, `rotation_degrees (90, 90, 0)`), pés em -X e cabeça em +X. A antiga pose primitiva (quadril na borda + joelhos articulados) foi superada. `tests/pose_paciente.gd` valida o rig; `docs/evidencias/paciente-pose.png` é evidência histórica pré-rig.
- **Frente do personagem:** no espaço do esqueleto do wrapper `humanoid_*.tscn` o personagem olha para **+Z** e a direita é **-X** (o `Model` tem `Basis(-1,0,0; 0,1,0; 0,0,-1)`). Gear com frente em `-Z` fica nas costas: fivela, rádio, distintivo, "POLICE" e coldre saem invertidos.
- **BoneAttachment3D sob nó filho:** quando o `BoneAttachment3D` não é filho direto do `Skeleton3D` (fica sob `Gear`), é preciso `use_external_skeleton = true`, `external_skeleton = parent.get_path_to(skel)` e definir `bone_name` depois de o nó entrar na árvore. O filho do attachment recebe `rest.affine_inverse()`; seus filhos são posicionados em coordenadas de repouso do esqueleto. Nunca sobrescrever `position` do filho direto depois de `add_child` (usar um holder).
- **Label3D preso a osso:** `vest` cancela o repouso (`rest^-1`), então posição/rotação dos filhos são diretamente espaço do esqueleto (frente +Z, sem `rotation` extra). `double_sided = true` ajuda em coletes curvados.
- **Cabelos/barba Quaternius:** glTFs de cabelo vêm sem cor definida (cinza); tingir via `albedo_color` no material duplicado e anexar como filho do `Skeleton3D` com `skeleton = NodePath("..")`.
- **Warnings como erro:** GDScript do projeto trata warnings como erro — tipar valores vindos de `Variant` (ex.: `var rest: Variant = _rest(...)`).
- **Line endings:** não fazer round-trip de UTF-8 via PowerShell (`Get-Content`/`Set-Content` corrompe acentos/BOM); usar Python `io.open(..., encoding="utf-8", newline="")`, preservando CRLF em `.tscn` de mundo. `.import` existentes aparecem como modificados após `--import`; restaurar com `git restore --source=HEAD --worktree -- <arquivos>` (não stagear).
- **Validação rápida:** `godot --headless --path <wt> --import`; `godot --headless --path <wt> --quit-after 120` para console limpo; render com `--rendering-driver opengl3 -s res://script.gd` (câmera em `-Z` world vê a frente quando o modelo recebe `Basis(UP, PI)` extra). Script de verificação deve usar `_init` → `call_deferred` e sempre `quit()` mesmo em erro, senão o processo headless fica preso.
- **Contratos preservados:** `player.gd` usa `Visual/Model/Body/Armature/Skeleton3D/HandR/Weapon`; `Actor`/`Infected` usam `Visual/Model`; `infected.gd` mantém `_apply_variant_stats` e `_play_anim`.
- **Compatibilidade:** GL Compatibility, texturas 1K; evitar malhas pesadas.

## Preferências e combinados

- Um commit por etapa coerente; Conventional Commits em pt-BR; registrar o assunto no `HISTORICO.md`.
- Registrar origem e licença em `docs/ASSET_CREDITS.md`; consultar a bíblia e citar o bloco conferido no histórico/handoff.
- Trabalhar em `.worktrees/personagem-rigging` (branch `frente/personagem-rigging`); integração em `main` é da `coordenacao`, salvo autorização explícita do humano (registrar no handoff/histórico).
- `player.gd` é compartilhado com `godot-prototipo`: mexer só no necessário e avisar no handoff.
