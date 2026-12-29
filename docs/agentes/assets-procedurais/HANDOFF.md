# Handoff — assets-procedurais

- **Papel:** acompanhar a produção de assets procedurais nos repositórios do Asset Forge, manter o catálogo/entrega em lotes e preparar a integração no Dead Case.
- **Status:** ativo (frente em produção pelo humano; agente/harness ainda não atribuído)
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** — (produção em paralelo pelo humano no Asset Forge)
- **Branch/worktree deste repositório:** não se aplica; o trabalho acontece nos repositórios do Asset Forge e entra no jogo pela frente de integração.
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg) — conferir sobretudo **geometria**, **ambiência** e **mood cores**.

## Estado atual

- O humano está criando assets procedurais em paralelo nos repositórios do Asset Forge. Os links/nomes desses repositórios ainda não foram registrados aqui.
- Nenhum asset do Asset Forge foi integrado ao baseline.
- O jogo usa hoje primitivos, modelos/texturas Poly Haven (CC0, 1K) e algumas texturas PNG locais. Os packs Quaternius/KayKit citados em `docs/ASSET_CREDITS.md` não estão versionados.
- Nada foi alterado por esta frente ainda.

## Próximos passos

1. Registrar os links dos repositórios do Asset Forge e a convenção de nomes usada neles.
2. Montar o catálogo mínimo por asset (nome, tipo, formato, licença, escala, triângulos, texturas, variantes, destino no jogo, status).
3. Combinar o padrão de entrega (glTF/GLB para 3D, PNG para texturas, 1K por padrão, metros, pivô na base, frente em `-Z`).
4. Priorizar o primeiro lote com o humano e com `godot-prototipo`.
5. Publicar o lote e passar um handoff curto para integração; depois acompanhar créditos em `docs/ASSET_CREDITS.md`.

## Bloqueios e dependências

- URLs dos repositórios do Asset Forge ainda não fornecidas.
- Prioridade do primeiro lote (personagem, props, vegetação, armas etc.) ainda não definida.
- A integração no jogo depende de `godot-prototipo` ou de quem a `coordenacao` designar.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-assets-procedurais.md`](../../planos/em-execucao/2026-12-27-assets-procedurais.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Créditos atuais:** [`docs/ASSET_CREDITS.md`](../../ASSET_CREDITS.md)
- **Assets existentes no jogo:** `assets/models/polyhaven/` (3 glTF: caixote, lampião, pedras) e `assets/textures/` (Poly Haven 1K + PNGs locais).

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/assets-procedurais.md) e [catálogo](../../../dead_caseConcepts/README.md). Use os conceitos de arquitetura/mobiliário/objetos/rig como briefing para proporções, texturas, época e materiais; não importar a prancha como asset nem antecipar remodelagem durante gameplay. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.
