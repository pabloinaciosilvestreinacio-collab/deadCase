# Memórias — assets-procedurais

## Decisões

- **2026-12-27 — Produção externa:** os assets nascem nos repositórios do Asset Forge; este repositório guarda o catálogo, a decisão de uso e os arquivos finais integrados ao jogo, não o WIP inteiro.
- **2026-12-27 — Entrega em lotes:** cada lote deve chegar com links, licença/origem, escala e destino no jogo antes da integração.

## Aprendizados e restrições

- Renderer do jogo: GL Compatibility (Godot 4.8); texturas 1K são o padrão atual dos assets do baseline.
- Assets do baseline: Poly Haven CC0 em `assets/models/polyhaven/` (3 glTF: `wooden_crate_01`, `vintage_oil_lamp`, `rock_moss_set_01`) e `assets/textures/` (Poly Haven + 7 PNGs locais: `aged_concrete`, `forest_soil`, `gravel`, `medical_tile`, `old_paper`, `oxidized_metal`, `weathered_wood`).
- `docs/ASSET_CREDITS.md` cita Quaternius e KayKit, mas os arquivos desses packs não estão no repositório; a seção "Assets efetivamente baixados" lista só Poly Haven.
- O mapa principal (`scenes/world/Cabana07.tscn`) usa muitos primitivos; é o maior candidato a receber modelos procedurais.
- Evitar binários pesados e credenciais nos repos; confirmar licença de tudo que for integrado.

## Preferências e combinados

- Catálogo curto e rastreável, sem burocracia: um registro por asset/lote.
- Créditos atualizados em `docs/ASSET_CREDITS.md` no mesmo commit da integração.
