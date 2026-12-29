# Matriz de rastreabilidade — Operação Cabana 07

Base auditada em 2026-12-28, `main` no commit `b8e3885`. Os estados abaixo descrevem a leitura do código e os testes indicados. O roteiro completo está em [TESTE_MANUAL](TESTE_MANUAL.md).

| Requisito | Implementação | Verificação | Estado |
| --- | --- | --- | --- |
| Entrada e orientação | `project.godot`, `scenes/Main.tscn`, `scripts/minimap.gd` | Importação e inicialização Godot 4.8 | Parcial, falta percurso gráfico |
| Conversa e confiança | `scripts/actor.gd`, `scripts/game_state.gd` | Escolhas e retorno ao jogo | Implementado, teste manual pendente |
| Portas e passagem | `scripts/door.gd`, `scenes/props/Door.tscn` | Abrir, fechar, passar e selecionar | Parcial, seleção em revisão no BUG-003 |
| Evidências D-01 a D-06 | `scenes/world/Cabana07.tscn`, `scripts/interactable.gd` | Coletar e reler no diário | Implementado, fluxo completo pendente |
| Inventário e recursos | `scripts/game_state.gd`, `scripts/game_ui.gd` | Lotação, consumo, descarte | Parcial, validação manual pendente |
| Movimento e câmera TPS | `scripts/player.gd`, `scenes/player/Player.tscn` | Caminhar, agachar, correr e transições | Parcial, animações procedurais |
| Infectados | `scripts/infected.gd`, `scenes/actors/Infected.tscn` | Percepção, perseguição e reação | Parcial, comportamento em jogo pendente |
| Gerador e extração | `scripts/interactable.gd`, `scripts/game_state.gd` | Fusível, persistência e reinício | Implementado, teste integral pendente |
| Direção visual 2003 | [Bíblia](BIBLIA_REFERENCIAS.md), `scenes/world/` | Comparação gráfica da floresta, água e cabanas | Parcial, predominam formas primitivas |
| Modelos e animações | `scenes/player/`, `scenes/actors/` | Rig, contato dos pés e transições | Parcial, modelos e bibliotecas externas ainda não integrados nesta base |
| UI e acessibilidade | `scripts/game_ui.gd`, `scripts/minimap.gd` | Modais, escala e leitura | Parcial, teste gráfico completo pendente |
| Desempenho | `project.godot`, `scenes/world/` | FPS, mediana, p95 e draw calls em percurso fixo | Não medido nesta auditoria |

## Evidências e recursos

- Godot 4.8 stable e GL Compatibility configurados na entrada. O teste gráfico desta sessão abriu com ANGLE no Intel HD 630 e encerrou após 180 frames sem erros de script.
- A importação headless e a execução de 90 frames passaram. O menu inicial pausa o jogo, portanto esses frames não validam a missão.
- A base contém três modelos glTF do Poly Haven, seus buffers e texturas em 1K. A origem está registrada em [ASSET_CREDITS](ASSET_CREDITS.md). Os packs Quaternius citados nos créditos não estão nesta base.
- A correção da pose do paciente foi entregue em `frente/personagem-rigging`, commit `b948462`, com teste geométrico. Aguarda revisão visual e integração.

## Controle de produção na nuvem · base 42a26df

Atualizar em cada checkpoint. Evidências automáticas cobrem somente as ações exercitadas. Nenhuma aprovação artística está implícita.

| Frente e critério | Estado | Evidência e lacuna |
| --- | --- | --- |
| 1. Godot 4.8, GDScript, GL Compatibility, Main | Verificado | project.godot, [revisão anterior](REVISAO_PATRULHA.md). Branch isolada, commits pequenos, sem compras ou migração. Consultados AGENTS, Bíblia e prancha, docs/agentes, plano, BUGS, TESTE_MANUAL e créditos. |
| 2. Pinewood Eco Resort, Canadá 2003, horror 16+, TPS semiaberto, investigação, tensão, escassez e combate moderado sem grind | Parcial | [Bíblia](BIBLIA_REFERENCIAS.md), Main. Falta avaliar ritmo e recursos em percurso real. |
| 2. Policial mulher e parceiro, Amy estudante com albinismo e interesse em ocultismo, Sam, July, Yuna | Referência narrativa | [Narrativa](narrativa/). Preservar cânone histórico sem deduzir relação entre Amy e policial ou acrescentar fatos. |
| 2–3. AMSC, D-01 a D-06, pistas e consequências | Parcial | [Roteiro](TESTE_MANUAL.md). Falta conferir textos e consequências em ambas as decisões. |
| 3. Chegada → funcionário → Cabana 07 → depósito e fusível → enfermaria e decisão → gerador e consequência visível → extração e debriefing | Parcial | tests/integracao_cabana.gd cobre partes por simulação. Falta travessia contínua e rotas alternativas. |
| 3. Diálogo, confiança, inventário, leitor, diário, portas, minimapa, objetivos, IA, ruído, distração e furtividade | Parcial | Roteiro e integração. Verificar furtividade de ponta a ponta e evitar duplicar sistemas. |
| 4. Câmera livre e de ombro, strafe e movimento relativo, colisão, fluidez, interação, hitboxes e arma virtual | Parcial | scripts/player.gd e integração. Avaliar estabilidade e alinhamento em movimento. |
| 5. Entrada, hotel/recepção, Cabana 07, depósito, enfermaria, gerador e pátio | Em revisão | [Remodelagem](RELATORIO_REMODELAGEM.md). Inspecionar espessura de paredes, tetos, pisos, janelas e portas funcionais, móveis, colisões, objetos narrativos de 2003 e luz quente. |
| 5. Corredor de serviço, cabanas secundárias, trilhas, floresta canadense, lago e clareira de extração | Em revisão | Captura do lago no relatório. Faltam rotas, densidade e variedade vegetal, iluminação fria, PBR e desgaste. Evitar blocos revestidos. |
| 5. Direção artística | Referência | Bíblia prioritária. The Last of Us, RE2/4 Remake, Days Gone, Alan Wake 2, Silent Hill 2 e Metro Exodus apenas para análise de qualidade. |
| 6. Protagonista, parceiro, funcionário, sobrevivente, personagens confirmados e common/stalker/brute | Pendente de aprovação | [Créditos](ASSET_CREDITS.md). Avaliar anatomia, cabelo, rosto, mãos, pés, roupa, acessórios, UV, materiais, rig independente de hitboxes, LOD e licenças. Diferenciar além de cor e escala. |
| 7. AnimationPlayer, retarget, AnimationTree, blend spaces e IK quando adequados | Parcial | tests/verificar_personagem.gd verifica 26 nomes. Faltam avaliação de transições, deslizamento, interpenetração e alinhamento da arma. |
| 7. Respiração, caminhada frontal, lateral e de costas, sprint, arranque, parada, giro, agachar, levantar, andar agachada e mirando, mira parada e strafe | Parcial | scripts/player.gd. Testar cada direção e transição. |
| 7. Disparo, recarga, guardar arma, porta, item, rádio, gerador, coleta, cura, dano, desequilíbrio, queda e morte | Parcial | Gerador de clipes em tools/personagem. Faltam ações específicas e contato visual. |
| 7. Infectados com repouso inquieto, respiração, espasmos, marcha própria, perseguição, investigação, busca por som ou posição, antecipação, acerto e erro, dano, distração, queda e morte | Pendente | Integração verifica ruído. Falta revisar todos os clipes por arquétipo. |
| 8. i3-7100 e 4 GB, LOD, materiais compartilhados, texturas, medições comparáveis | Pendente no hardware | Mesa em software serve para imagem. Sem estimativa de FPS no PC. Comparar headless e gráfico, simulação e manual. |
| 9. Auditar, produzir, testar, registrar e continuar | Em curso | Só concluir após mapa completo, personagens distintos animados, ausência de substitutos relevantes, sistemas preservados, documentação e licenças. |

### Checkpoint 9123d7a · 28/12/2026

- 1, 3 e 8. Importação Godot 4.8 e integração headless e gráfica aprovadas nas 31 verificações por modo. Percurso contínuo e hardware real pendentes.
- 4, 6 e 7. [Comparação e seis vistas](PATRULHA_MOVIMENTO.md). Mira com arma visível e punho alinhado, repouso, corrida e agachamento exercitados. Revisar mão de apoio, cílios, transições e pés.
- 2, 5 e 9. Sem mudança de cânone ou mapa. [Referências do elenco](em-desenvolvimento/referencias-elenco.md) registradas. Sem replicação ou aprovação final.

### Arquitetura · direção aprovada em 28/12/2026

- 5. Recepção A-frame com cobertura escura próxima ao chão, madeira natural, vidraça, varanda elevada, escada, guarda-corpo e sacada. Em teste no gerador de fachadas.
- 5. Cabana 07, enfermaria e gerador com troncos, vigas e telhados de duas águas, diferenciados por função. Preservar escala, espaços transitáveis e instalações canadenses de 2003. Conferir placas e infraestrutura elétrica. Primeira passagem em revisão.
- 3 e 8. Manter portas, interiores e percurso. Testar entrada a partir do ponto de chegada e capturar dentro e fora em Main. As descrições das duas referências do usuário foram usadas sem incorporar imagens à Bíblia.

### Ampliação de escopo · 28/12/2026 às 20h01 de Fortaleza

| Trabalho | Estado | Critério de aceite |
| --- | --- | --- |
| 10. Sinalização física | Pendente | Placas de madeira em postes com travessa, escora e cordas. Nomes em inglês no mundo e UI localizada. Conferir legibilidade em TPS nas entradas e bifurcações, além de setas apontando para a rota real. |
| 11. Geografia original e mapa | Pendente | Clareira central, cabanas distribuídas organicamente, margem, cais, floresta densa e trilhas curvas conectadas. Conferir minimapa e geometria de recepção, enfermaria, gerador, Cabana 07, depósito, corredor de serviço, cabanas, lago, trilhas e extração. Visitas, bloqueios e pistas devem refletir descobertas sem revelar soluções. Não reproduzir Birdie Maps. |
| 12. Primeira exploração sem guia de pelo menos 60 minutos | Não medida | Planejar ritmo por setor, explorar pistas, puzzles, tensão, combate moderado e retornos com mudanças. Registrar tempo ativo em sessão humana inédita sem guia, descontando pausas. Não validar por simulação nem prolongar com espera ou deslocamento vazio. |
| 13. Investigação e quebra-cabeças | Pendente | Pesquisar padrões sem copiar. Protótipos dedutíveis para registros da recepção, armário por ficha e etiqueta, peças e painel abstrato do gerador, pistas AMSC, retorno por corredor/cais e múltiplas pistas na Cabana 07. Preservar a mecânica do gerador e o cânone. Verificar estados persistentes, feedback, erros, acertos, repetição e ausência de bloqueios irreversíveis. |
| 14. Atmosfera e desempenho | Parcial | Contraste quente/frio, névoa por profundidade ou altura, floresta e lago legíveis, luzes práticas com transição ao ligar o gerador, sombras seletivas. Comparar capturas e custos nas condições reais da fase. GL Compatibility, sem névoa volumétrica de Forward+, alvo de 4 GB. |

### Arquitetura e interiores · base f885f3d

Itens 3, 5, 8 e 14 em revisão. [Oito capturas e teste de entrada](ARQUITETURA_RESORT.md). Passagem física a partir da chegada e 31 verificações gráficas concluídas. Sacada decorativa e percurso completo ainda pendente. Itens 6 e 7 continuam em revisão separada.

### Rede elétrica · após 461d96e

Itens 3, 8 e 14. [Mesmo painel nas duas condições](ARQUITETURA_RESORT.md#retorno-da-energia), comando e tempos registrados. tests/energia.gd validou erro, acerto e reinício em headless e GL. Falta aferir hardware real.

### Combate, objetos e interiores · 28/12/2026 às 20h05

| Trabalho | Estado | Critério de aceite |
| --- | --- | --- |
| 15. TPS e furtividade | Parcial | Capturar postura cautelosa na vegetação alta, câmera próxima sobre o ombro, equipamento visível e HUD discreto. Conferir fluidez e peso entre exploração, agachamento, mira, disparo, recarga, equipar, guardar e combate fictício. Preservar regras e controles. |
| 16. Objetos digitais | Pendente | Revisar acabamento e encaixe da arma virtual. Faca apenas como referência estética para prop original não funcional, sem reproduzir asset de jogo ou fornecer projeto físico. Kit médico, atadura enrolada e fusível proporcionais, identificáveis e plausíveis em 2003. Registrar licenças redistribuíveis, escala e custo. |
| 17. Depósito | Pendente | Gavetas ou armários com abertura animada revelam itens guardados. Testar coleta, persistência da abertura e consumo, colisão, acessibilidade e reinício. Sem rotação, flutuação ou despejo no piso. Imagens antes e depois e teste de coleta obrigatórios. |
| 18. Interiores | Parcial | Completar móveis de recepção, equipamentos e fichas clínicas, instalações e ferramentas de gerador, objetos e pistas de Cabana 07. Testar portas, interações, luz, percurso e câmera contra paredes. [Primeiras capturas](ARQUITETURA_RESORT.md). |

### Orientação e investigação · após 987aa9e

Itens 10 e 11 parciais. [Sinalização, cais, estado de visita e minimapa](ARQUITETURA_RESORT.md#orientação-e-margem). Itens 12 e 13 em [pesquisa e planejamento de ritmo](em-desenvolvimento/ritmo-investigacao.md). Nenhum resultado de duração humana.

### Depósito · após 404a9a7

Itens 15–18 parciais. [Abertura, animação e coleta em cinco gavetas](DEPOSITO.md). Recusa com inventário cheio preservou o item. Estado em memória durante a partida. Roteiro manual atualizado. Permanecem pendentes os demais móveis, revisão de colisões em ângulos oblíquos, transições e representação das armas virtuais.

Itens 3, 4 e 12 · [Percurso contínuo](PERCURSO.md) com dois desfechos simulados e seis capturas. Oclusão na Cabana 07 pendente. Duração humana em aberto.

### Investigação após 3212708
Item 13 parcial. Diário cruza D-01/D-04 e depois D-06. Conclusões opcionais em memória. [Segunda questão](evidencias/percurso/radio.png). Teste de interface com documentos injetados em ordem inversa em tests/registros.gd, headless e gráfico, incluindo erro, cancelamento, acerto e reinício. Os dois percursos seguem independentes dessas conclusões. Restam armário, painel ampliado, outras pistas e medição sem guia.

Itens 3–4 após 990ed72 · [D-02 visível e selecionável](PERCURSO.md#revisão-do-d-02). Testados bloqueio, E, câmera gráfica e duas rotas. Entrada, gavetas e integração headless passaram. Falta cobertura das demais interações.

### Elenco após 2099eb1
Item 6 · [R04 original](evidencias/elenco/mint-original.png), [frente](evidencias/elenco/recepcao0.png) e [perfil](evidencias/elenco/recepcao1.png). Ensaio de atendimento em Main com Godot 4.8 GL Compatibility 960×540. tests/recepcao.gd compara a rotação real da cabeça aos 2 e 6 segundos. M3.1 parcial. Mão e sorriso fixos, aparelho coberto, rig superior de balcão sem locomoção, LOD pendente. Mantido o funcionário canônico da missão. [Direção e rastreio](PRODUCAO_07.md).

### Diário e interface após caa37d0
Itens 3 e 13 parciais. [Casos](evidencias/percurso/aba0.png), [Evidências](evidencias/percurso/aba1.png), [Cronologia](evidencias/percurso/aba2.png), [Mapa](evidencias/percurso/aba3.png). A, F e G têm leitura inicial. B e E conservam os cruzamentos anteriores. C compara febre em D-02/D-03 e D confronta depoimento e restrição hospitalar. Persistência só na partida. Armário físico, passagem alternativa, marcos, observatório, mala e save pendentes.

tests/dossie.gd injeta textos reais em ordem inversa parcial, verifica ausência de 00h32 antes de D-04, erro e acerto em C/D, preservação e reinício. Executado headless e gráfico. tests/hud.gd testa estados incluindo dano e mapa sob demanda, sem gravar configuração. Preferência em user://hud.cfg ainda sem teste entre reinícios. [Entrada discreta](evidencias/percurso/hud.png) e [extração sem opcionais](evidencias/percurso/lacunas.png) em percurso gráfico 960×540. Ambos os percursos headless, registros, entrada, gavetas, trilhas, energia e integração passaram. Integração ainda acusa duas instâncias ObjectDB ao sair.

### Infectados após 1d0cac6
Itens 6–7 parciais. M2 · [comum](evidencias/elenco/common-rosto.png), [stalker](evidencias/elenco/stalker-rosto.png) e [brute](evidencias/elenco/brute-rosto.png). [Queda](evidencias/elenco/brute-queda.png). Os dois novos GLBs têm 27.274 e 31.098 triângulos respectivamente, seis clipes cada. Na missão, stalker ocupa a segunda posição da cabana e brute a enfermaria. A variante rápida na trilha encurralou a policial na enfermaria no primeiro ensaio e foi retirada de lá.

tests/contato.gd em Main com os três atores deslocados para a entrada em condições comparáveis, alvo parado, afastamento antes do contato, reaproximação, dano único de 18/14/28 e queda. Headless e GL Compatibility passaram. O atraso de contato segue a animação. A queda ainda combina rotação do corpo e pose do esqueleto. Faltam refinamento da pele, roupa do comum, expressões, contato com solo, LOD e equilíbrio com jogadores. Regressão de integração 31/31. Percurso gráfico com resgate e alternativo headless chegaram a seis documentos e 100 de vida, indicando necessidade de conferir dificuldade sem guia.

### Chegada e enfermaria após 33a9fca
M3 parcial. [Chegada](evidencias/elenco/dupla.png) e [uniforme do parceiro](evidencias/elenco/parceiro.png). O parceiro percorre dois metros, olha para a recepção e permanece na entrada. Sem acompanhamento pelo resort ou identidade inventada. [Cortina antes](evidencias/elenco/cortina-antes.png), [paciente sentado](evidencias/elenco/paciente.png) e [perfil](evidencias/elenco/perfil.png). Abertura central libera a maca. A animação move cabeça, tronco e braços no esqueleto com mãos sobre as coxas. Faltam expressão, ferimento visível e revisão de contato.

tests/dupla.gd em Main, headless e gráfico, e tests/pose_paciente.gd com duas pernas em quatro instantes. Regressão headless de entrada, gavetas, trilhas, energia, protagonista, contato, registros, dossiê, HUD, integração e percursos passou antes do último ajuste de mãos. Rig de NPC com cabelo curto e uniforme reaproveita fontes CC0 já registradas, variantes paciente e parceiro no gerador Blender.

### Chegada após 088f32e
Itens 5, 8, 10 e 11 parciais. [Prancha no caminho](evidencias/percurso/prancha.png) e [consulta pelo diário](evidencias/percurso/mapas.png). tests/mapa_visitante.gd caminha desde a chegada e usa E. Planta gerada por tools/ambiente/mapa_visitante.py com Inkscape, a partir dos sete setores e das rotas do minimapa. A costa é aproximada. Placas de depósito unificadas em STORAGE. Reavaliar ao criar hotel e corredor. Árvores de outono, folhagem e folhas caídas em dois MultiMeshes, 15 troncos com colisão. Sem novas texturas de terceiros.

tests/custo_entrada.gd em Main pausada, sem UI, Godot 4.8 Compatibility llvmpipe 960×540. Oito quadros após três de aquecimento por janela. Com os dois lotes, 287,78 e 262,92 ms por quadro, 1024 chamadas e 368.578 primitivas. Sem os lotes, 262,49 e 265,90 ms, 1022 chamadas e 304.978 primitivas. Pico do alocador estático do motor de 98,49 MiB, sem representar o processo inteiro. Amostra curta e variável, sem estimativa de FPS na HD630.

### Sombras após cae1823
Item 8 parcial. [Opção na pausa](evidencias/percurso/pausa.png). Padrão preservado em 60 m, dois intervalos. Opcional ortogonal a 23 m. tests/preferencias.gd gravou em processo headless com -- gravar e reabriu em processo gráfico com XDG_DATA_HOME=/tmp/deadcase-qa. HUD e sombra restaurados.

tests/custo_entrada.gd -- sombras com o cenário completo a 960×540, llvmpipe. Padrão 295,05 e 360,54 ms, 1.024 chamadas e 368.578 primitivas. Econômico 247,64 e 269,52 ms, 600 chamadas e 270.197 primitivas. Mesmas janelas curtas da medição de outono. Não mede 720p, memória total ou desempenho de hardware real.

### Caso C após ed1856d
[Armário](evidencias/percurso/armario.png), [aberto](evidencias/percurso/armario-aberto.png), [coleta](evidencias/percurso/armario-vazio.png). tests/armario.gd posiciona a policial na enfermaria e congela IA. E sem pistas, D-03 antes do D-02, erro, acerto, abertura, coleta de uma atadura, estrutura preservada e aviso encerrado. Headless e gráfico passaram. A ficha física é cenográfica. Texto acessível pelo D-03. A gaveta é opcional. Ambas as rotas headless mantêm os seis documentos.

### Caso E após fb22671
[Reconstrução no rádio](evidencias/percurso/radio-painel.png) e [sequência](evidencias/percurso/radio-sequencia.png). tests/radio.gd em Main, headless e gráfico, posiciona a policial junto ao aparelho. E sem energia não transmite. Com energia, transmite mesmo sem as duas pistas. D-06 antes de D-04, erro, Esc, retomada, quatro associações e dedução da última chamada. O horário das 00h14 não substitui o das 00h32. Autoria desconhecida. O percurso alternativo também usa E no rádio, cancela e segue até a extração. A clareira conserva a solicitação de resgate da missão original. Sem trancar a saída por enigma opcional. Prólogo revisado sem afirmar desaparecimentos.

### Menu após 3160f64
[Abertura](evidencias/percurso/abertura.png), [configurações](evidencias/percurso/ajustes.png) e [créditos](evidencias/percurso/creditos.png). tests/janela.gd renderiza o lago de Main por uma janela própria em 1280×720. tests/menu.gd verifica limites da janela, créditos, Esc, início por Enter e configurações na pausa em headless e GL. Idioma, remapeamento, áudio e acessibilidade ampliada pendentes.

### Retomada após 25f6202
[Continuar](evidencias/percurso/continuar.png) aparece com checkpoint v1 válido. [Pausa](evidencias/percurso/pausa.png) permite salvar no chão, retomar e confirmar retorno ao menu. Arquivo temporário conferido antes de substituir o slot. Testes menu e checkpoint passaram headless e GL, incluindo gravação e leitura em processos distintos, recusa de arquivo truncado, gavetas aberta e vazia, uso de fusível, porta, remoção de inimigo morto, inventário, caso C, posição e retorno depois de morrer. Não se persistem quadros de animação, busca transitória da IA ou cadáveres. Chaves de objetos na cena usam nomes únicos, que devem permanecer estáveis. O salvamento é manual.

### P0/P3 • Reserva e acesso de serviço
A etiqueta P-01 e D-01 permitem abrir a gaveta e retirar a chave. Pela entrada de serviço é possível atrair o stalker para fora e soltar a trava por dentro. Em Godot 4.8 headless, tests/percurso.gd com e sem -- alternativo chegou à extração com seis documentos e decisões opostas. Interações próximas parcialmente diretas. Integração 34/34, dossie, registros e radio passaram. Checkpoint em dois processos restaurou A/C/F/G e após morte. Rejeitou fontes trocadas, repetidas e incompletas e aceitou legado simulado. F/G têm deduções documentais, faltam vestígios de campo e objetos pessoais. Falta cruzar as rotas com depósito antecipado e validar manualmente.

### P2/P5/P7 • Resgate e gerador em revisão
- [Base](evidencias/servico/base-clareira.jpg) e três vistas da mesma operação antes de acionar a extração, sem HUD ou modal, em [clareira](evidencias/servico/clareira.jpg), [veículo](evidencias/servico/veiculo.jpg) e [baliza](evidencias/servico/sinal.jpg). Câmeras de inspeção. Permanecem piso plano, bordas vazias, vidro opaco e falta desgaste. Balizas decorativas sem colisão.
- [Gerador anterior](evidencias/servico/base-gerador.jpg), [painel TPS](evidencias/servico/gerador.jpg) e [detalhe](evidencias/servico/maquinas.jpg). Ordem auxiliar antes do principal legível na placa. Falta integrar tubulação e bancada. [Reserva](evidencias/servico/base-reserva.jpg) escura e [serviço](evidencias/servico/servico.jpg) vigiado. Arte pendente.
- [Regressões](evidencias/servico/regressao.txt) em Godot 4.8 com --headless --fixed-fps 30 --script tests/percurso.gd, combinando após -- os argumentos cedo (depósito primeiro) e alternativo (serviço). 4/4 antes do acabamento final do gerador. A primeira alternativa gráfica morreu na enfermaria. O teste passou a responder a bloqueios físicos com comando de combate. [Repetição gráfica](evidencias/servico/grafico.txt) com --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/percurso.gd -- /tmp/final07/ alternativo (criar pasta). Mesa llvmpipe, render só nas capturas. Interações por proximidade parcialmente diretas, sem medição de FPS ou playtest humano. Aviso de VSync e vazamentos ObjectDB em parte dos testes headless.

P7 • Repetição final das quatro rotas após acabamento do gerador e restrição do comando de combate do teste a bloqueios por infectados. Quatro saídas com código zero, seis documentos e extração. Resultados anexados ao log de regressão.

### P1 • Comparação em Main
[12 capturas, licença, hashes e reprodução](evidencias/rocketbox/README.md). Candidata Security_Female_01 em laboratório, preservando personagem ativa. Corrigida sobreposição na flexão, sem aprovação estética. Próximo teste com retarget de locomoção, mãos e pés, antes de adaptar uniforme ou replicar.

P1 • [Uniforme e quatro movimentos em Main](evidencias/rocketbox/README.md). Candidata isolada, sem mudança na personagem ativa. Piso corrigido por malha, contato horizontal, mãos, material e equipamento pendentes. P7 sem medição de FPS por captura pausada.

P2 • Segunda revisão da clareira. Pistas de rodagem, lama e transição de folhiço em shader Compatibility, onze abetos com colisão no perímetro. [Aberta](evidencias/servico/chuva-clareira.jpg), [veículo](evidencias/servico/chuva-veiculo.jpg), [baliza](evidencias/servico/chuva-sinal.jpg). Percurso gráfico de serviço com seis documentos e extração. Reavaliar brilho e custo em hardware real.

### P1/P7 • Recepção e ameaça
- Na recepção o funcionário [ficava de costas](evidencias/elenco/movimento/verso.jpg). Agora o esqueleto olha [à esquerda](evidencias/elenco/movimento/olhar-1.3.jpg), [à direita](evidencias/elenco/movimento/olhar1.3.jpg) e [retorna](evidencias/elenco/movimento/olhar5.0.jpg) sem oscilar o corpo inteiro. Ainda faltam expressão facial e uniforme próprio.
- Stalker [investiga o som](evidencias/elenco/movimento/infected_walk.jpg) e [corre ao avistar](evidencias/elenco/movimento/infected_run.jpg). Ritmo conforme deslocamento físico. Testes de cena isolam estímulos reposicionando o jogador. Em Godot gráfico usar --fixed-fps 30 --script tests/olhar.gd -- /tmp/olhar ou tests/marcha.gd com pasta criada.
- [Reteste](evidencias/elenco/movimento/testes.txt) com as quatro rotas em Main, 34 verificações, contato das três classes, paciente sentado e retomada entre processos e após morte. Pendente comparar novos modelos candidatos em movimento e verificar leitura na escuridão.

### P2/P5/P7 • Bancada de comunicações
[Reserva](evidencias/servico/posto-reserva.jpg) e [rede](evidencias/servico/posto-rede.jpg). Visor acompanha generator_changed. Teste de energia verifica desligamento, reativação e reinício. Checkpoint valida o canal após carregar e morrer. Corrigida referência ao visor anterior detectada no log mesmo com retorno zero. Quatro rotas passaram com o modelo antes da correção de conexão. Integração, rádio, energia e checkpoint repetidos após a correção. Armários do posto são cenário, D-06 e rádio mantêm interação.

[Log](evidencias/servico/posto.txt) do ensaio isolado com Godot 4.8 --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/energia.gd -- /tmp/posto/ posto (criar pasta). Em llvmpipe, 8 quadros por etapa após 3 de aquecimento, 251,875 e 254,875 ms/quadro, 320 e 321 chamadas. Pico RSS do processo 935452 KiB medido por resource.getrusage(RUSAGE_CHILDREN) em processo Python exclusivo. Câmera fixa e software. Meta de 33,3 ms não verificada na HD630.

P0/P1 • [Piloto jogável via Main](evidencias/rocketbox/jogavel/README.md), sete vistas por versão, correção parcial de apoio por IK e equipamento ligado à palma. Persistem deslizamento, dedos e transições para ações não transferidas. Quatro rotas após 2b27562 sem erros no console. Sem alteração na personagem padrão.

### P2/P3/P5 • Efeitos pessoais e registro de campo
[Balcão de reservas](evidencias/interiores/reservas.jpg), [enfermaria](evidencias/interiores/enfermaria.jpg), [mesa da Cabana 07](evidencias/interiores/cabana.jpg) e [bagagem](evidencias/interiores/bagagem.jpg). Mobília e iluminação em revisão. As frentes inferiores são decoração. O armário 07 contém uma [gaveta fechada](evidencias/interiores/fechada.jpg) que [revela o caderno](evidencias/interiores/aberta.jpg). E abre, E examina. O objeto permanece guardado, o diário registra [P-02](evidencias/interiores/diario.jpg) e permite reler P-01 e P-02. O indício opcional reforça o contexto de G sem identificar nenhum estudante ou alterar a condição de extração. O checkpoint registra abertura e leitura separadas. Ausência do campo em saves anteriores significa caderno não lido.

Em Godot 4.8 --resolution 1280x720 --fixed-fps 30 --script tests/interiores.gd -- /tmp/interiores (criar pasta), o ensaio posiciona a policial no armário com IA suspensa e usa a seleção real e ações de interação. As câmeras de inspeção documentam os objetos. Verificar manualmente o acesso em combate, ângulos TPS e o contraste em monitor real.

P0/P7 • [Logs da bateria](evidencias/interiores/regressao) com GODOT=/caminho/godot bash tests/rotas.sh. Pasta temporária exclusiva sob /tmp/deadcase-qa. Quatro rotas, gravação/continuação em processos distintos, energia, rádio, integração, interiores, gavetas, armário, registros e dossiê. Logs verificados mesmo com retorno zero. A integração para o áudio e aguarda a liberação pelo mixer real ao encerrar o teste acelerado.

### P1 • Continuidade do piloto
[Comparação na Main](evidencias/rocketbox/acoes/comparacao.jpg) e [amostras](evidencias/rocketbox/acoes/piloto.txt). Mesmo comando de patrulha_jogavel com qa. O piloto permanece opcional. Passou de quatro a quinze clipes, com corrida rápida, espera agachada, recarga e interação. Ações de combate, reação e morte transferidas ainda precisam de revisão individual. O teste chama a recarga real com reserva de teste, e aciona o temporizador visual da interação diretamente. A cadência usa deslocamento real e o braço segue a inclinação da câmera. Nas transições o blend caiu de 160 para 120 ms em movimento e 75 ms em ações. Deslocamento horizontal por par próximo ao chão 85 mm com correção contra 138 mm sem ela, em 23 pares gráficos. Antes havia 91 mm corrigidos em 32 pares. A amostragem mudou com os clipes, não demonstra eliminação do deslizamento. O piloto já não troca de malha durante essas ações.

### P7 • Margem do lago
Lab04 reproduzido com Blender 4.3.2 por tools/ambiente/rochas_lago.py. A cena usa 13.885 triângulos por conjunto no lugar de 63.127 e conserva 32 transformações, materiais e colisões. [Antes](evidencias/lago/rock_moss_set_01_1k.jpg), [depois](evidencias/lago/margem.jpg), [medição](evidencias/lago/medicao.txt). Godot 4.8 --resolution 1280x720 --fixed-fps 30 --script tests/custo_lago.gd -- /tmp/lake07 (criar pasta). Main pausada, câmera da margem, 4 aquecimentos e 12 frames por etapa ABBA. Primitivas 529951 → 439795, chamadas 398 nas duas versões, média 401,4 → 367,1 ms/quadro em llvmpipe. Recursos das duas versões carregados para comparação. Não extrapolar para HD630. Conferir a silhueta de perto no hardware alvo.

### P6 • Arquivo Pinewood
[Abertura](evidencias/menu-v2/abertura.png), [ajustes](evidencias/menu-v2/ajustes.png) e [créditos](evidencias/menu-v2/creditos.png). Gradiente sobre a janela original, hierarquia e foco por faixa âmbar com pictogramas próprios. Bandagem, munição, arma e chave 07 deixam de compartilhar ícone genérico. Godot 4.8 Compatibility 720p, tests/menu.gd com saída de imagem redirecionada e perfil separado. [Log](evidencias/menu-v2/final.txt) de Enter, Esc, páginas e retorno. Idiomas, remapeamento, áudio e navegação completa por controle seguem pendentes.

### P1 • Elenco em prova
[Seis candidatos em doze poses](evidencias/rocketbox/elenco/README.md) na Main com 80 ossos cada. Ajustada a posição de teste do paciente na maca. O traje escuro do brute ainda se confunde com o parceiro. Adoção bloqueada por arte, contatos e transições.

### P2/P3/P5 • Curva norte
[Quatro marcas](evidencias/trilha-norte/trilha.jpg) em um MultiMesh original na curva entre o gerador e a extração. Examinar com E adiciona P-03 ao mapa e ao [diário](evidencias/trilha-norte/diario.jpg). Pista opcional, sem autoria, data ou equivalência comprovada com o ruído de 01h06. F ainda exige D-04 e D-06. Teste gráfico tests/trilha.gd na Main com IA parada e câmera de inspeção. [18 execuções headless](evidencias/trilha-norte/rotas.txt), quatro percursos, restauração P-03 e leitura de slot sem os novos campos. F ainda carece da reconstrução espacial completa.

### P1 • Recarga e gaveta na Main
[Quatro comparações](evidencias/rocketbox/coleta/README.md) com recarga por evento e coleta do fusível por duas entradas de interação. [20 execuções](evidencias/rocketbox/coleta/rotas.txt) sem erros detectados pelo script. Aproximação ao puxador, apoio dos pés e transição para o coldre pendentes.

### P1 • Apoio e alça
Piloto isolado com preservação de fase entre passadas, preparação do primeiro quadro e ajuste do tronco e braço esquerdo. [Main gráfica](evidencias/rocketbox/apoio/piloto.txt), 30 pares perto do piso, deslocamento horizontal médio de 94,3 para 24,3 mm com correção no mesmo ensaio. A amostragem mudou em relação ao lote anterior. [Alça](evidencias/rocketbox/apoio/piloto216.jpg) com erro da palma abaixo de 1 mm no quadro 216 após inclinação e IK. Contato inicial e dedos ainda em análise.

### P1 • Elenco opcional na Main
Rodar godot --script tests/patrulha_jogavel.gd -- elenco para o conjunto e abrir a Main normalmente para a versão de produção. Mirror acompanha os clipes dos atores originais, inclusive a velocidade de ataque. O controlador oculto mantém o relógio do dano. Seis modelos e sete instâncias, duas de common. [Comparação TPS](evidencias/rocketbox/apoio/contato.jpg) e [contato e esquiva](evidencias/rocketbox/apoio/contato.txt). O teste posiciona sucessivamente os três infectados na entrada. O uniforme escuro ainda confunde o brute e o parceiro. O golpe usa jab genérico, sem validação de sincronia no quadro de impacto. Custo de dois rigs por ator inviabiliza promover este modo sem otimização.

### P2/P3/P6 • Marcas de campo
O mapa desenha a passagem a partir da descoberta da porta Service07 e marca as origens de P-01, P-02 e P-03 por coordenadas dos objetos. A mesa preserva a referência quando a chave sai da gaveta. tests/trilha.gd verifica ausência antes da descoberta e posição após leitura. tests/checkpoint.gd confere os três pontos após carregar. [21 execuções](evidencias/rocketbox/apoio/rotas.txt) com quatro rotas. Reconstrução interativa do trajeto F pendente.

### P3 • Reconstrução F
[Traçar rota](evidencias/trilha-norte/rota.jpg) aparece em Casos após cruzar D-04 e D-06 e encontrar P-03, em qualquer ordem. A escolha errada conserva o traçado. O teste de checkpoint aciona a interface, salva após a curva, restaura e completa a hipótese até a clareira. Campo route_step opcional nos slots v1 anteriores. Sem bloqueio de extração nem autoria atribuída.

### P3/P5 • Etiqueta P-04
A [mala existente](evidencias/interiores/bagagem.jpg) permite ler a etiqueta pela interação normal. G compara FIELD TRIP com a capa apenas quando as duas peças foram inspecionadas. A evidência continua opcional, sem vínculo entre proprietário, Sam ou V-07. [Regressão F/G](evidencias/trilha-norte/regressao-fg.txt) nas duas ordens, restauração de quatro marcadores, rota parcial, morte e quatro percursos completos.

### P7 • Memória do ensaio
[Linux, Godot 4.8 headless, quatro processos em ordem ABBA](evidencias/rocketbox/apoio/memoria.txt). tests/memoria_piloto.py usa wait4 por processo. Média dos picos RSS da base 433,9 MiB e do piloto com elenco 513,7 MiB, acréscimo de 79,8 MiB incluindo os rigs originais mantidos. Sem renderização, VRAM ou inferência de FPS. O custo inclui carregamento e conversão dos GLBs.

### P1/P7 • Esqueleto único no piloto
O modo elenco substitui as instâncias antigas durante a instalação na Main. Um Skeleton3D por ator conferido em execução. A IA recebe os clipes adaptados à duração anterior. O bruto ganha postura assimétrica na marcha e tecido de alta visibilidade desgastado. [Comparação TPS](evidencias/plantao/elenco.jpg) e [ataque e esquiva](evidencias/plantao/ataque.txt) com tests/contato.gd. Em [quatro processos headless](evidencias/plantao/memoria.txt), média de picos RSS de 435,6 MiB na base e 494,3 MiB no piloto, anteriormente 513,7 MiB. Os originais ainda são instanciados durante o carregamento. Revisar o início dos golpes e o custo gráfico antes de adotar.

### P2/P4/P5 • Plantão e resgate
[Posto de D-06](evidencias/plantao/plantao.jpg) com prancheta, receptor e foco local de alcance curto. [Maca](evidencias/plantao/maca.jpg) com colisão a oeste do ponto de extração. [Chegada](evidencias/plantao/chegada.jpg), [clareira](evidencias/plantao/clareira.jpg) e [vista oeste](evidencias/plantao/resgate.jpg) antes de interagir, sem HUD, em tests/plantao.gd. [Mira](evidencias/plantao/mira.jpg) na base e no piloto com o mesmo acessório da gaveta. [Base](evidencias/plantao/base.txt) com alinhamento 1,0 e [piloto](evidencias/plantao/piloto.txt) com IK na palma de apoio em dois instantes. Essa medida não valida o contato dos dedos durante as transições. Godot 4.8 Compatibility 720p llvmpipe. Exportação Blender sem compressão Draco, indisponível no ambiente.

### P0/P3/P6 • Regressão do lote
[23 execuções](evidencias/plantao/rotas.txt) com as quatro rotas, os dois desfechos do sobrevivente, 34 verificações de integração, salvamento e retomada de F/G, morte, gavetas, HUD e diário. O teste de plantão em headless verifica a presença dos nós. As imagens são da execução gráfica separada.

### P5 • Exterior Service Pistol
[Antes acima e Poly Haven abaixo](evidencias/alas/servico.jpg). Main em tests/patrulha.gd com a mesma câmera e perfil. Punho a 0,085 m do pivô e alinhamento 1,0 em ambas. Nova superfície estática compartilhada pela mão e gaveta. Fonte em ASSET_CREDITS. Mantido o controle e o ícone.

### P0 • Estabilidade da rota na primeira onda supervisionada

| Auditoria | Revisão na Main | Estado |
|---|---|---|
| D01 | ab5d064. A personagem antes alcançava x=-42,50 andando e saltando pelo cais. Com o contorno, chegou à ponta e parou em x=-36,94. A margem lateral também bloqueou o avanço. [TPS](evidencias/p0-supervisionado/cais-tps.jpg) e [log gráfico](evidencias/p0-supervisionado/fis-grafico.log). | Implementado, sem aceite humano. A leitura do limite lateral segue em revisão visual. |
| D04 | 117d078. Banner e mapa consultam os mesmos limites XZ. [Onze posições com HUD real](evidencias/p0-supervisionado/setores.log), incluindo a trilha entre depósito e enfermaria e retorno ao depósito. | Implementado, sem aceite humano. |
| D05–D07/D09 | 03151fc. Objetivo recalculado pelas flags da operação, inclusive ao carregar v1. Fusível, decisões e documentos podem chegar em ordens distintas. A extração exige chamada do rádio energizado. [HUD na Main](evidencias/p0-supervisionado/radio-tps.jpg) e [log gráfico](evidencias/p0-supervisionado/estado-grafico.log). | Implementado, sem aceite humano. D01 e D04 não encerram A01–A03. |

O lote integrado passou em 26 execuções no Godot 4.8, com quatro rotas completas, 34 verificações de integração, compatibilidade v1 e retomada após morte. [Regressão](evidencias/p0-supervisionado/rotas.log).

A01 • Teste em Main com mira ativa junto à parede oeste da Cabana 07. A distância da câmera ao jogador mudou de 3,14 m para 1,78 m e voltou a 3,11 m. [Captura](evidencias/p0-supervisionado/camera-tps.jpg) e [medição](evidencias/p0-supervisionado/camera-grafico.log). Sem alteração no controlador de câmera neste lote. A02/A03 e outros ângulos permanecem abertos.

### P1 funcional/P4 • Passada e perda de contato
- A04/B01, cca1a10. A Main conserva a fase entre caminhada, corrida e marcha agachada, apenas entre ciclos. O teste por input mediu erro circular de 0,194 antes e 0,035 depois na transição caminhada → corrida. [TPS](evidencias/p4-supervisionado/marcha-tps.jpg) e [log](evidencias/p4-supervisionado/marcha-grafico.log). Pés e recarga do modelo ativo seguem pendentes. O ativo não possui clipe UAL de recarga.
- C06/C08, 541d5c8. Após perder contato em ATTACK, o infectado entra na busca existente. Na Main, o ataque iniciou por aproximação. A oclusão foi preparada reposicionando a jogadora atrás da recepção com a porta fechada. Antes entrava em IDLE, depois ficou em SEARCH. O contato foi cancelado e a vida preservada nos dois casos. [Encontro](evidencias/p4-supervisionado/encontro-tps.jpg) e [log gráfico](evidencias/p4-supervisionado/ia-grafico.log). Contorno de obstáculos e encontro contínuo com inputs do início à fuga continuam abertos.

Regressão integrada em Main padrão com [29 execuções](evidencias/p4-supervisionado/rotas.log), quatro percursos e 34 verificações de integração. QA leu os logs e os diffs. Não há validação física de FPS ou do ritmo da operação.
