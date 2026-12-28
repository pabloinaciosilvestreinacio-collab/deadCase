# Assets procedurais — Asset Forge

- **Status:** em execução
- **Dono:** `assets-procedurais` (responsável atual: humano; agente/harness ainda não atribuído)
- **Branch/worktree deste repositório:** não se aplica — a produção acontece nos repositórios do Asset Forge e entra no jogo pela frente de integração
- **Criado em:** 2026-12-27
- **Atualizado em:** 2026-12-28
- **Artefatos relacionados:** [`HANDOFF.md` do agente](../../agentes/assets-procedurais/HANDOFF.md), [`docs/ASSET_CREDITS.md`](../../ASSET_CREDITS.md)
- **Bíblia de referências (leitura obrigatória):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — todo lote deve seguir **geometria**, **ambiência**, **mood cores** e época 2003.

## Objetivo

Produzir e catalogar assets procedurais nos repositórios do Asset Forge, em paralelo ao protótipo, e entregá-los em lotes prontos para integrar ao Dead Case com rastreabilidade de origem, licença e destino no jogo.

## Contexto inicial

- O humano está criando assets procedurais nos repositórios do Asset Forge, em paralelo. Os links/nomes desses repositórios ainda não foram registrados neste repositório.
- Nenhum asset do Asset Forge foi integrado ao baseline até 27/12/2026.
- O baseline usa malhas primitivas para cenário e personagens, modelos e texturas Poly Haven (CC0, 1K) e algumas texturas PNG locais. Os packs Quaternius/KayKit citados em `docs/ASSET_CREDITS.md` não estão versionados aqui.
- A integração no jogo é feita por `godot-prototipo` (ou por quem a `coordenacao` designar), um lote por commit.

## Passos

- [ ] Registrar os links dos repositórios do Asset Forge e a convenção de nomes/organização usada neles.
- [ ] Definir um catálogo mínimo por asset: nome, tipo, formato, licença/origem, escala/dimensões, contagem de triângulos, texturas, variantes, destino no jogo e status.
- [ ] Combinar o padrão de entrega: glTF/GLB para 3D, PNG para texturas, 1K por padrão (GL Compatibility), unidades em metros, pivô na base e frente em `-Z`; sem segredos, builds ou lixo de máquina.
- [ ] Priorizar o primeiro lote com o humano e com `godot-prototipo` (ex.: props de interior, vegetação, personagem/armas — a definir).
- [ ] Publicar cada lote de forma clara (pasta ou release no repositório de origem) e entregar um handoff curto com links, licença e onde o asset deve ser usado.
- [ ] Acompanhar a integração e registrar créditos/licenças em `docs/ASSET_CREDITS.md`.

## Critério de conclusão

- [ ] Repositórios do Asset Forge e catálogo registrados neste repositório.
- [ ] Ao menos um lote pronto, documentado e entregue para integração.
- [ ] Lote integrado ao jogo com créditos atualizados (responsável: frente de integração).
- [ ] `HISTORICO.md`, `HANDOFF.md` e `MEMORIAS.md` atualizados.

## Resultado (preencher ao mover para executados/)

- **Data:** AAAA-MM-DD
- **Entregue:** <o que foi feito>
- **Commits/links:** <commits ou referências>
- **Aprendizados duráveis:** <link para MEMORIAS.md ou "nenhum">
