# DEAD CASE — receitas operacionais para modelos leves

29/12/2026, 16h54 Fortaleza. Decisão humana: supervisor de modelo mais forte, trabalhadores leves, skills e monitoramento. **Produção PAUSADA até PASS e liberação**, conforme [ORQUESTRACAO_SUPERVISIONADA.md](ORQUESTRACAO_SUPERVISIONADA.md), que prevalece sobre regras de retomada anteriores. Quota indicada: 19h01; checkpoint histórico a8f0c2af2cf7e232a7ff22f82f3ddb0ca6c1eabe; confirmar HEAD real. Não iniciar código até verificar runtime. Modelo trabalhadores: GPT-5.6 Luna / low / Standard. Supervisor: GPT-6.2 Sol / medium / Standard. Sem fallback serial no supervisor se subagentes diferenciados não comprovados. Sem abrir chats de produção extras. Não prometer custo ou quota independente.

## Controle e economia

- Coordenador: **mesma thread de produção**, GPT-6.2 Sol, medium, Standard; revisar e liberar cada lote sem executar tarefas rotineiras; ler integralmente as obrigações vigentes uma vez, compartilhar somente IDs, contexto necessário e critérios. Não abrir frentes ou chamadas só para relatar progresso. Não promover um agente efêmero a uma nova frente.
- No máximo **2 trabalhadores ativos simultaneamente**, com QA/consultoria entrando quando termina um slot; nunca dois escritores no mesmo arquivo. Se worktree isolada for viável, atuar em worktrees por lote com base no HEAD comum e integrar apenas diff/commit revisado na frente oficial. Se isolamento/conflito não puder ser garantido, serializar. Sem force, reset ou merge automático em main. Modelo mais leve não significa mais barato garantidamente; não replicar contexto. Sem subir de modelo automaticamente. Nenhum trabalhador abre subagentes; a leitura do gate de supervisão é obrigatória.
- P0-FIS e P0-EST primeiro, desde que os arquivos sejam disjuntos. QA no checkpoint de integração. ANIM depois de P0-FIS/EST integrados; IA em paralelo apenas com escopo disjunto confirmado. LOOP depois de prova funcional. ARTE e UX amplo aguardam seus marcos. P7 contínuo, P0 regressão acima de tudo; sem descartar prioridades P0–P7. Consultoria pesquisa sob demanda, sem repetir o trabalho dos escritores.
- Custo: 1–3 correções por lote, comandos agrupados e logs curtos; símbolos/diffs em vez de imprimir arquivo inteiro; pesquisa apenas para decisão relevante; aproveitar código/rig/asset já disponível e licenciado, confirmar teste dirigido e regressão integrada. Não reexecutar toda a bateria em cada microalteração. Não pular testes necessários.

## Receitas por trabalhador

Todos abrem as leituras obrigatórias pertinentes: AGENTS.md, Bíblia visual e prancha, plano P0–P7, contrato de aceite (§1–4 + IDs), catálogo dead_caseConcepts/README.md e referências do lote, handoff, matriz, bugs, skill production-cycle. O orquestrador fornece ID P/ID de auditoria, SHA base, lista exata de arquivos autorizados, referência e gate. Os caminhos a seguir são âncoras confirmadas no checkpoint ou classes de recursos; conferir existência e dono antes de escrever. Cada perfil é uma definição de papel, **não um processo iniciado**.

### P0-FIS — P0 física, câmera e colisão
- Perfil: `.codex/agents/dead-case-light-p0-fisica.toml`; P0/P7; **Agora, primeira onda**.
- IDs: A01–A03, seleção e rotulagem quando vinculadas ao player; confirmação pelo contrato.
- Escrita permitida somente após confirmação do coordenador: scripts/player.gd (somente _physics_process/_update_camera/_set_crouch/_update_sector_banner quando pertinente), cenas de colisão e água selecionadas no briefing; não editar game_state, UI, rigs ou arquivo de outro agente.
- Conceitos: DC-C01, DC-C06, DC-C32. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Reproduzir lago/porta/escada/câmera, corrigir passagens, agachar e seleção; testar inputs reais, colisão e rotas. Não reestruturar controlador. Entregar diff e prova antes/depois; se seleção conflitar com P0-EST, coordenador atribui a função a um único dono.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### P0-EST — P0 objetivos, estado, save e extração
- Perfil: `.codex/agents/dead-case-light-p0-estado.toml`; P0/P7; **Agora, primeira onda independente da física**.
- IDs: D01/D04–D07/D09 e D03/D10/D11 pertinentes, sem mudar cânone.
- Escrita permitida somente após confirmação do coordenador: scripts/game_state.gd, scripts/checkpoint.gd e scripts/cenas de NPC, interação/extração explicitamente autorizados; não editar player.gd simultaneamente nem menus globais.
- Conceitos: DC-C12, DC-C20, DC-C32, DC-C08. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Reproduzir objetivos atrasados/regredidos, setores incoerentes, gavetas/retorno, confiança, resultado da extração. Corrigir flags/resultados com efeito real e compatibilidade save. Testar D06 antes de D04, múltiplas rotas, cancelamento, morte/retomada e resgate. Sem novos sistemas/dispositivos.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### ANIM — Locomoção, câmera e animações funcionais
- Perfil: `.codex/agents/dead-case-light-animacao.toml`; P4/P1 funcional; **Após integrar P0-FIS e P0-EST**.
- IDs: A04–A08/B01–B10; revisar dependências do P0.
- Escrita permitida somente após confirmação do coordenador: scripts/player.gd, cenas e recursos de animação do personagem já existentes e scripts explicitamente atribuídos. Exclusividade player.gd; só após conclusão da primeira onda.
- Conceitos: DC-C03, DC-C05, DC-C32 e DC-C01. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Reusar rig/clipes licenciados, melhorar transições caminhar/correr/agachar/mira/strafe/pulo/esquiva e sincronizar efeitos digitais, coleta, cura e recarga com estados. Testar contatos, cancelamentos, dano/morte e inputs reais. Não substituir modelos nem baixar lote de arte.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### IA — IA, ameaça e furtividade do jogo
- Perfil: `.codex/agents/dead-case-light-ia.toml`; P4/P1 funcional; **Após P0; paralelo com ANIM somente se arquivos independentes**.
- IDs: C01–C10 e F01–F03 relevantes.
- Escrita permitida somente após confirmação do coordenador: scripts/infected.gd e cenas/recursos de navegação ou estados atribuídos; não editar player.gd ou game_state.gd sem ser pedido em lote separado.
- Conceitos: DC-C17, DC-C18, DC-C08. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Preservar FSM e implementar correções de percepção, investigação, deslocamento/obstáculos, perda de contato e distinção de comportamento. Provar encontro com opções de furtividade/distração/combate digital/fuga em jogo, sem novos sistemas enormes.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### LOOP — Gameplay, investigação e ritmo
- Perfil: `.codex/agents/dead-case-light-loop.toml`; P3/P4/P6 funcional; **Após P0 e prova funcional de ANIM/IA**.
- IDs: E01–E13 e fichas A–G.
- Escrita permitida somente após confirmação do coordenador: game_state.gd, scripts de pistas, NPCs, interações e setores atribuídos após liberar donos anteriores; UI funcional só com escopo exclusivo.
- Conceitos: DC-C08, DC-C20, DC-C10, DC-C27, DC-C32. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Trecho recepção→Cabana 07/alternativa→descoberta→risco→decisão→consequência. Alvo 12–15 min a testar; ampliar A–G depois, diário/diálogo/contexto e rotas sem softlock. Não inventar fatos, nomes ou campanha.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### QA — Revisor de regressão e aceitação
- Perfil: `.codex/agents/dead-case-light-qa.toml`; P0/P7; **Desde a primeira onda, em pontos de integração; prioritariamente leitura**.
- IDs: IDs de cada lote, 34 verificações/rotas quando aplicáveis.
- Escrita permitida somente após confirmação do coordenador: Leitura/diff/logs e testes existentes; escrever teste específico apenas quando coordenador ceder arquivo exclusivo. Não editar código de produto nem integrar/push.
- Conceitos: DC-C01, DC-C12, DC-C17, DC-C32 e IDs de lote. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Verificar HEAD, logs, inputs reais, testes de rota/save/morte e evidência visual. Rodar regressão integrada ao fechar lote, não repetir por microajuste. Separar build, teste automático, humano, FPS real. Reportar IDs, aprovado/parcial/reprovado e próximo teste sem falsos positivos.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### ARTE — Modelos, mapa, objetos e iluminação
- Perfil: `.codex/agents/dead-case-light-arte-mapa.toml`; P1 visual/P2/P5; **Adiado até gameplay funcional e loop elegível**.
- IDs: P1/P2/P5 e respectivos IDs no contrato.
- Escrita permitida somente após confirmação do coordenador: Somente malhas, cenas de setores/props, materials e recursos definidos pelo coordenador; não alterar código funcional compartilhado.
- Conceitos: DC-C02, DC-C04, DC-C06/07, DC-C11–14, DC-C16/18/19/22–24/26/27/30/31. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Comparar protagonista feminina e infectados, interiores/recepção/gerador, extração, objetos em gavetas, água e névoa. Licença por arquivo, rig/LOD, capturas equivalentes, desempenho. Escolha visual com humano no marco de arte; não substituir o game design.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### UX — HUD, menus, inventário, áudio e acessibilidade
- Perfil: `.codex/agents/dead-case-light-ux.toml`; P6/P5; **Após núcleo funcional; correção de clareza antes apenas por dependência**.
- IDs: P6 e IDs do contrato pertinentes.
- Escrita permitida somente após confirmação do coordenador: scripts/game_ui.gd e recursos de interface/áudio designados; exclusividade game_ui.gd; não mudar game_state fora do acordo.
- Conceitos: DC-C09/15/21/28, DC-C10/20/30. Abrir as pranchas correspondentes no catálogo; não adotar texto gerado como cânone.
- Receita e gate: Iconografia original clara, Novo Jogo/Continuar/Carregar, brilho/HUD, idioma e foco. Tutorial contextual, inventário/diários e salvamento preservados. Testes 720p/540p, persistência e navegação; áudio original/licenciado. Não ampliar campanha.
- Saída: até 80 palavras com ID, modelo efetivamente usado, HEAD/diff, teste/prova, estado, próximo passo/bloqueio. Nunca declare teste executado quando não foi.

### PESQ — pesquisa e controle de aceite
Perfil `dead_case_research`; mesmo modelo leve, consultas pontuais quando decisão/licença/contrato exigir (não escritor). Cruzar IDs P/auditoria/DC-C, evidência, regra humana, informação atual; retornar uma recomendação curta e gate. Se não disponível, coordenador aplica a checklist diretamente; sem estudo genérico.

## Checkpoints e acompanhamento
- Cada trabalhador sinaliza ao coordenador ao iniciar, ao atingir marco relevante, ao bloquear, ao concluir, e **quando tiver transcorrido aprox. 5 minutos de trabalho ativo**, no próximo limite seguro do comando; não pausar trabalho só para timer, não inventar status, não chamar modelo só para relógio. O coordenador consolida os estados em progresso da thread/registro de lote: `hora local | trabalhador | modelo confirmado | P/IDs DC-C/auditoria | arquivos reservados | status | último teste/commit | próxima ação/bloqueio`. Atualizar por checkpoint sem empilhar commits artificiais; manter último estado e histórico no handoff/matriz ao fechar lotes; relatório ao humano ≤120 palavras por ciclo. Não mascarar quota ou travamento.
- Monitor externo: Dot consulta a thread e HEAD e reporta com evidência realmente observável. Agendamento da conta permite 2 verificações/h (30 min); checkpoints internos desejados de 5 min não garantem notificações nesse intervalo. Não alegar acesso a subagent que não aparecer na thread, status ou commit. Registrar identificação do perfil e modelo efetivo se o harness expuser; se não, informar "não verificável". Não disparar notificações repetidas sem avanço (salvo pedido explícito do humano); sem alegar controle do som do aparelho.
- Se quota acabar, registrar último checkpoint coerente, agente, arquivos em progresso, próximo gesto/teste. Somente na mesma frente após quota, preflight PASS verificável e liberação do monitor; caso contrário HOLD. Se um desvio for detectado, orientar o coordenador para corrigir apenas a tarefa desviada, preservando as outras; não abandonar trabalho válido nem apagar histórico. Parar monitor após usuário cancelar ou objetivos comprovadamente cumpridos.

Referência oficial de configuração: [Subagents / custom agents](https://developers.openai.com/codex/multi-agent). O catálogo de modelos da conta foi verificado em 29/12 às 15h47; modelo nativo precisa ser confirmado em execução.
