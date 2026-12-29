# DEAD CASE — Manual de produção narrativa de estúdio
## Da ideia da autora ao jogo jogável, cinematográfico e testado

> **ADORMECIDO — decisão de Pablo, 28/12/2026, 23h25 (Fortaleza).** Preservar integralmente este material para uma etapa futura, sem ampliar, produzir, gravar ou implementar suas propostas, nem exigir sua leitura na produção atual. Reativação somente por pedido explícito do humano; mudanças de cânone dependem da revisão da autora original e do coautor. A Operação Cabana 07 e P0–P7 continuam ativos com o cânone confirmado, seus casos/puzzles, arte, mecânicas e UX.

**Pesquisa aplicada — 28/12/2026, Fortaleza.** História original: autora do projeto; Pablo Inácio: coautor. Proposta de método, não autorização para expandir a fase. Base: [tratamento V4](2026-12-28-tratamento-cinematografico-v4.md), [campanha V2](2026-12-28-campanha-narrativa-v2.md), [P0–P7](../planos/em-execucao/2026-12-28-cabana07-prioridades.md). Nenhuma implantação ou gravação contratada.

## 1. O que os estúdios realmente fazem

Um roteiro de cinema não é um roteiro de jogo pronto para implementar. O roteiro descreve o que vemos e ouvimos; o design narrativo traduz a intenção em ações do jogador, estado de mundo, diálogo condicionado, pistas, escolhas e consequências. Direção cinematográfica converte cenas selecionadas em enquadramentos, interpretação, edição e som. Produção controla dependências e custo. QA verifica todas as rotas, não apenas a versão ideal da história.

| Estúdio / pesquisa primária | Processo observado nas fontes | Solução adaptada para Dead Case |
| --- | --- | --- |
| Naughty Dog — The Last of Us Part II, Uncharted | Escritores e designers desenvolvem história e mecânicas juntos. No flashback do museu trabalharam do outline ao blockout 3D, improvisação, iteração, design final e playtest/polish. | A autora e Pablo revisam a cena enquanto a Cabana 07 é jogável. Uma sequência curta de recepção demonstra a relação entre diálogo, gesto e investigação. Não esperar produzir todo roteiro para testar uma sala. |
| Naughty Dog — cinematics | Planejamento, texto, interpretação, captura, edição, scripting, animação, luz e arte em lotes; material narrativo pode ser reconformado enquanto o jogo muda. | Gravar guia simples e storyboard/previz com personagens provisórios; testar encenação; só depois animação e voz finais. Não gastar esforço em sincronização labial antes de fechar modelo, fala e duração. |
| Remedy — Alan Wake 2 | A narrativa linear pode ser interativa com mecânicas de exposição e expressão. Missões iteram puzzles, história e combate; uma campanha pode ter entradas/saídas fixas e ordem interna variável. | Todo mistério tem gesto investigativo e resultado no mundo. Entrada e extração convergem; ordem das pistas e consequências podem variar. Diálogo nunca revela informação que o jogador ainda não encontrou. |
| Capcom — Resident Evil 7 | Processo de concepção, produção e postmortem para voltar aos pilares do terror; equipe de áudio desenvolveu meios de implementar sons e atmosfera de maneira eficiente. | Definir três pilares (investigar, temer, cuidar), medir cada segmento da fase. Som do gerador, ambiente, ruído de ameaça e segurança são cue de gameplay, não enfeite. |
| Campo Santo — Firewatch | Sistema de fala dirigido por dados, com interrupções e conversas que retomam, desenvolvido junto do jogo por equipe pequena. | Parceiro deve falar em exploração e silenciar em ameaça, pausa ou leitor. Prioridade de falas e retomada de informação essencial; não gravar 300 linhas antes de provar o sistema. |
| inkle — Heaven's Vault e 80 Days | Desenvolvimento orientado por roteiro interativo e prototipagem. Cenas flexíveis são testadas isoladamente; lógica protege a continuidade em descoberta não linear. | Prototipar conversas em texto/fluxograma e enumerar estados antes de animar; escolhas convergem nos mesmos hubs. Investigações opcionais não quebram a trama principal. |
| Telltale | Processo de edição narrativa e integração com ferramenta de autoria, acompanhamento e engine; separar responsabilidade criativa da tradução de história para interação. | Identificadores estáveis de cena e fala, dados com estados, revisão em Git. Uma planilha simples é suficiente para começar. Sem comprar plataforma ou trocar Godot. |
| Eidos-Montréal / BioWare | Teste cedo em engine, arquivos de fala/localização organizados e QA incorporado a roteiro, voz e cinematics para evitar refazer material caro. | Planilha PT-BR/EN, voz guia com permissão, QA de estados antes de gravar áudio final, testes estáticos e em jogo. |
| Pixar / cinema | Revisar ideia e cena, trabalhar visualmente, coordenar layout, animação e luz; a pipeline deve preservar a colaboração sem sobrescrever trabalho. | Adotar storyboard original e animatic/previz; a imagem de um plano só é final quando passa pelo estado de jogo real. Não copiar custos, ferramentas complexas ou escala dos filmes. |

**Minha síntese:** para Dead Case, a combinação mais útil é Naughty Dog (história e gameplay em conjunto) + Remedy (investigação jogável) + Campo Santo/inkle (ferramentas leves e lógica narrativa) + Capcom (horror e atmosfera). Cinema empresta atuação, ação visual, enquadramento e montagem; não impõe filme passivo a cada dez minutos.

## 2. Avaliação honesta da V4 atual

A V4 de 30 cenas é um **tratamento**: explica a história, objetivos dramáticos, falas propostas e ritmo. É material para a sala dos autores, não um shooting script, roteiro final de localização ou especificação de missão. Um estúdio não entregaria a V4 diretamente para animadores, atores ou programadores como se nada faltasse.

**Pontos fortes:** tema próprio (apagamento dos nomes), primeiro e último momento em eco, personagens com objetivos distintos, atos e reviravoltas sem necessidade de dez mapas novos, casos A–O e finais modulares.

**O que falta:** aprovação do cânone novo pelos autores; sequência exata de estados e cenas; encenação e variações de falas; representação inequívoca de prova/relato/hipótese; localização e contexto de fala; estimativas de custo separadas de tempo de gameplay; storyboard, previz, teste cego e validação em engine. V4 ainda deixa abertos nomes, província, destino de Sam e detalhes de Albert. O texto não autoriza preenchê-los automaticamente.

**Risco mais importante:** transformar cada uma das 30 cenas num filme obrigatório. A ambição cinematográfica deve aparecer também na caminhada, na direção de luz, em gestos de NPC, em objetos e nos silêncios. Não fazer cenas caras para preencher duração. Somente a Cabana 07 está em produção; sete capítulos são hipótese de campanha a revisar.

## 3. Pipeline proposto: 9 etapas e entregáveis

### G0 — Sala de roteiro e fonte da verdade
- Logline, tema, público e pilares; ficha de cada personagem (desejo, medo, contradição, arco), linha do tempo oficial e registro de fontes.
- Autor(a) e coautor analisam estrutura. As IAs pesquisam, propõem e apontam incompatibilidades, mas não aprovam o próprio cânone. Registro de decisão: número, premissa, alteração, motivo, envolvidos, data e versão.
- **Aceite:** eventos essenciais têm causa; dúvida de cânone recebe status ABERTO. Não confundir Amy e a policial, V-07 e Sam, 00h14, 00h28 e 00h32.

### G1 — Beat sheet (mapa das batidas)
- Cada beat é uma mudança no que o jogador sabe, teme, quer, pode fazer ou sente. Cartões pequenos em ordem, colocados por capítulo, setor, janela ficcional e intensidade.
- Conectar plantio, revelação e consequência. Toda virada deve possuir sinais anteriores e toda escolha grande precisa de consequência visível.
- **Aceite:** o roteiro pode ser contado em 10 minutos sem contradições; cada cena tem função e saída. Se remover uma cena não muda nada, condensar ou cortar.

### G2 — Roteiro interativo e design de missão
- Cabeçalho INT/EXT, lugar, época, personagens, objetivo, ação e fala. Anexar ID, condições de entrada, loop, prioridades de fala, estados, alternativas, resultado e retorno ao controle.
- Converter batidas em “explorar → observar → deduzir → decidir → consequência”. Delimitar obrigatórios, opcionais e rotas convergentes. Descrever punição e recuperação sem perder evidência.
- **Aceite:** todas as rotas chegam a um estado válido, e fala crítica não depende de ordem arbitrária.

### G3 — Storyboard, animatic e previz (pré-visualização)
- 6–10 quadros para cada cinematic-chave; em seguida uma sequência temporizada de planos em 2D ou no Godot com formas provisórias. Acrescentar fala guia, som ambiente e transições. Versões numeradas, tempo real medido.
- Level designer testa o corredor, distância, acessos e enquadramentos antes de arte final; roteirista pode revisar uma fala depois de experimentar o espaço.
- **Aceite:** compreensão sem monólogo; personagem cabe na câmera, sem colisão ou geometria impossível; retorno TPS testado. Se a cena funciona melhor jogada, reduzir cinematic.

### G4 — Graybox jogável e narrativa em dados
- Aproveitar cena e sistemas atuais, criar somente o estado/trigger mínimo necessário. IDs imutáveis. Texto e traduções separados das condições e ações; testes primeiro em texto e depois no jogo.
- A direção de câmera e o áudio são temporários. Usar sistemas existentes em vez de nova engine narrativa.
- **Aceite:** duas rotas completas e retomada do checkpoint; interação, pausa, morte, cancelamento, ordem inversa, erro e skip coerentes. P0 vem antes de alterações de estado e P1/P2 continuam a prioridade de acabamento.

### G5 — Produção de performance e assets
- Após aprovação da encenação, quebrar cada plano em necessidades: personagem/rig, prop, clipe, mão, olhar, postura, cenário, luz, áudio, UI e dependências. Revisar roteiro com intérpretes; leitura de mesa e improvisação controlada.
- Para equipe pequena: filmar referência própria autorizada por celular; animações licenciadas e edição no Blender; camadas de expressão simples; áudio guia gravado pelos participantes com consentimento, sem clonar voz de artista. Só gravar voz final após consolidar linhas, contexto e variantes.
- **Aceite:** animação sem pés escorregando, interseção de mãos e objetos, poses distorcidas; atuação compreensível com som desligado e informação compreensível por legenda. Todos os assets com licença e fonte registrados.

### G6 — Montagem, luz, mix e integração
- Editar plano a plano dentro do jogo. Ajustar áudio e luz ao enquadramento real e ao estado do cenário; usar tempo de reação e silêncio. Legendas com nomes, sons úteis e tamanho ajustável. Áudio original/licenciado, não trilha de outros jogos.
- Transição para câmera TPS sem salto de posição, olhar ou input preso. Skip e final normal aplicam a mesma consequência autorizada, exatamente uma vez.
- **Aceite:** renderização estável, nenhuma fala concorrente com informação crítica, sem bug ao interromper. Medir p95/frame e memória do dispositivo alvo; não vender FPS simulado como resultado físico.

### G7 — Alfa narrativa, edição e playtest
- Rodadas por necessidade: clareza sem voz final, causalidade, emoção, ritmo, acessibilidade, diversidade de rotas. Registrar comentários por ID, minuto, build e severidade. QA acompanha desde a primeira versão, não só ao final.
- Uma pessoa nova joga sem guia; depois responde a perguntas sobre o que viu, por que tomou decisão, relação com o personagem, o que suspeita e o que sabe. Não ensinar a resposta durante a sessão.
- **Aceite provisório:** em amostra inicial de cinco jogadores, pelo menos quatro devem distinguir os pedidos de rádio e entender que o autor da chamada anônima segue desconhecido; sem softlock em quatro rotas automatizadas, mantendo testes existentes. A amostra é diagnóstica, não validação estatística.

### G8 — Travar conteúdo por lote e entrega
- Autor(a)/Pablo revisam mudança de história; líder técnico aceita integração, QA verifica regressões, arte/áudio conferem apresentação. Só então marcar lote aprovado; fazer retakes pontuais com registro quando houver mudança necessária.
- Nomear versão e SHA, anexar captura/tempo/log e atualizar matriz/handoff. Unity/Unreal, sistema SaaS de roteiro ou mocap caro não são pré-requisitos.
- **Aceite:** o que está efetivamente integrado corresponde à revisão aprovada; protótipos, testes simulados, validação artística e teste humano têm estados distintos. Nunca congelar a possibilidade de corrigir bug.

## 4. Papéis para uma equipe pequena

| Papel | Responsabilidade | Decisões |
| --- | --- | --- |
| Autora original | Voz da obra, personagens, tema, cânone | Revisar e aprovar mudanças narrativas substantivas |
| Pablo (coautor) | Desenvolvimento criativo, gameplay e produção | Revisar história em conjunto e decidir prioridades do produto |
| Designer narrativo (função que o consultor auxilia) | Transformar roteiro em estados, objetivos e diálogos | Propor, questionar e especificar alternativas; não assumir autoria humana |
| Game/level design | Encenação jogável, circulação, pistas, dificuldade e rotas | Ajustes reversíveis de design coerentes com o plano |
| Direção de arte/animadores/áudio | Expressão, aparência, props, atuação e espaço | Aprovação visual conjunta; respeitar Bíblia e licenças |
| Engenharia | Contratos de estados, eventos, saves, UI, testes técnicos | Preservar arquitetura e testes; evitar duplicação |
| QA/coordenação | Critérios, triagem, evidências, cronograma e integração | Verificar e encaminhar desvios; não declarar aprovação autoral inexistente |

Não criar sete equipes ou sete chats por padrão; são funções combináveis em equipe pequena. Dev Junior/consultor mantém o referencial e o Codex continua a frente de produção. Revisar fatos numa rotina curta, por lote, sem bloquear trabalhos independentes. Uma IA pode escrever proposta, mas o crédito e as decisões artísticas pertencem aos humanos. Um relatório de evolução não substitui jogar.

## 5. Um exemplo: a Cabana 07 no formato de estúdio

### Cartão de cena DC-C01-S08 — “A lista” (recepção)

- **Origem:** V4, cena 08. Estado editorial: proposto. Conteúdo atual D-01/D-04 pertence ao piloto. 
- **Intenção:** de ocorrência rotineira para percepção de que os registros não bastam. O jogador sente desconforto pela postura do recepcionista, sem concluir que ele é responsável por toda a crise.
- **Local:** balcão da recepção, mapas, livro de chaves, objetos de 2003; iluminação quente contra madrugada fria.
- **Entrada:** jogador chega ao raio da interação em condição segura; se fala ou leitor está ativo, preferir aguardar.
- **Interação:** conversar/pedir orientação; observar D-01 e D-04 em qualquer ordem; deduzir acesso às 22h15 sem registro de hóspedes, verificar reserva e chave conforme a tarefa A/B; rota de serviço permite prosseguir sem chave.
- **Limite:** D-01 confirma registro de 14 participantes e lista ausente, não todos os nomes. D-04 contém solicitações e horários, não identifica necessariamente quem entrou.
- **Progresso:** anotar no diário a lista incompleta; abrir objetivo contextual para Cabana 07. Não bloquear extração por faltar conclusão opcional.
- **Retorno:** controle livre; mapa e documentos permanecem disponíveis. Se a conversa for interrompida após a orientação essencial, retomar somente trecho ainda necessário.
- **Custo:** baixo a médio, pois reaproveita cenário/atores e diálogo atual; animações finais dependem da aprovação P1/P2.

### Roteiro de cena (amostra editorial, não falas finais)

INT. PINEWOOD — RECEPÇÃO — MADRUGADA

A porta fecha devagar. O funcionário permanece atrás do balcão. O parceiro da policial observa o corredor. O recepcionista deixa o livro sobre a madeira; a folha onde deveriam estar os nomes está ausente.

POLICIAL: Eu preciso saber quem estava aqui.  
RECEPCIONISTA: O registro está ali.  
POLICIAL: Isto não é uma lista de pessoas.

[O jogador assume/retém controle e pode procurar o documento.]  
[Se o jogador já possui D-01, oferecer fala de continuidade, não repetir descoberta.]  
[Se jogador sai, o registro permanece utilizável. Se interrompido por ameaça, silenciar conversa.]

### Shot list / previz (só se uma cinematic curta for aprovada)

| Plano | Duração proposta | Imagem | Som e propósito |
| --- | ---: | --- | --- |
| S08.P01 | 3 s | TPS controlável, porta e balcão reconhecíveis | Madeira, ambiente de chuva; orientação |
| S08.P02 | 4 s | Plano médio lateral, balcão separa policial e funcionário | Primeira fala, desconforto |
| S08.P03 | 3 s | Mão desliza o livro, sem exigir close facial | Ruído do papel |
| S08.P04 | 4 s | Campo duplo, parceiro observa corredor | Resposta, olhar hesitante |
| S08.P05 | 3 s | Reação da policial; objeto ainda visível | Última fala, silêncio breve |
| S08.P06 | 2 s | Transição para TPS, posição preservada | Passos; interação habilitada |

**19 s estimados** se os planos forem usados, medição em previz pendente. Plano de menor custo: conversa in-engine mantendo câmera TPS, um gesto de mão e um foco opcional no livro. Testar os dois formatos com o jogador. Não converter esse exemplo num modal obrigatório.

### Banco de falas (exemplo de planilha)

| ID estável | Falante | Texto PT-BR provisório | Contexto/condição | Repetição / prioridade |
| --- | --- | --- | --- | --- |
| C01_S08_L001 | POLICIAL | Eu preciso saber quem estava aqui. | Entrada segura, primeira conversa | uma vez / média |
| C01_S08_L002 | RECEPCIONISTA | O registro está ali. | após L001 | uma vez / média |
| C01_S08_L003 | POLICIAL | Isto não é uma lista de pessoas. | D-01 incompleto, após observação | uma vez / média |
| C01_S08_L004 | PARCEIRO | Vamos conferir as cabanas. | setor orientado, saída livre | contextual / baixa |
| C01_S11_L001 | PARCEIRO | A última chamada pediu ajuda. | rádio restaurado e D-06 lido | uma vez / alta |
| C01_S11_L002 | POLICIAL | Ainda não sabemos quem fez aquela ligação. | chamada 00h28 observada, autoria desconhecida | uma vez / alta |

Campos adicionais de produção: EN, texto final, revisão da autoria, emoção, intenção/subtexto, duração estimada/gravada, take, áudio original, restrição de uso, legenda, evento, condição de cancelamento, fallback, estado de QA. Não utilizar a frase literal como ID de save. Cada idioma mantém o mesmo ID; nomes e dados não ficam atrelados ao texto traduzido. Evitar juntar fragmentos de frases gramaticalmente dependentes.

### Cartão investigativo DC-C01-E — “Quem cortou o contato?”

- **Fontes:** D-06 + D-04, já existentes em c920302. 
- **Fatos registrados:** 00h14 administração solicita desligamento; 00h28 chamada anônima; 00h32 pedido anotado de bloqueio; 01h06 ruído na trilha; 01h19 último pedido de ajuda da enfermaria; gerador desligado após a chamada. 
- **Deduções permitidas:** quatro minutos entre 00h28 e 00h32; pedidos são distintos; havia restrição da comunicação; identidade da chamada não demonstrada.
- **Contrato existente:** `GameState.use_radio()` solicita resgate quando energia retorna antes da investigação opcional; revisão com duas fontes; tentativa errada não consome a evidência. `scripts/dossie.gd` fornece cronologia e conclusões; `checkpoint.gd` guarda estado.
- **Ajuste narrativo possível:** não começar com vídeo explicativo. O jogador usa o rádio, registra a chamada, compara horários e escuta uma reação curta quando conclui. Legenda e diário repetível. A extração não fica condicionada à resolução de E.
- **Teste:** restaurar energia com D06 primeiro e sem D04; pedir resgate; obter D04; errar, cancelar, retornar, acertar; salvar e recarregar; confirmar que não duplicou o pedido nem a conclusão. Percorrer também sem concluir D/F/G.

## 6. Arquitetura e organização de arquivos — só na etapa elegível

A inspeção do checkpoint c920302 confirma que a Cabana 07 já dispõe de `GameState` (sinais de objetivo, diálogo, documento, diário, confiança, missão), `dossie.gd` (questões A–G e horários), `checkpoint.gd` versão 1 (campos e validação), diálogos e interação. Não iniciar um framework paralelo só por ler uma palestra. O contrato do save limita casos B/C/D/E, documentos D-01..06 e coordenadas; antes de acrescentar A/F/G ou extrapolar mapa, preservar o save v1 e testar migração/validação. 

**Recomendação em ordem:**
1. Agora: Markdown + tabelas versionadas nos docs, fichas e planilha simples dentro do projeto. Revisão textual barata e diff legível.
2. Ao integrar e se houver benefício: dados escopados de fala por ID, tradução CSV/padrão do Godot, condições baseadas nos estados existentes, recurso ou cena editável para pequenas sequências. Não exigir instalação de ferramenta.
3. Cinematics in-engine: `AnimationPlayer` para timeline de transformação, câmera/luz/áudio; `AnimationTree` para blend e estados de locomoção. Evitar dois controladores comandando a mesma animação. Gatilhos precisam idempotência; skip aplica saída do estado previsto, não dispara tudo que estava na timeline.
4. Em escala: se dezenas de conversas ramificadas realmente demandarem ferramenta de autoria, comparar protótipo de Ink e alternativas com integração Godot 4.8, GDScript e requisitos de licença. Testar importação, sinais, save e localização antes de decidir. Não afirmar um plugin compatível sem verificação específica.

Exemplo de campos de autor (conceitual, não código de runtime): `scene_id, line_id, speaker, trigger, prerequisites, facts_required, once, interruptible, priority, next, outcome, text_key, subtitle, audio_asset, status, source_revision`.

**Ordem de precedência de voz:** aviso urgente de ameaça/objetivo acessível > fala de evento > diálogo contextual > idle. Uma linha crítica pode ficar no diário se interrompida uma vez; uma fala atmosférica pode expirar. Em ambiente de combate ou modal, não enfileirar dezenas de falas antigas. 

**Continuidade:** 1 fonte de estado; efeitos executados uma vez; informação só com evidência; nenhum NPC ausente fala fisicamente ou confirma um resgate que não aconteceu. 
**Produção da fase:** preservar GL Compatibility e performance; animatic e cenas editáveis sem renderizar filmes pesados. Metas 720p/30 no hardware alvo, não garantia. Capturas reais antes/depois e movimento, especialmente modelos reprovados, extração e gerador. 

## 7. Controle de escopo para “qualidade de cinema”

A produção AAA tem equipes e instrumentos que não temos. A melhor adaptação é reduzir custo recorrente e escolher o lugar certo para caprichar.
- **A (cena âncora):** prólogo, primeiro encontro com Amy, descoberta de maior impacto, clímax. Planejamento de câmera e atuação específicos; não começar antes do piloto/padrão de asset. 
- **B (encenação jogável):** recepção, enfermaria, primeira ameaça, rádio, retorno. Mecânica, direção de arte, gesto e fala contextual; cenas curtas in-engine.
- **C (ambiente):** foto, livro, portas, pertences, vestígios, luz, som; informação para ser descoberta em qualquer ordem. 
- **Cortar/convergir:** diálogos que repetem o diário, cutscenes sem mudança, grandes extensões de mapa, outras cidades para epílogo, caminhos completamente únicos sem orçamento. Uma cena nova só entra se seu efeito não puder ser alcançado por uma existente.

Estimativa guiada pelo piloto e não por promessa: tempo do storyboard, edição, animações especiais, gravações/linhas variantes, cenários exclusivos, eventos, traduções e regressões. Medir quanto custou uma sequência de 19 s ou diálogo contextual de 30 s, multiplicar por categorias de complexidade, incluir regravações e teste; reavaliar a meta V4 de 8–9h. Se não couber, remover cenas dispendiosas e manter coerência, não inflar tempo com corredores. Nenhuma duração de produção calculada sem medir.

## 8. Matriz mínima de QA e avaliação da cena

| Teste | Reprodução | Esperado |
| --- | --- | --- |
| N01 — ordem inversa | Coletar D06 antes de D04, D03 antes de D02 | mesma conclusão com fontes, sem inferência indevida |
| N02 — entrada alternativa | Evitar conversa, seguir rota de serviço | acesso viável, objetivo contextual, falas adaptadas |
| N03 — cancelamento | Abrir diálogo/puzzle, sair e retornar | sem perder pistas, sem estado bloqueado |
| N04 — pausa/interrupção | pausar, entrar em leitura, ameaça interromper fala | nenhum áudio conflitante, controle restaurado, informação relível |
| N05 — morte/checkpoint | salvar e recarregar antes/depois do evento | não repetir efeito, estado e objetivos restaurados; v1 compatível |
| N06 — escolha | paciente ajudado/abandonado/não decidido | relatório coerente, sem personagem reaparecer incorretamente |
| N07 — saída parcial | concluir extração sem D/F/G | conclusão válida e lacunas visíveis, sem inventar provas |
| N08 — skip | executar cinematic completa vs pular | estado final igual, câmera, controles, UI normalizados |
| N09 — localização | PT-BR/EN, legenda ampliada, mudar idioma | texto legível, nome/código/horário preciso, sem quebra de layout |
| N10 — leitura de mesa e playtest | ler fala em voz natural; 5 jogadores créditos de teste | observar compreensão/emoção/ritmo; não induzir respostas |

A avaliação artística não é teste unitário: jogar, filmar o resultado, conferir narrativa sem HUD, ouvir com e sem voz, comparar interpretação com referência visual; corrigir. Métricas: tempo ativo por setor, número de leituras repetidas por confusão, pistas reconhecidas, compreensão de objetivo, adesão à escolha, bugs, frame time/memória. Instrumentar uso respeitando privacidade, sem serviço de telemetria externo desnecessário. QA, roteiro e design fazem a revisão juntos. 

## 9. A sala de roteiro pode trabalhar agora, sem mudar escopo

Para revisão autoral, uma sessão curta de 45–60 minutos (proposta, não agendada):
- 10 min: logline e tema; confirmar se a V4 preserva a intenção original.
- 15 min: decidir cronologia e motivações, Sam/V-07, papel da enfermeira, Albert, finais (marcar aberta toda decisão sem consenso).
- 15 min: escolher uma cena de Cabana 07, ler em voz alta; verificar se poderia ser jogada.
- 10 min: registrar alterações em versão nova e decidir o que NÃO será produzido agora.
- 5 min: próximo responsável e entregável, não prometer conteúdo que não foi testado.

Documentos vivos: bíblia e cronologia, beat sheet, fichas de missão, banco de falas e localização, storyboard/previz, lista de assets/licenças, testes e decisões. Uma tabela conectando todos por ID evita que um documento belo fique desconectado da implementação. Na retomada, produção aplica esse método somente no lote pertinente e segue A/B, P0/P1/P2 e demais prioridades; não reinicia Studio nem abandona a remodelagem.

## 10. Fontes primárias e aulas recomendadas

Para estudo inicial, assistir ou consultar, nesta ordem: (1) GDC do museu TLOU2, (2) Remedy narrativa linear jogável, (3) Campo Santo diálogo, (4) Naughty Dog making of de cinematics, (5) Capcom horror e som. Os resumos consultados e apresentações públicas abaixo fundamentam as recomendações; não alegamos ter assistido a vídeos completos não reproduzidos nesta sessão.

1. Naughty Dog, [Designing the Museum Flashback](https://gdcvault.com/play/1027964/Level-Design-Summit-Designing-the) — processo de outline a entrega.
2. Josh Scherr, Naughty Dog, [Character Development in Non-Linear Spaces](https://gdcvault.com/play/1025459/Character-Development-in-Non-Linear) e [slides](https://media.gdcvault.com/gdc2018/presentations/SCHERRCharacter%20Development%20in%20Non%20Linear.pdf) — colaboração história/design e diálogo variável.
3. Naughty Dog, [The Making of a Cinematic](https://blog.playstation.com/?p=82500), [Realistic Performances in Games](https://www.gdcvault.com/play/1023954/Realistic-Performances-in) e [Grounded II](https://www.youtube.com/watch?v=SC3C7GMMfDU) — produção, interpretação, edição e evolução. Documentário indicado para assistir, não alegação de visualização integral.
4. Naughty Dog, [Animation Bootcamp](https://www.gdcvault.com/play/1024309/Animation-Bootcamp-Uncharted-4-) e [In-Game and Cinematic Lighting](https://gdcvault.com/play/1020475/In-Game-and-Cinematic-Lighting) — prototipagem, transições, iluminação.
5. Molly Maloney e Simon Wasselin, Remedy, [Making Linear Story Playable](https://gdcvault.com/play/1034358/Making-Linear-Story-Playable-The) — agência e mecânicas narrativas. Anne-Marie Grönroos, [The Player vs Dream Logic](https://gdcvault.com/play/1034839/Level-Design-Summit-The-Player). [Material oficial Remedy](https://www.remedygames.com/article/explore-remedys-gdc2024-talks-on-creating-alan-wake-2).
6. Capcom, [Reliving the Horror](https://gdcvault.com/play/1024559/Reliving-the-Horror-Taking-Resident) e [The Sound of Horror](https://gdcvault.com/play/1024696/The-Sound-of-Horror-Resident) — design e pipeline sonora.
7. William Armstrong e Patrick Ewing, Campo Santo, [Do You Copy? Dialog System and Tools in Firewatch](https://www.gdcvault.com/play/1024415/Do-You-Copy-Dialog-System) — dados, interrupções, retomadas e evolução junto do jogo.
8. Jon Ingold, inkle, [Creating Interactive Film Scripts for 3D Adventures with Ink](https://www.gdcvault.com/play/1023990/Creating-Interactive-Film-Scripts-for), [Narrative Sorcery](https://www.gdcvault.com/play/1023989/) e [material do estúdio](https://www.inklestudios.com/2017/03/03/announcing-heavens-vault) — consistência, protótipos e autoria; ferramentas não exigidas.
9. Telltale, [Planning for Change](https://gdcvault.com/play/1033601/Planning-for-Change-How-Telltale) e [Writing and Narrative Design: A Relationship](https://gdcvault.com/play/1025314) — integração de autoria, revisão e função do designer.
10. Eidos-Montréal, [Narrative Tools as Powerful as Guardians of the Galaxy](https://gdcvault.com/play/1027961/Game-Narrative-Summit-Narrative-Tools); BioWare, [QA Partners in Development](https://www.gdcvault.com/play/1017991/AI-in-Game-Development); Secret Lab, [Compiling Your Story](https://gdcvault.com/play/1025981/Compiling-Your-Story-Using-Techniques) — diagnóstico cedo, fala, localização e branches impossíveis.
11. Academy, [Screenwriting Resources](https://www.oscars.org/nicholl/screenwriting-resources) — convenções e exemplos da escrita de cinema, sem padrão absoluto. Pixar, [USD Pipeline](https://prod.renderman.pixar.com/stories/pixars-usd-pipeline) — colaboração e edição não destrutiva; princípios, não adoção de USD.
12. Godot, [AnimationTree](https://docs.godotengine.org/en/stable/classes/class_animationtree.html), [importação de traduções](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_translations.html) e [internacionalização](https://docs.godotengine.org/en/stable/tutorials/i18n/internationalizing_games.html). Conferir versão real instalada antes de alterações.

**Evidência interna:** AGENTS, Bíblia visual (texto e preview, mood/ambiência/geometria/época), P0–P7, V4 em 6137ec1, mapa de pistas e scripts game_state.gd/dossie.gd/checkpoint.gd em c920302. Pesquisa e exemplos editoriais, código não alterado nem teste novo realizado.
