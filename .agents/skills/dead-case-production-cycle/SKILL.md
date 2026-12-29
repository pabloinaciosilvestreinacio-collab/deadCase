---
name: dead-case-production-cycle
description: Executar e coordenar lotes da Operação Cabana 07 no repositório Dead Case, mantendo P0–P7 e reduzindo releituras, testes redundantes e respostas longas sem sacrificar qualidade.
---

# Ciclo de produção enxuto

Use em retomadas, implementação e revisão de lotes do Dead Case. Não é autorização para ampliar a campanha, fazer merge em main ou alterar sistemas fora da fase.

## Retomada
- Confirme branch, HEAD, git status e os últimos 5 commits. Preserve alterações existentes. Nunca resetar ou forçar push.
- Em uma sessão nova, cumpra as leituras obrigatórias do AGENTS.md: Bíblia e prancha leve, plano P0–P7, matriz, bugs, handoff, pesquisa e `docs/agentes/pesquisa/CONTRATO_DE_ACEITE.md` (integral na primeira retomada; §1–4 e IDs pertinentes nos lotes). Na mesma sessão, releia apenas o bloco pertinente ou documentos alterados, sem repetir a leitura integral.
- O plano de prioridades, a matriz e o handoff são a fonte de verdade. A campanha futura está adormecida. Não reabra estudos gerais ou labs.
- Leia a última seção do handoff e o trecho da matriz relativo ao lote. Não carregue logs, imagens, cenas completas ou históricos antigos se um trecho, diff ou resumo já responde à pergunta.

## Delegação supervisionada
Leia `dead-case-supervised-delivery` e `docs/agentes/pesquisa/ORQUESTRACAO_SUPERVISIONADA.md`. **HOLD até preflight observável e liberação externa**. Supervisor GPT-6.2 Sol/medium, trabalhadores GPT-5.6 Luna/low, máximo dois com arquivos disjuntos. Sem fallback serial no supervisor. Use `dead-case-debug-verify` na reprodução/correção e `dead-case-review-gate` no fechamento. Checkpoints de ~5 min ativos no próximo limite seguro; não chamar agente só por relógio.

## Sequência
P0 estabilidade e P7 QA/otimização contínuos. Conforme decisão humana de 29/12, P4 gameplay e P1 funcional (controle, animações, IA e interações) imediatamente após os bloqueios P0. Depois P3/P4 loop e investigações A–G com consequência, seguida das demais frentes elegíveis P1 visual, P2 mapa/arquitetura/interiores, P5 objetos/atmosfera e P6 menu/HUD/UX, sem cancelar itens. Siga a ordem mais recente no contrato e no plano; arte não deve desviar o lote de gameplay. Não marque um item concluído apenas porque um teste passou. Se um bloqueio de arte ou hardware exigir revisão humana, registre e prossiga nas tarefas independentes. Preserve todos os itens na matriz.

## Lote de trabalho
Antes do lote, abra `dead_caseConcepts/README.md` e os recortes por agente pertinentes. Leia visualmente as pranchas DC-C ligadas ao objetivo, use-as como briefing e registre IDs e evidência comparável no aceite; se ausentes na frente, consulte origin/main. Não carregar as 30 imagens a cada patch; não importar o acervo, não adotar textos inventados, não mudar a ordem P0/P4/P1 funcional.

1. Escolha 1–3 entregas relacionadas, pelo valor, ordem e dependências. Declare em uma linha o ID P, IDs do contrato de aceite, lacuna e critério.
2. Reuse implementação e assets licenciados existentes. Consulte a skill `dead-case-research-focus` somente quando houver dúvida que mude a decisão.
3. Inspecione código por símbolo/grep/diff, faça a menor alteração coerente, preserve contratos de save, input, colisões e UI. Não reescreva sistemas já funcionais.
4. Execute testes direcionados durante microajustes; faça a bateria de integração/rotas uma vez ao fechar o lote ou imediatamente em alterações de alto risco (save, rota, input, IA, combate). Verifique os logs mesmo quando exit=0. Corrija falhas antes de avançar.
5. Faça comparações visuais com câmera equivalente no Godot para arte, e vídeo da build padrão com inputs reais para mecânicas/animações; uma captura ou vídeo representativo por entrega; não gere dezenas de fotos de cada microajuste. Não confunda teste automático, aprovação artística, FPS real ou playtest humano.
6. Antes de chamar concluído, aplique §4 do contrato e consulte `dead_case_research` em revisão de marco (fallback: checklist direta). Commit pequeno e coeso, atualize matriz/handoff com ID, SHA, teste/evidência, estado e pendência. Continue ao próximo item elegível até bloqueio real ou término dos critérios; não termine só para apresentar um plano.

## Eficiência e continuidade
- Evite narrar comandos, reimprimir arquivos, repetir prompts, relatórios extensos e delegação para tarefa trivial. Prefira comandos agrupados com saídas limitadas e logs preservados em arquivos.
- Não sacrifique testes, arte ou requisitos para economizar tokens; evite apenas duplicação. Não invente métricas de tokens ou de quota.
- Relatório ao fechar lote: até 120 palavras, exceto se humano solicitar detalhamento. Inclua HEAD, PIDs, mudanças, resultado dos testes, evidências e pendências. Use links em vez de colar logs.
- Antes de um bloqueio real ou interrupção, mantenha checkpoint consistente e um handoff curto: SHA, concluído, pendente, próximo gesto técnico, teste necessário. Se quota bloquear, respeite a janela indicada e mantenha HOLD até nova confirmação de quota e liberação do monitor; não abra tarefas substitutas.
