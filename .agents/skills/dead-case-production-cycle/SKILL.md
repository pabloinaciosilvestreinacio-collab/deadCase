---
name: dead-case-production-cycle
description: Executar e coordenar lotes da Operação Cabana 07 no repositório Dead Case, mantendo P0–P7 e reduzindo releituras, testes redundantes e respostas longas sem sacrificar qualidade.
---

# Ciclo de produção enxuto

Use em retomadas, implementação e revisão de lotes do Dead Case. Não é autorização para ampliar a campanha, fazer merge em main ou alterar sistemas fora da fase.

## Retomada
- Confirme branch, HEAD, git status e os últimos 5 commits. Preserve alterações existentes. Nunca resetar ou forçar push.
- Em uma sessão nova, cumpra as leituras obrigatórias do AGENTS.md: Bíblia e prancha leve, plano P0–P7, matriz, bugs, handoff, pesquisa. Na mesma sessão, releia apenas o bloco pertinente ou documentos alterados, sem repetir a leitura integral.
- O plano de prioridades, a matriz e o handoff são a fonte de verdade. A campanha futura está adormecida. Não reabra estudos gerais ou labs.
- Leia a última seção do handoff e o trecho da matriz relativo ao lote. Não carregue logs, imagens, cenas completas ou históricos antigos se um trecho, diff ou resumo já responde à pergunta.

## Sequência
P0 estabilidade e P7 QA/otimização contínuos. Na sequência elegível: P1 elenco/rig/animações; P2 mapa/arquitetura/interiores; P3 sete investigações A–G; P4 mecânicas; P5 objetos/atmosfera; P6 menu/HUD/UX. Não marque um item concluído apenas porque um teste passou. Se um bloqueio de arte ou hardware exigir revisão humana, registre e prossiga nas tarefas independentes. Preserve todos os itens na matriz.

## Lote de trabalho
1. Escolha 1–3 entregas relacionadas, pelo valor, ordem e dependências. Declare em uma linha o ID P, lacuna e critério.
2. Reuse implementação e assets licenciados existentes. Consulte a skill `dead-case-research-focus` somente quando houver dúvida que mude a decisão.
3. Inspecione código por símbolo/grep/diff, faça a menor alteração coerente, preserve contratos de save, input, colisões e UI. Não reescreva sistemas já funcionais.
4. Execute testes direcionados durante microajustes; faça a bateria de integração/rotas uma vez ao fechar o lote ou imediatamente em alterações de alto risco (save, rota, input, IA, combate). Verifique os logs mesmo quando exit=0. Corrija falhas antes de avançar.
5. Faça comparações visuais com câmera equivalente no Godot para arte, e uma captura ou vídeo representativo por entrega; não gere dezenas de fotos de cada microajuste. Não confunda teste automático, aprovação artística, FPS real ou playtest humano.
6. Commit pequeno e coeso, atualize matriz/handoff com evidência. Continue ao próximo item elegível até bloqueio real ou término dos critérios; não termine só para apresentar um plano.

## Eficiência e continuidade
- Evite narrar comandos, reimprimir arquivos, repetir prompts, relatórios extensos e delegação para tarefa trivial. Prefira comandos agrupados com saídas limitadas e logs preservados em arquivos.
- Não sacrifique testes, arte ou requisitos para economizar tokens; evite apenas duplicação. Não invente métricas de tokens ou de quota.
- Relatório ao fechar lote: até 120 palavras, exceto se humano solicitar detalhamento. Inclua HEAD, PIDs, mudanças, resultado dos testes, evidências e pendências. Use links em vez de colar logs.
- Antes de um bloqueio real ou interrupção, mantenha checkpoint consistente e um handoff curto: SHA, concluído, pendente, próximo gesto técnico, teste necessário. Se quota bloquear, respeite a janela indicada e retome a mesma tarefa; não abra tarefas substitutas.
