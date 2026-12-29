---
name: dead-case-supervised-delivery
description: Supervisionar a execução em lotes com modelos leves e liberação explícita no Dead Case; não usar para planejamento novo ou tarefas sem gate.
---

# Supervisor de produção

Leia `docs/agentes/pesquisa/ORQUESTRACAO_SUPERVISIONADA.md` e `RECEITAS_MODELOS_LEVES.md`. Antes do código, confirme PASS do preflight e liberação do monitor. Supervisor 6.2 Sol/medium, trabalhadores 5.6 Luna/low; até dois slots, arquivos exclusivos. Sem fallback serial no supervisor; HOLD se runtime não comprovar a configuração.

1. Selecione 1–3 entregas relacionadas; forneça HEAD, P/IDs, símbolos e arquivos reservados, reprodução, critério e comando de teste. Não repetir pesquisa ou planos.
2. Use subagentes especialistas somente quando houver tarefas disjuntas. Lote inicial P0-FIS e P0-EST. Sem chamadas aninhadas.
3. Exija prova antes/depois; leia apenas resumo e diff relevante. Use `dead-case-review-gate` no fechamento; mande corrigir só o que falhou.
4. Atualize status/handoff/matriz e preserve branch. Checkpoints no ponto seguro ~5 min; até 80 palavras trabalhador e 120 supervisor. No bloqueio, registrar e parar tentativa repetida.

Método adaptado: [OpenAI Subagents](https://developers.openai.com/codex/multi-agent) e [Superpowers](https://github.com/obra/superpowers), sem instalar pacote de terceiros.
