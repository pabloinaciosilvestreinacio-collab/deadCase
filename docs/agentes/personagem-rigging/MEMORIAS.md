# Memórias — personagem-rigging

## Decisões

- **2026-12-27 — Escopo inicial:** personagem principal do jogador; NPCs e infectados ficam fora até confirmação explícita do humano.
- **2026-12-27 — Fonte dos packs:** as pastas em `Downloads` são referência local, não fonte oficial; confirmar arquivo, versão e licença antes de importar.

## Aprendizados e restrições

- O jogador é um `CharacterBody3D` com cápsula de 1,85 m (1,25 m agachado); `Visual` é o nó escalado/rotacionado para agachar e inclinar, então o rig deve ficar abaixo dele.
- Caminhos de nós usados por `scripts/player.gd`: `Visual`, `Visual/Head`, `Visual/LeftArm`, `Visual/RightArm`, `Visual/LeftLeg`, `Visual/RightLeg`, `Visual/RightArm/Weapon`, `Visual/RightArm/Weapon/MuzzleFlash`, `Visual/RightArm/Weapon/MuzzleLight` e `AnimationPlayer`.
- Arma e efeitos de disparo ficam sob `Visual/RightArm/Weapon`; `_fire()` usa `camera.global_position`, não o muzzle, para o raycast. O muzzle flash/luz é só visual.
- Animações procedurais atuais: `idle`, `walk`, `run`, `crouch_walk`, `death`, `melee_1..3`, `dodge` (em `_build_animations()`); há sobreposição manual de braços para mira/recarga em `_animate_player()`. Se o novo rig usar animações importadas, desligar as trilhas procedurais correspondentes para evitar disputa.
- Infected e Actor têm contratos próprios (`Visual/Head`, braços/pernas, `AnimationPlayer`; `Infected` também usa `Torso`, `EyeLeft`, `EyeRight` para variantes). Só mexer neles se o escopo for ampliado.
- Compatibilidade e performance: GL Compatibility, assets atuais em 1K; evitar malhas e texturas desnecessariamente pesadas no novo personagem.
- Packs Quaternius/KayKit são citados nos créditos, mas não estão versionados no repositório.

## Preferências e combinados

- Um commit por etapa coerente (ex.: importar modelo; montar rig; animações; integração).
- Registrar licença/origem dos assets usados em `docs/ASSET_CREDITS.md`.
- Trabalhar na branch `frente/personagem-rigging`; integração em `main` é da `coordenacao`.

## 2026-12-28 — Pose do paciente

- A maca de referência tem topo a 0,82 m. A pose sentada usa o quadril na borda e joelhos articulados para evitar inclinar o corpo inteiro.
- Testar poses com os limites reais da superfície e verificar a silhueta em gameplay.
