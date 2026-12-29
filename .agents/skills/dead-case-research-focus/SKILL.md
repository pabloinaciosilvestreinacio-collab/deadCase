---
name: dead-case-research-focus
description: Consultar e aplicar a pesquisa já registrada do Dead Case para decidir sobre um problema específico de design, arte, assets, Godot, UX ou QA, sem recomeçar pesquisas.
---

# Pesquisa focada no lote

Use quando houver escolha relevante de implementação ou dúvida de qualidade/licença. Esta skill não substitui leituras obrigatórias do AGENTS.md nem cria uma fase de planejamento.

## Roteamento de baixo contexto

Na entrada, use `docs/agentes/pesquisa/HANDOFF.md` como índice. Consulte a subseção pertinente de MEMORIAS.md, BASE_DE_CONHECIMENTO.md e do guia de avanço já registrados. Não copie esses documentos na resposta. Consulte a especialidade disponível apenas quando ela puder mudar uma decisão:

- P0/P7 engenharia e QA: contratos e testes, performance real; Lab04 e protocolos de playtest.
- P1 arte/asset pipeline: catálogo Asset Lab V2, Rocketbox MIT, UAL, retarget, qualidade TPS e licenças.
- P2/P5 level/arte: Bíblia, fotos do mapa, referências de arquitetura/vegetação e catálogo de props.
- P3 game design: guarda do cânone, casos A–G, pistas/diário/rotas, plano e casos ativos; não ler campanha arquivada.
- P4 engenharia/design: scripts e testes existentes; não duplicar mecânicas já implementadas.
- P6 UX: pesquisa UI/menu/iconografia e protótipo V2 aprovado, interface em contexto e acessibilidade.

Priorize a fonte primária já identificada; abra apenas a página necessária para resolver uma lacuna concreta. Confirme licença, portabilidade e adequação artística antes de integrar asset. Se não houver prova de acesso, rig ou licença, trate como candidato, não como aprovado. Não baixe modelos protegidos de videogames nem use assets sem autorização. Referência visual é inspiração; assets gratuitos licenciados são candidatos a uso. A pistola digital deve considerar a referência de arte Service Pistol da Poly Haven, exclusivamente como representação cosmética de jogo, mantendo as mecânicas já implementadas.

## Conceitos por disciplina
Consulte `dead_caseConcepts/README.md` e `dead_caseConcepts/por-agente/pesquisa.md`. Abra as referências pertinentes, confronte Bíblia e cânone, registre IDs DC-C, conflito, interpretação e gate. Não aprovar imagens como testes; não usar arquivos de CONVERGE. Ausência na branch: consultar origin/main. Não alterar prioridade nem expandir campanha.

## Parecer compacto
Retorne somente: questão + 1–2 fontes/evidências, decisão recomendada e gate de aceite. Registre no handoff se mudar o lote. Não escreva dossiê duplicado, não invente aprovação ou testes, não reabra laboratórios. Se pesquisa existente resolver, não faça outra busca. Se dúvida for sobre identidade/cânone, custo ou licença sem resposta, registre bloqueio e trabalhe em tarefas independentes.
