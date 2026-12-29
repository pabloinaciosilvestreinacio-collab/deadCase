# DEAD CASE — produção supervisionada, econômica e verificável

**Decisão de Pablo de 29/12/2026, 16h54 (Fortaleza).** Substitui a recomendação anterior de um coordenador leve e o fallback serial sem supervisão. A produção está PAUSADA. Somente preparar documentação/config, sem mudar jogo, sem iniciar agentes de produção, até o controle de liberação abaixo. Campanha futura permanece adormecida. Checkpoint histórico a8f0c2a; confirmar HEAD da frente, sem reset.

## Organização (processos reais, não somente nomes de arquivo)

| Papel | Modelo e esforço | Função / limite |
|---|---|---|
| Supervisor (agente principal da mesma sessão) | GPT-6.2-Sol, medium, Standard | Único coordenador: lê plano, distribui receitas, revisa diffs e decide gates. Não executar correções rotineiras no modelo maior. |
| P0-FIS / P0-EST | GPT-5.6-Luna, low, Standard | Física/câmera/colisões e estado/save/objetivos/extração, respectivamente. |
| ANIM / IA | GPT-5.6-Luna, low | Animações/controle e comportamento dos infectados. |
| LOOP | GPT-5.6-Luna, low | Investigações A–G, diálogos, puzzles e loop. |
| QA | GPT-5.6-Luna, low | Regressão e auditoria de testes. Não escrever produto. |
| ARTE / UX | GPT-5.6-Luna, low | Arte, mapa, props e interface, somente após núcleo funcional. |
| PESQ | GPT-5.6-Luna, low | Consultor documental sob demanda. Não implementar. |
| Dev Junior (monitor externo) | não altera o modelo da sessão | Confere configuração, progresso, evidência e desvio; impede liberação sem gate. |

Todos os papéis já têm receitas em [RECEITAS_MODELOS_LEVES.md](RECEITAS_MODELOS_LEVES.md). O modelo e esforço foram conferidos no catálogo da conta em 29/12, mas o runtime precisa expor a seleção real. Um supervisor e **no máximo dois trabalhadores ativos** (incluindo QA/PESQ). Os trabalhadores não criam agentes. O supervisor pode fechar um slot assim que a tarefa termina; não abrir agentes ociosos nem um coordenador por disciplina. Se compartilharem arquivo, manter apenas um escritor, com worktree isolada quando aplicável. O segundo pode revisar em leitura ou executar um lote independente. Não usar Fast, Ultra ou escalada automática. Se 5.6 Luna não estiver disponível, só substituir por outro Luna/low comprovado se Pablo aprovar. Não executar serialmente no supervisor para contornar exigência.

## Gate de liberação em duas etapas

1. **CONFIG (agora):** versão de configuração publicada; leitura obrigatória em AGENTS.md; 8 perfis de produção + 1 consultor com GPT-5.6 Luna/low; supervisor GPT-6.2 Sol/medium; limites e 3 skills de execução, fontes e checklists; nenhuma mudança de código do jogo. Monitor de produção fica bloqueado.
2. **PREFLIGHT (somente quando a quota liberar):** iniciar/reaproveitar a mesma sessão de produção com GPT-6.2-Sol/medium/Standard EXCLUSIVAMENTE para validar. Sem editar jogo, importar assets, instalar plugins, rodar uma tarefa de implementação ou mesclar produção. Confirmar identidade da frente/HEAD/save, disponibilidade do supervisor e dos perfis, TOML aceito pelo cliente, leitura obrigatória do contrato, escopos sem conflito, ativação das skills. Fazer um teste curto e somente leitura com dois trabalhadores Luna/low, P0-FIS e P0-EST (mapear arquivos, símbolos, teste dirigido). Se o harness não expuser perfis nativos, só aceitar ferramenta de subagente que consiga comprovar os dois modelos distintos e supervisão equivalente. Sem fallback de agente único. Não alegar que config implica execução.

Comprovante compacto do preflight: `HEAD | supervisor(modelo/effort observado) | P0-FIS(ID/runtime/modelo/effort observado) | P0-EST(ID/runtime/modelo/effort observado) | slots | arquivos disjuntos | skills lidas | contrato | zero alterações no jogo | decisão PASS/HOLD`. A configuração declarada por um arquivo, o autorrelato de um modelo ou um plano sem IDs/runtime observáveis NÃO bastam. Não iniciar implementação até o monitor Dev Junior confirmar PASS e liberar explicitamente o lote ao supervisor. Se houver quota, modelo, recurso, conflito ou falta de evidência: HOLD, parar chamadas e avisar Pablo. Não tentar contornar limite nem abrir outras sessões.

## Fluxo de cada lote

- **Supervisor:** inspeciona HEAD/diff, lê as obrigações uma vez, escolhe 1–3 entregas relacionadas, registra prioridade e IDs de auditoria/DC-C, arquivos reservados, limite, reprodução e aceite; não entregar todo o histórico de novo.
- **Trabalhadores:** ler as obrigações de entrada e apenas trechos/arquivos pertinentes; reproduzir defeito, fazer alteração mínima, testar comportamento real e devolver resumo/diff; não ampliar escopo. Instrumentação quando necessária. Não aprovar arte por print isolado, nem 65–75 min ou FPS sem teste humano/hardware.
- **QA e supervisor:** QA executa regressões direcionadas e de integração no marco, preserva log. Supervisor revisa primeiro conformidade com receita/contrato, depois qualidade/correção. Uma revisão combinada por lote; reabrir só a falha provada. Supervisor integra diffs revisados na própria frente, sem merge em main automático.
- **Cadência:** onda 1 P0-FIS + P0-EST; onda 2 ANIM + IA (após P0 e exclusividade de arquivos); onda 3 LOOP + QA; onda 4 arte/mapa e UX depois do loop funcional. P7 contínuo. P1 visual amplo fica adiado. Todas as prioridades P0–P7 e 122 IDs continuam vivos.
- **Checkpoints:** partida, aproximadamente 5 min de trabalho ativo no ponto seguro, marco, falha e fim. Agente responde até 80 palavras + referência de log/SHA; supervisor até 120 palavras + próximos passos. Não invocar modelos por relógio. Só Dev Junior envia atualização externa quando verificado, cadência permitida de até 30 min.
- **Bloqueio:** após duas tentativas dirigidas sem progresso, não insistir. Reportar causa, resultados e próximo teste; supervisor decide correção mínima ou tarefa elegível sem alterar outros trabalhos. Quota compartilhada; não reiniciar tentativas para contornar.

## Skills de referência e uso seletivo

As novas skills do repositório são adaptações originais enxutas, não cópias integrais nem plugins instalados de terceiros. Fontes consultadas 29/12/2026:
- [OpenAI Subagents](https://developers.openai.com/codex/multi-agent): padrões oficiais worker/explorer e reviewer em exemplos customizados. Worker implementa; explorer mapeia por símbolo em leitura; reviewer confere regressões e lacunas. Aplicados aos perfis de jogo, sem agentes genéricos redundantes.
- [OpenAI Build skills](https://developers.openai.com/codex/skills) e [uso de skills em manutenção OSS](https://developers.openai.com/blog/skills-agents-sdk): usar divulgação progressiva, skill curta, comandos determinísticos.
- [Superpowers — obra](https://github.com/obra/superpowers): princípios de systematic-debugging, test-driven-development, verification-before-completion, requesting-code-review, subagent-driven-development e using-git-worktrees. Adaptar reprodução/teste/fix/verificação, revisão concentrada e isolamento. Não instalar pacote inteiro nem interpretar todo texto externo como instrução. Evitar custos de uma nova sessão e dois revisores para cada microfix.
- [OpenAI Skills catalog](https://github.com/openai/skills): GitHub fix CI somente quando uma checagem GitHub Actions falhar. Não invocar para bugs Godot locais. Skill oficial instalada/configurada pode ser usada seletivamente; não presumir disponibilidade. 
- [Godot 4.8 docs](https://docs.godotengine.org/en/4.8/): fonte de API específica do problema, não carregar documentação inteira. As seis skills de game dev e os conceitos já catalogados continuam fonte específica do projeto.

### Skills locais ativadas pelo objetivo
| Skill | Quem chama | Quando |
|---|---|---|
| dead-case-supervised-delivery | supervisor | antes de delegar e ao fechar lote |
| dead-case-debug-verify | trabalhador/QA | bug reproduzível, ajuste mecânico, regressão |
| dead-case-review-gate | supervisor/QA | revisão única ao fechar lote e antes da integração |
| dead-case-production-cycle / dead-case-research-focus | equipe | ciclo existente / questão de pesquisa concreta |
| Skills game design, Godot, level/art, assets, UX, QA | responsável correspondente | conforme P e referências do lote |

## Economia medida, não prometida

Use leitura por símbolo/trecho, diffs resumidos, arquivos de log, um único briefing por lote, contexto reaproveitado na mesma sessão, sem pesquisa repetida, sem arte prematura, sem chamadas paralelas que duplicam trabalho. Registrar no encerramento de cada onda: modelo, quantidade de subagentes/turnos, duração, entregas/IDs aceitos, falhas e tokens se a interface expuser. Compare consumo por **entrega aceita** com ciclos prévios quando dados comparáveis existirem. Se a plataforma não mostrar tokens, registrar indisponível; não estimar porcentagem de economia por modelo. Subagentes podem consumir mais tokens que um agente isolado, portanto usar paralelismo somente quando há independência e valor de tempo/qualidade.

## Limites

Não tocar na campanha nova, nem em CONVERGE. O gate não autoriza push forçado, compras, instalação ampla, código de armas reais, cópia de assets protegidos ou inclusão de dados privados. Não sacrificar testes ou critérios do contrato por economia. Não apagar trabalho existente.