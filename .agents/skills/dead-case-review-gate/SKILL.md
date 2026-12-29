---
name: dead-case-review-gate
description: Auditar diff e evidências contra a receita e contrato Dead Case ao fechar lote; não abrir revisão a cada microajuste.
---

# Revisão de marco

Adaptação do reviewer oficial [OpenAI](https://developers.openai.com/codex/multi-agent) e de requesting-code-review/verification-before-completion [Superpowers](https://github.com/obra/superpowers). QA coleta a prova; supervisor decide. Não reimplementar nem duplicar testes já executados se a evidência é atual e suficiente.

1. Confirme gate, SHA/diff, escopo reservado, IDs P/contrato e DC-C. Reprovar alteração fora do lote, conflito, conteúdo sem licença, quebra de cânone.
2. Conferir correção funcional, logs e testes de regressão relevantes (save/morte/rotas, água/colisões, inputs, IA e extração conforme lote). Exigir prova gráfica em mecânicas e arte; laboratório isolado é candidato, não aceitação.
3. Classificar: PASS, PARCIAL, FAIL, HOLD. PASS só com critério satisfeito; evidência ausente não é PASS. Para FAIL, indicar arquivo/símbolo, falha reproduzível e menor correção. Retestar o delta; não rodar revisão duplicada sem nova alteração.
4. Registrar matriz/handoff e prova; integrar na frente oficial sem merge automático em main. Avançar próximo lote elegível, mantendo pendências. Relatório até 120 palavras.
