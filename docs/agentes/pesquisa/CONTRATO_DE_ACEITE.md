# DEAD CASE — CONTRATO DE ACEITE DA CABANA 07
**Leitura obrigatória · Agente permanente `dead_case_research` · 29/12/2026**

Este documento junta o que foi acordado em 28/12, a implementação verificável de 29/12 e a auditoria do primeiro percurso humano registrado. Não é outro plano concorrente nem substitui a Bíblia, o cânone, P0–P7 ou a matriz; operacionaliza o aceite. A equipe não pode aprovar uma entrega apenas por existir no repositório ou passar testes automáticos. Na primeira retomada leia o documento integral; nos lotes seguintes, releia a seção 1–4 e as linhas relacionadas ao lote, mantendo todos os demais IDs abertos. **Não pare a produção para replanejar, não perca requisitos, não desperdice quota em novas pesquisas já resolvidas.**

## 1. Fontes e diagnóstico de divergência

- Acordos: [P0–P7](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md), [Bíblia visual](../../BIBLIA_REFERENCIAS.md), [prancha visual](../../referencias/biblia-de-referencias-preview.jpg), [direção Studio 70c1578](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/70c1578d4d8633aa48ebaf16a9591fc5d5a5e092/docs/em-desenvolvimento/estudio-work) (fichas A–G, R01–R30, M1.1–M3.3), [guia integral](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md), [UI V2](../../em-desenvolvimento/2026-12-28-pesquisa-ui-menu-iconografia.md), [catálogo Lab V2](../../em-desenvolvimento/2026-12-29-catalogo-assets-laboratorio-v2.md), [protocolo playtest](../../em-desenvolvimento/2026-12-28-lab03-protocolo-playtest.md), [desempenho](../../em-desenvolvimento/2026-12-29-lab04-desempenho.md).
- Congelar campanha futura: manter V2–V4 e pipeline narrativo arquivados. A Cabana 07 é uma operação de teste da policial; Amy e demais personagens da história não devem ser confundidos com o elenco da fase. Não inventar identidade de V-07.
- Implementação observada: [produção a8f0c2a](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/a8f0c2af2cf7e232a7ff22f82f3ddb0ca6c1eabe), [matriz nesse SHA](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/a8f0c2af2cf7e232a7ff22f82f3ddb0ca6c1eabe/docs/MATRIZ_RASTREABILIDADE.md), [relatório de 11h34](../../em-desenvolvimento/2026-12-29-relatorio-producao-1134.md). Confirmar HEAD antes de revalidar; a documentação em main e o código da frente são independentes.
- Evidência de usuário: sessão gravada em 29/12, 9min14,6s, iniciada dentro da operação; chegada à extração aprox. 07:25, relatório final ~09:10, cinco dos seis documentos, sobrevivente marcado como resgatado. Amostragem de vídeo e conferência estática de scripts/cenas, sem novo teste interativo. SHA não exibido pelo vídeo, compatível com build observada. A gravação está praticamente silenciosa; não prova ausência de som no jogo. 59,94 fps da captura não mede FPS real. Gravação original e imagens privadas não são incorporadas ao repositório.
- Causa de processo: grande parte da pesquisa corresponde a candidatos, maquetes, ensaios isolados e provas técnicas; parte entrou como funcionalidades incompletas ou piloto opcional, não como experiência jogável revisada. Alguns testes chamam ações diretamente. A ordem antiga da skill de produção também precisava refletir o pedido mais recente de gameplay primeiro. Há avanços concretos, mas não equivalem a aceite: a qualidade da entrega padrão não atingiu o acordo. Não culpar o jogador por não gostar da build.

## 2. Rastreabilidade conjunta: acordado × situação real × obrigatório antes do aceite

| ID | Acordo e referência de 28/12 | Estado comprovado no checkpoint / playtest | Correção e critério de aceite | IDs da auditoria |
|---|---|---|---|---|
| P0 | Continuidade, portas/acessos, câmera TPS sem atravessar, save/morte, colisões, itens e extração coerentes. | **Parcial com regressões**: 34 verificações, 23 execuções finais, quatro rotas automatizadas; vídeo mostra câmera obstruída, lago caminhável, setor e objetivos errados. | Corrigir antes de nova arte: passagem em ambos sentidos, mira, água, seleção, flags, save e saída; manter regressões e reproduzir trechos 00:48, 03:04, 04:45–05:15, 05:45 e 08:25. | A01–A03, D01–D11, L01–L05 |
| P1 | Humanos de proporções naturais, policial/partner, recepcionista, paciente, zumbis Common/Stalker/Brute distintos; roupa de época, rostos/mãos/pés; animações locomotoras, combate/interações, agachamento, mira, esquiva, recarga, reação/morte em movimento. | **Piloto não integrado ao padrão, arte reprovada.** 15 clips e seis candidatos no piloto, esqueleto único, ajustes de apoio/palma; personagem padrão ainda com movimentos/poses fracos. | Funcional agora: rigs existentes, clipes úteis já pesquisados, controle coerente e contato real. Visual posteriormente: comparar candidatas e referência, aprovar elenco em jogo, licença, LOD; nada opcional conta como final. | A04–A08, B01–B10, F01–F03, G01–G05, G09–G10 |
| P2 | Recepção A-frame, Cabana 07, depósito, enfermaria, gerador, hotel, cabanas secundárias, corredor, trilha norte, lago/cais, placas físicas, mapa marcado, extração crível. Floresta canadense, outono, interiores mobiliados, circulação, luz fria/âmbar/névoa. | **Parcial/reprovado artisticamente:** recepção/placas e setores existem; bancada e maca publicadas. Mapa plano, áreas vazias, cabanas pobres, lago impraticável, árvores em fileiras e extração retângulo/ambulância. | Não remodelar agora salvo física/legibilidade necessárias ao loop. Depois, cada setor tem propósito, caminhos e props de época; preservar coordenadas/rotas e tirar comparação de 3 ângulos sem HUD/relatório. | D01–D04, H01–H13, I03–I12 |
| P3 | Sete investigações **A–G**, várias pistas independentes, documentos, diários, cruzamento de dados, puzzles físicos/ambientais, consequências, atalhos, ordens inversas; Residente Evil como referência de princípios. | **Parcial**: diário 4 abas, P01–P04, F/G registrados, chave/serviço e diversos menus de escolha. Vídeo revela questionários, coleta rápida, poucas consequências e retrocesso de objetivos; 5/6 docs em ~9min10. | Fenômeno físico/inspeção, hipótese, fontes independentes e ação com consequência a cada caso; opcional D/F/G permanece; sem Sam=V-07; erro reversível. Evidenciar cada caso em gameplay e medir duração cega. | D05–D09, E01–E13, F04–F06 |
| P4 | TPS relativo à câmera e à mira/strafe, movimento responsivo e peso, esquiva, pulo/agachar, furtividade, rádio de distração, IA, combate fictício, resgate/decisões, inventário e recursos escassos; loop que prenda. | **Reprovado na experiência:** controle e FSM presentes, porém corrida/esquiva rígidas, IA em linha reta, pouco desafio, coleta repetitiva. Teste técnico não valida diversão. | P4/P1 funcional prioritários agora: transições e ações contextualizadas, percepção/busca/obstáculos, encontro que permita evitar, distrair, enfrentar ou escapar. Provar com controles reais, não comandos diretos. | A01–A08, B01–B10, C01–C10, D03–D11, E01–E13, F01–F06, K03–K07 |
| P5 | Melhorar modelo virtual da arma (referência mostrada; não substituto improvisado), kit médico, atadura e fusível, itens em gavetas, luz, água, névoa, áudio dos setores, gerador físico e resgate. | **Parcial/reprovado:** gavetas e props existem, nova pistola provisória não correspondeu à referência; áudio não comprovado, água e atuação falhas. | Manter objetos no mundo, escala e gesto críveis, visual da pistola conforme referência [já indicada](https://polyhaven.com/a/service_pistol) ou aprovado; sem baixar material incompatível. Resolver física e feedback agora, acabamento depois. Áudio real e licenciado/original. | B03–B06, D01–D03, G06–G08, I01–I12, K01–K07 |
| P6 | Interface com menu comercial (novo jogo, continuar, carregar, páginas alternadas, opções reais, brilho, HUD), ícones zumbis legíveis, vida/alerta/arma claros, HUD discreto, tutorial ambiental, idioma/região, resumo história, diário/mapa, acessibilidade. | **Parcial:** menu V2 e ícones publicados, diário e HUD contextual; captura ainda mostra caixas, rótulos e !/? gigantes. Conceitos aprovados como direção, não como produção final; menu inicial não foi registrado no vídeo. | Ler UI V2 e comparar a build com referências; fluxo completo, configurações persistentes, foco, PT-BR/EN, texto legível 720p/540p, símbolos inequívocos e tutorial não invasivo. | C07, E03, E12, J01–J10, A08 |
| P7 | Godot 4.8 GL Compatibility, 720p/30 fps em i3-7100/HD630/4GB; 65–75 min de gameplay ativo, mínimo uma hora, sem enchimento; testes, build jogável, screenshots/vídeos confiáveis. | **Não certificado:** melhoria de malha no lago e ensaio de memória no piloto, testes automatizados. Percurso humano ~9min10, não cego; FPS real e áudio não medidos. | Perfil real por setor + métricas, logs, entrada real e playtests cegos. Primeiro trecho 12–15 min divertido (marco interno), depois ampliar para meta aprovada, sem inflar distância/espera. | E02/E13, L01–L12, K01/K07 |

**O que já foi usado:** portas e gavetas, diário/casos, quatro rotas, HUD/menu, luz/bancada/maca e otimização de pedras são trabalho real e devem ser preservados; novos modelos e muitos clipes ficaram em piloto. **O que não foi entregue com a qualidade acordada:** jogabilidade, animações padrão, IA, investigação, duração, arte, atmosfera e interface. Nenhuma prioridade inteira recebe aceite final por este relatório.

### Casos A–G: não apagar nem reduzir a questionários
| Caso | Questão/ação acordada | Aceite prático |
|---|---|---|
| A | Reserva, 14 participantes, acomodação e gaveta/chave. | Examinar registro/etiqueta física, cruzar informação, desbloquear rota coerente; erro reversível. |
| B | Quem abriu passagem restrita? Registros e chave ou acesso de serviço. | Ordem correta dos fatos, portas/rotas alternativas e consequência no mapa. |
| C | O que ocorreu na Cabana 07? Correlacionar prontuário e fichas clínicas. | Investigar o armário, códigos e sintomas sem inventar identidade. |
| D | Por que faltou ajuda? Depoimento versus registros. | Separar evidência, relato e inferência, não atribuir consentimento sem prova; opcional. |
| E | Quem interrompeu comunicação? Cronologia, gerador e rádio. | Diferenciar 00h14, 00h28, 00h32; puzzle fictício de energia, efeito visível, chamada, extração coerente. |
| F | O que ocorreu na trilha norte? Marcas, horários e não inferir autor. | Rastro físico, caminho até observatório/retorno alterado, atalho significativo; opcional. |
| G | Quem eram os estudantes? Mala, caderno e registos. | Inspeção e cruzamento sem concluir que Sam é V-07; opcional. |

## 3. Ordem executável (pedido de 29/12 mantém precedência)
1. **P0**: A01–A03 e D01/D04–D07/D09, D03/D10/D11 conforme dependência. Câmera em cabanas; lago; setor; objetivo derivado de flags; extração e decisões sem inconsistência. Testar quatro rotas, depósito antes/depois, diálogo de retorno, D06 antes de D04, erro/cancelamento, morte e save. Não recomeçar a cena.
2. **P4/P1 funcional**: A04–A08/B01–B10. Melhorar movimento TPS, animações e estados de ação usando rigs atuais e clipes já pesquisados, sem gastar o lote com novo personagem. Recarga/coleta/cura em eventos coerentes, transições, contato, reação, câmera funcional.
3. **P4**: C01–C10, F01–F03. Um encontro bom com IA que percebe, investiga, contorna, ameaça e perde contato, com quatro abordagens; ações fictícias no jogo. Reaproveitar FSM e sistemas existentes.
4. **P3/P4/P6 funcional**: E01–E13. Trecho recepção → Cabana 07/rota alternativa → descoberta → risco → decisão → consequência, 12–15 min internos de alvo, não meta final. Refinar a qualidade com jogadores antes de propagar por todos os setores.
5. Completar A–G, enfermaria, depósito, gerador, trilha, rádio, extração e tutorial conforme as fichas. **P7 contínuo**. Só depois, arte de P1/P2/P5 e acabamento P6 conforme ordem humana; toda a lista antiga permanece aberta. Nenhuma campanha futura, nenhuma pesquisa genérica.
6. Atingir a meta 65–75 min de jogo ativo por conteúdo significativo, não por padding. Projeto leve e editável, sem prometer 30 fps sem dados.

## 4. Protocolo obrigatório do agente de pesquisa e produção
- No início/retomada: verifique HEAD/branch, leia AGENTS, Bíblia/prancha, P0–P7, este contrato (documento integral uma vez e se modificado), matriz, bugs e handoffs. Consulte os links específicos do lote de acordo com esta tabela. Se a frente ainda não contém este contrato, leia origin/main e incorpore exclusivamente a documentação/configuração autorizada sem merge geral, reset ou perda de trabalho.
- Antes do lote: selecione 1–3 itens relacionados; declare ID P e IDs de auditoria, requisito humano, arquivo/função, evidência de referência e critérios; consulte perfil `dead_case_research` quando suportado em uma decisão relevante ou revisão de marco, agrupe consultas; fallback é executar a mesma checklist diretamente. Não exigir nova chamada do agente para microalteração.
- Durante: alteração pequena, usar pesquisa/asset já validado ou verificar licença antes de nova entrada, teste direcionado; corrigir regressão imediata. Sem executar música/arte de jogos protegidos; criar material original. Não trocar design aprovado por conveniência nem fingir que uma maquete/candidato é implementação.
- Depois: comparar com referência, capturar **build padrão** em gameplay usando inputs reais, executar regressão de 34 verificações/rotas aplicáveis e testes específicos. Marcar estado por ID: ABERTO / PARCIAL / PILOTO / REPROVADO / IMPLEMENTADO-SEM-ACEITE / APROVADO-COM-PROVA / BLOQUEADO. Só alterar depois de evidência; aceite artístico depende de comparação/revisão humana conforme escopo; gameplay depende de interação e playtest, desempenho depende do hardware real. Se requisito reprovado, corrigir ou registrar bloqueio e continuar outra tarefa elegível, sem declarar entregue.
- Registrar uma linha no handoff/matriz por item: `ID P / IDs auditoria | acordo + fonte | SHA | antes/depois | teste e evidência | estado | próxima ação`. Não apagar histórico. Relatório enxuto ao produtor e ao humano: o que mudou DE VERDADE, o que ficou aberto, testes, build/prints e próxima entrega. Revisão final não equivale a terminar sessão: prossiga no ciclo.
- Em dúvida de cânone, licença, alteração irreversível ou grande mudança de escopo: registre dúvida para coordenação/autoria e trabalhe no independente. Não invente aprovação. Em quota, mantenha checkpoint e retome mesmo trabalho. Não gastar recursos reconsultando as mesmas fontes.
- Este contrato é a **barreira de aceite**, não uma barreira que paralisa trabalho. Se a evidência contraria um requisito, a entrega continua aberta mesmo que o teste passe. Agente consultor não altera produção simultaneamente.

## 5. Apêndice — 122 pontos da auditoria (detalhe por disciplina)
V = observação em quadros do playtest; C = confirmado em leitura de código/cena/documento do SHA indicado; L = lacuna de design, não bug automaticamente; T = precisa de teste específico. Cada item é uma pendência de revisão, não uma afirmação de que todos são bugs confirmados. Revalidar no HEAD.

## A. Controle TPS e câmera (P0/P4)
| ID | Evidência e problema | Aceite |
|---|---|---|
| A01 | V 04:45, 05:05–05:15 e 05:45: câmera fecha contra porta/teto/mobiliário, personagem e saída desaparecem ou ficam encobertos. PERCURSO.md registra ângulos pendentes apesar de correção anterior. | Percorrer ambos os sentidos de TODAS as portas, agachado, mirando e correndo; giro de 360°, cantos e móveis, visão sempre útil. |
| A02 | V 02:45 e 03:20: enquadramento vira praticamente parede ou corta personagem para a lateral. C: SpringArm e raios laterais existem, mas o frustum inteiro não está protegido. | Distância de câmera adaptativa e oclusão de cenário sem salto abrupto; não esconder ameaça ou interação. |
| A03 | V 07:28–07:32: galhos ocupam praticamente a tela. | Vegetação de primeiro plano com solução de transparência/oclusão ou design de passagem, sem perder a leitura. |
| A04 | V 00:41–46, 04:35, 07:15: corrida com braços abertos, pernas e tronco pouco naturais. C: velocidades e clipes discretos. | Caminhar, iniciar/parar, correr, virar, strafe em todas as direções sem deslize visível; calibrar velocidade ao deslocamento real. |
| A05 | C: mira escolhe um único clip `aim` inclusive com velocidade horizontal; falta composição demonstrada de mira andando/agachada. | Direções e transições completas sem pose rígida; cabeça, tronco e arma coerentes; teste com entrada real. |
| A06 | C: agachar muda altura de cápsula e escala vertical do Visual; não há consulta de espaço superior em _set_crouch. T: levantar sob teto baixo e clipping/impulso. | Impedir levantar sob obstáculo e manter escala/anatomia. |
| A07 | C/T: pulo altera velocidade vertical, sem clip dedicado na seleção do rig humano; não há evidência de aterrissagem com transição. | Se pulo mantido, subida/queda/aterrissagem coerentes; evitar ações incompatíveis no ar. |
| A08 | C/T: defaults de InputMap recriados em _ready; sensibilidade fixa e comportamento com gamepad/remapeamento pendente. | Persistência de preferências, sem sobrescrever teclas; duas resoluções e controles documentados. |

## B. Animações (P1 funcional/P4)
| ID | Evidência e problema | Aceite |
|---|---|---|
| B01 | V 00:45–46: esquiva parece queda abrupta com pernas erguidas; C: 0,34 s deslocamento fixo e velocidade do clip ajustada ao timer. | Esquiva com preparação, contato no chão, recuperação e direção coerentes; medir em vídeo não só print. |
| B02 | V 00:49–53, 07:43: idle mãos abertas e postura estranha, reação quase inexistente. | Pose relaxada/alerta natural, braços e expressão mínimos. |
| B03 | V 02:54–03:24: postura de combate rígida, mãos e arma pouco convincentes; T: contato durante mudança de mira. | Animações de equipar, mirar, reagir e baixar arma; contato consistente e retarget/IK ajustado. |
| B04 | C: recarga transfere munição imediatamente, antes de terminar timer de 0,75 s; rig humano não seleciona recarga ao manter mira. | Estado lógico e animação com evento no momento correto; interrupções não duplicam/perdem munição. |
| B05 | C: coleta e interação chamam efeito imediatamente e temporizador genérico de 0,85 s; animações pouco específicas. | Abrir gaveta, pegar, abrir porta, ler, acionar rádio e ajudar paciente com gesto, alvo correto e momento lógico. |
| B06 | C: cura aplica imediatamente e mostra mensagem; não há clipe específico no seletor. | Usar item médico com tempo, animação e feedback, sem bloquear indevidamente controles. |
| B07 | C: morte tomba visual via tween; `_physics_process` retorna se dead antes da seleção ual_death. | Queda/reação/morte com clipe e pose consistente, sem atravessar chão/móveis, restauro seguro. |
| B08 | V 03:12–24: inimigo aproxima-se em pose de humano quase normal; C: clipes e variantes existem, porém contato e trocas experimentais seguem pendentes. | Três classes com movimentos, hesitação/ataque, reação e recuperação distintos. |
| B09 | C: hitstop para processamento do jogador enquanto animações e demais atores não necessariamente param. T: sincronia em combate. | Nenhuma animação/ação trava, duplica evento ou muda velocidade independentemente de contato. |
| B10 | C: piloto de 15 clipes/novo elenco opcional, não o padrão exportado; medições de apoio/palma parciais. | Não tratar piloto como entregue. Reutilizar movimentos candidatos com rig atual primeiro; comparar TPS em movimento e medir pés/mãos. |

## C. IA, combate e furtividade (P4)
| ID | Evidência e problema | Aceite |
|---|---|---|
| C01 | V 02:50–56: common à vista em campo vazio é neutralizado rapidamente; pouco suspense. | Encontro com leitura, escolha de evitar/encarar, consequência e risco legível, sem inflação artificial. |
| C02 | V 03:08–24: brute sai da enfermaria e é eliminado enquanto a personagem recua; parece alvo resistente, sem personalidade distinta. | Diferenciar decisões/ritmo/percepção das classes; não apenas vida/dano. |
| C03 | C: infectados usam distância e raycast; sem cone frontal de percepção em _can_see_player. | Testar frente/costas/laterais, cobertura, luz/ruído em termos de gameplay ficcional; comportamento previsível e justo. |
| C04 | C: IA usa direção reta ao jogador/última posição, não NavigationAgent3D nesse script; sem navegação dinâmica comprovada. | Desviar de cama/mesa/porta, contornar obstáculo, retornar quando perde contato, não atravessar paredes. |
| C05 | C: audição é distância radial e multiplicador, sem considerar bloqueio de cenário; T: estímulos atrás de paredes. | Estados suspeita/investigação/busca/retorno legíveis; distração com utilidade real. |
| C06 | C: busca com temporizador/rotação simples; não há comportamento coordenado demonstrado. | Busca em pontos adequados à cena, não ficar olhando vazio; testar atrair/evitar e abandonar busca. |
| C07 | V 04:45: ! e ? aparecem juntos na região da porta e revelam ameaça escondida. | Alertas discretos e distinguíveis, sem marcador atravessar parede; alternativa visual não dependente apenas de cor. |
| C08 | V 03:16–24: inimigo fica fácil de ler num único corredor de aproximação; T: reação por acerto e janela de dano. | Feedback de impacto sincronizado ao gesto, ameaça justa, possibilidade de fugir sem bloqueio do mapa. |
| C09 | C/T: existem melee, combo, furtividade, esquiva e rádio de distração, mas vídeo não demonstra o valor de cada um. | Um encontro jogável com três rotas de solução, usar input real e revisar custos/recompensas. |
| C10 | L: o terror raramente é produzido por inteligência, silêncio, antecipação, mudança de situação ou incerteza. | Criar sequência segura→suspeita→encontro→resolução→novo contexto; validar em percurso cego. |

## D. Física, interação e bugs de estado (P0)
| ID | Evidência e problema | Aceite |
|---|---|---|
| D01 | V 00:48–55: protagonista corre e fica de pé sobre a superfície do lago como se fosse piso sólido. C: Lago.tscn é mesh/shader visual sem corpo de água próprio. | Definir regra: bloquear margem profunda com geometria coerente **ou** água rasa com efeito, velocidade e profundidade. Nesta fase preferir solução simples, sem projetar natação inteira. |
| D02 | V 07:28–32: personagem entra em folhagem/limite de pinheiros, leitura ruim; T: colisão de troncos, bordas e saída real. | Percorrer contorno do mapa, barreiras naturais e zonas proibidas; não prender nem deixar cair fora. |
| D03 | V 02:05–15: gaveta exige afastar-se, prompt disputa foco; C: seleção por raio mais fallback de proximidade, distância plana. | Uma ação seleciona o objeto realmente focado; animação de gaveta não invade corpo; feedback coerente. |
| D04 | V 03:04 e 03:20: na enfermaria aparece DEPOSITO; C: setores calculados por regiões circulares fixas, não volumes arquitetônicos. | Use volumes/regiões coerentes; não mostrar setor incorreto ao atravessar adjacências. |
| D05 | V 05:45: depois de coletar arma/fusível e visitar enfermaria, D-02 manda fazer depósito/enfermaria de novo. C: add_document redefine objetivo fixo. | Objetivo derivado de flags reais, não de última ação; ordens distintas e save/load sem regressão. |
| D06 | V 08:25: ao falar com funcionário no retorno, manda voltar à Cabana 07 e achar D-02 já encontrado. C: actor.gd define string fixa. | NPC só oferece próxima etapa pertinente, diálogo reconhece descobertas e fatos concluídos. |
| D07 | C: ajudar/abandonar define objetivo de buscar fusível mesmo se já possuído/restaurado. | Centralizar atualização idempotente e cobrir todas as permutações com teste. |
| D08 | C: confiança pode ser incrementada em falas repetidas sem check de primeira escolha; T: abuso de confiança. | Consequências de confiança por eventos únicos, diálogo reage ao progresso. |
| D09 | C: finish_mission verifica apenas gerador, marca rescue_called e mission_complete; não exige chamada prévia nem decisão sobre paciente. | Regras narrativas explícitas, impedir sucesso contraditório; permitir saída sem opcionais D/F/G conforme design. |
| D10 | C/T: modal interrompe atualização do jogador, nem todas as rotinas de IA verificam modal_open; revisar se o jogo pausa efetivamente em cada tipo. | Leitura e decisão com ameaça/comportamento intencional, sem dano injusto nem UI que deixa o jogador preso. |
| D11 | C/T: guardar/usar itens com inventário cheio, fechar portas durante ação, cancelar, morrer/recarregar podem causar inconsistência. | Teste manual dos limites e testes de save/migração; preservar chaves/flags/consumo e não duplicar recursos. |

## E. Game design, ritmo, progressão, puzzles e investigações (P3/P4)
| ID | Evidência e problema | Aceite |
|---|---|---|
| E01 | V 01:45–02:15, 03:35–04:25, 05:25–35: fluxo repetido ler documento→menu de resposta→E. | Investigações com objeto físico, ação específica, fontes divergentes, dedução e consequência. |
| E02 | V 07:25 chegada à extração, 09:10 relatório final. | 65–75 min **ativos** em playtest cego, mínimo 60, sem padding; primeiro marco é um trecho de 12–15 min que realmente prenda. |
| E03 | V 00:35 diário exibe 7 casos; 08:45 seis aparecem apenas como indícios. | A–G como perguntas distintas, progresso compreensível, razão para completar opcionais; documentar fonte, gesto, consequência. |
| E04 | V/C P-01 pergunta de múltipla escolha, D-04 cruzamento por botão, C/D/F/G por alternativas; puzzle do gerador praticamente diz a ordem na própria pergunta. | Variedade: ordenar fontes em cronologia, combinar evidências, inspeção 3D, procurar detalhe físico, conectar rota; pistas graduais, erro reversível. |
| E05 | V 06:45 marcas no barro identificadas por letreiro grande. | Rastro visual que o jogador percebe e segue, inspeção/retorno com significado; opção acessível de realce. |
| E06 | V 04:55 etiqueta de mala vira página; objetos escolares pouco significativos no espaço. | Inspecionar pertences e comparar com lista; preservar que não confirma identidade civil ou Sam=V-07. |
| E07 | V 02:35–45: depósito concentra recursos numa sequência de gavetas. | Escolha de recurso vs risco, pistas antes do desbloqueio, uso posterior; sem espalhar itens aleatoriamente para inflar tempo. |
| E08 | V 03:35: ajudar paciente é botão e percentual; C: resolve_survivor muda flag imediatamente. | Mostrar cuidado e consequência física/narrativa; resgate condizente com decisão e estado do paciente; opção de voltar com suprimento. |
| E09 | V 06:05–25: energia, rádio e ida à clareira quase consecutivos; pouco efeito no mapa. | Transição visível e auditiva, nova rota/condição/decisão que justifique retorno. Puzzle fictício, coerente com pistas. |
| E10 | V 07:45–09:10: volta à recepção para documentos sem novas situações. | Retornos recontextualizados por evidência, mudança de ambiente, atalho ou ameaça nova; evitar caminhada vazia. |
| E11 | V 09:10: relatório 5/6, confiança e resgatado, sem resolução visual forte. | Fechamento com momento de resgate, reação e debriefing dos casos sustentados/abertos. |
| E12 | L: tutorial discreto, história inicial e curva de descoberta não aparecem na gravação (começa na pausa); T: testar entrada do zero. | Ensinar movimento/mira/interação/inventário por contexto e obstáculo seguro; dica mínima; preservar autoria e não reativar expansão narrativa. |
| E13 | L/T: não há prova de que recursos escassos, exploração, combate e medo formem um ciclo envolvente. | Recompensas úteis, escolhas, momentos de silêncio e tensão equilibrados; ≥3 jogadores cegos registrando confusão, mortes, curiosidade e vontade de continuar. |

## F. NPCs, história e atuação (P3/P4/P1 funcional; arte depois)
- F01 V 00:42, 08:10; C parceiro anda até a entrada por dois metros e para definitivamente. Falta papel dramático, reação ao cenário ou justificativa clara para ficar. **Aceite:** comportamento contextual ou motivo narrativo explícito, sem criar biografia não aprovada.
- F02 V 01:35, 08:20–25: funcionário parado com postura estranha, texto descreve medo mas corpo não comunica. **Aceite:** olhar, gestos, mudança de expressão e distância confortável de conversa.
- F03 V 03:28–35: paciente sentado em cenário médico, mas ferimento/sofrimento pouco legível; texto substitui atuação. **Aceite:** estado visível, reação coerente ao auxílio, encaminhamento do resgate.
- F04 V 08:25/C: repetição de diálogo sem reconhecer descobertas. **Aceite:** diálogo por estado; sem retorno de objetivos antigos.
- F05 L: sinais narrativos ambientais de excursão, uso da cabana, abandono e interrupção do contato são esparsos. **Aceite:** cada cômodo conta parte do ocorrido com elementos de 2003, respeitando documentos/cânone.
- F06 L: narrativa cinematográfica da fase, não campanha futura; estabelecer chegada, perturbação, descoberta, virada e desfecho sem depender de grandes cutscenes. **Aceite:** o jogador entende por que está ali e o que mudou.

## G. Modelagem 3D e direção artística (P1/P2/P5 posterior)
- G01 V 00:15, 00:50: rosto genérico, roupa rígida, cabelo e pele com acabamento abaixo da prancha. **Aceite:** personagem policial humana, anatomia, rosto, cabelo, uniforme de época, vista de perto e TPS.
- G02 V 00:41–42: parceiro/protagonista muito parecidos; distinguir silhueta, função, roupa e postura.
- G03 V 01:35 e 08:25: recepcionista parece modelo provisório, mãos excessivamente abertas; roupa e expressão coerentes com funcionário.
- G04 V 03:12–24, 04:45: infectados parecem pessoas normais mal iluminadas; aparência, roupa deteriorada e silhueta devem comunicar condição e classe sem depender de !.
- G05 V 03:28: paciente e maca com proporção/contato a validar; modelo com identidade médica.
- G06 V 02:54–03:20: arma virtual pouco detalhada e escala/pegada duvidosa. Usar referência visual já aprovada ou candidato licenciado, materiais consistentes e animação; apenas representação dentro do jogo.
- G07 V 02:35–45: itens pequenos pouco legíveis; kit, atadura, fusível e caixa de suprimentos com forma, material, escala e posição física crível, não colecionáveis genéricos.
- G08 V 07:25/09:10: ambulância com carroceria geométrica, rodas cilíndricas e visual de brinquedo; modelo e resgate críveis para 2003.
- G09 C/L: candidatos de laboratório não equivalem a produção; não substituir tudo cegamente. Validar licença, rig, silhueta, mãos/pés, LOD e custo em Main antes de adoção.
- G10 L: materiais desgastados, microvariação, volumes de tecidos, acessórios e face de humanos precisam de linguagem visual única. Não perseguir fotorealismo incompatível com hardware; realismo estilizado e qualidade coerente.

## H. Level design, mapa e arquitetura (P2)
- H01 V 00:10–01:25, 04:35, 05:55, 07:05: mapa parece plano de testes, grandes áreas sem finalidade; caminhos largos e retos. Criar caminhos curvos, marcos, desníveis e nós de interesse com gameplay (não aumentar só tamanho).
- H02 V 00:40: recepção e placa/mapa são ponto positivo, mas direções repetidas e placas não substituem orientação espacial; mapa físico, marcos/pontos de interesse e diário coerentes.
- H03 V 01:35/08:20: recepção tem balcão, CRT e escaninho, porém amplas superfícies vazias; falta área de hóspedes, detalhes plausíveis de hotel ecológico, vestígios de uso, móveis de época.
- H04 V 04:55–05:35: Cabana 07 parece sala com duas camas, mesa e objetos mínimos, não cabana convertida em observação; separar uso doméstico e alteração clínica, circulação e pistas.
- H05 V 02:35–45: depósito com gavetas, mas pouca lógica visual de armazenamento; implementar prateleira, caixa, documentação, manutenção, acesso e disposição coerente sem virar cenário lotado.
- H06 V 03:08–55: enfermaria vazia com camas repetidas; melhorar posto médico, divisórias, armários, suprimentos e sinais de atendimento.
- H07 V 06:05–25: gerador parece conjunto de caixas/painéis; respeitar escala, piso, materiais, suportes e iluminação, com elementos fictícios de manutenção e acionamento.
- H08 V 07:25: clareira é um retângulo no chão, balizas e ambulância; dar acesso, logística de resgate, maca, espaço de embarque e composição ambiental; três capturas limpas depois.
- H09 V 07:28–32: floresta em fileiras e borda abrupta, trilhas sem densidade/oclusão projetada; agrupamentos irregulares com LOD, vegetação de solo e limites naturais.
- H10 V 00:48–55: lago pequeno com pedras em anel quase uniforme; margem orgânica, inclinação, vegetação e cais com função narrativa/rota, não piscina.
- H11 V 05:05–15: interiores estreitos e obstáculos de câmera; corrigir volumes e circulação antes do acabamento.
- H12 L: hotel principal, cabanas secundárias, trilha norte, acesso restrito e corredor de serviço devem ter funções específicas, atalhos, leitura e recompensas. Não preencher com salas inúteis; usar cada local só se sustenta experiência.
- H13 T: validar escala das portas/escadas, passagem, colisão em ambos sentidos, limites do mapa e todos os acessos; preservar quatro rotas aprovadas.

## I. Props, objetos sem sentido, ambientação e iluminação (P2/P5 posterior)
- I01 V 01:35–02:15: monitor CRT/caixa e objetos do balcão com textura áspera e pouca função reconhecível; todo prop precisa de papel: decorativo de época, informativo, usável ou de navegação.
- I02 V 02:15: destaque GAVETA grande e objetos muito pequenos; melhorar contraste/localização física sem letreiro gigante.
- I03 V 03:45–04:05: frascos/cadeiras e mesas alinhados como catálogo de ativos; distribuir conforme prática do lugar, com variação e sinais de uso.
- I04 V 06:05: gerador com aspecto de brinquedo; banca de manutenção, materiais coerentes e estado visual antes/depois.
- I05 V 06:45: marcas no barro pouco discerníveis sem rótulo; decal de pegada natural e leitura pela luz.
- I06 V 07:25: balizas e veículo parecem deslocados no terreno aberto; conectar cenário, estrada e posto de resgate.
- I07 V ao longo do vídeo: exterior uniforme azul-cinza, solo quase monocromático, céu vazio, silhuetas repetidas; poucos planos de profundidade. Compor sombras, contraste, paleta fria/âmbar, névoa em camadas e terreno de outono.
- I08 V 02:05–15, 05:05–15: interiores escuros demais em alguns ângulos; sombras pretas e manchas fortes. Criar luzes motivadas, preenchimento econômico e exposição ajustável sem eliminar horror.
- I09 V 00:48–55: água opaca, pouco contraste/espuma de margem; shader existe, não prova qualidade. Reflexos/ondulação econômica e transição de terra/água.
- I10 V 00:43–44, 08:55: folhas parecem placas quadradas espalhadas; melhorar vegetação e variação sem sobrecarregar GPU.
- I11 L: sujeira, dano, abandono, objetos pessoais, etiquetas, padrões de madeira, marcas e iluminação contam história sem documento. Adicionar somente o suficiente; evitar detalhes sem relação com 2003 ou local.
- I12 T: nenhum objeto importante deve flutuar, atravessar mãos/móveis, desaparecer sem feedback ou ter escala de brinquedo. Auditoria de pivôs, colisões e proporções por setor.

## J. Interface, ícones, HUD, onboarding (P6)
- J01 V 00:05: pausa parece painel de desenvolvimento com lista de botões; tema existe mas pouca hierarquia/identidade. Revisar menus inicial, continuar/carregar, opções e pausa com preview aprovado; menu inicial não aparece na gravação.
- J02 V 00:35, 04:15, 07:47: diário pequeno, muito texto, excesso de tabelas e bordas. Transformar em sistema de investigação com evidências, cronologia, mapa e comparação legível.
- J03 V 01:45/05:35: documentos em páginas bege uniformes, pouca hierarquia visual e identidade do documento de 2003. Fac-símile original coerente, leitura/zoom e modo texto acessível.
- J04 V 00:25 e 06:45: “E — ...” + rótulo flutuante + objetivo e notificações; excesso redundante. Usar contextual, temporário, hierarquia clara.
- J05 V 00:41, 03:25: barra saúde/energia, estados e textos pequenos, saturação muito alta; ícones de saúde, fadiga, cura, lanterna e munição legíveis, sem poluição.
- J06 V 02:54 e 04:45: marcadores !/? enormes e sobrepostos. Alternativa discreta, sem revelar ocultos; contraste e acessibilidade.
- J07 V 09:10: relatório em caixa sobre personagem, final sem apresentação. Fazer fechamento e casos com estado, conclusão, próxima ação e retorno ao menu.
- J08 L/T: testar New Game/Load, opções de brilho, HUD, áudio, sensibilidade, legendas, PT-BR/EN, controle e remapeamento. Opções devem ter efeito real e persistir; nenhuma tela de setup foi registrada.
- J09 T: texto, escala e foco a 720p e 540p, navegação só teclado, contraste, menus sem mouse preso; sinais de áudio também representados visualmente.
- J10 T: tutorial discreto por ambiente e dicas condicionais; nenhum tutorial gigante repetido a cada evento.

## K. Áudio e sensação (P4/P5)
- K01 T: gravação silenciosa; não inferir que jogo inteiro está mudo. Verificar captura/mixer do Windows e rodar áudio real.
- K02 C: árvore de scripts e cenas tem rádio procedural e não demonstra sistema dedicado de passos/ambiente, vozes ou mixagem completa. Validar original/licenciado.
- K03 L: passos por superfície (terra, madeira, água rasa), roupas/equipamento, portas/gavetas, respiração e interações sincronizados com ações.
- K04 L: infectados e NPCs com sinais e reações sonoras distinguíveis, ameaça audível sem letra gigante; alternativas em legendas/visuais.
- K05 L: vento, folhas, água, ruído de cabanas, energia/radio e silêncio dramático por setor; paisagem sonora que evolui em vez de loop constante.
- K06 L: feedback fictício de combate, impacto e cura, hierarquia do mixer, volume independente e acessibilidade; sem copiar música/áudio protegido.
- K07 T: testar espacialização, atenuação, sobreposição, ausência de clipping e resposta com fone/alto-falante no hardware alvo.

## L. Engenharia, performance, QA e produção (P0/P7)
- L01 C: scripts de player/IA/UI gerenciam muitos estados/efeitos no mesmo loop; corrigir contratos de estado e separar responsabilidades de maneira incremental, sem reescrever tudo.
- L02 C: seleção de interação itera grupo inteiro e raycasts do entorno regularmente; IA faz consultas de visão em física; medir custo e limitar candidatos antes de otimizar às cegas.
- L03 C: zonas por coordenadas fixas causam identificação errada; volumes e IDs persistentes compatíveis com save.
- L04 C: necessidade de verificar save v1 e migração quando novos casos/rotas/IDs surgirem; manter checkpoint após morte e retomada; testar incompatibilidade com corrupção.
- L05 C: 34 verificações e lotes de regressão existentes, mas percursos podem chamar interações diretamente e simular escolhas; não comprovam navegação real, animação ou conforto. Adicionar testes com input e casos reproduzíveis deste vídeo.
- L06 T: 59,94 fps é configuração da captura, não FPS real. Medir 720p no i3-7100/HD630/4GB; log frame times mediana/p95/p99, RAM/VRAM, draw calls e travamentos por setor.
- L07 C: redução do lago integrada e piloto de rig único experimental melhoram certos números; não resolvem todos gargalos nem certificam desempenho do hardware real. Verificar build padrão; não adotar piloto sem aceite.
- L08 L: reduzir draw calls e texturas pesadas por instância/LOD, reduzir sombras/rever orçamento por setor; preservar atmosfera e leitura. Priorizar perfil real.
- L09 T: build Windows exportada e rota automatizada validadas anteriormente; esta gravação comprova uma conclusão humana parcial de evidências, não todas as rotas/equipamentos/edge cases.
- L10 L: saída de sprint em forma de build testável com changelog, vídeo de ações, checks reais e tabela de lacunas. Nunca declarar “pronto” por parser/headless/prints.
- L11 L: registrar teste cego por setor, tempo ativo vs pausa, tentativas, escolhas, mortes, confusão, retorno e desejo de continuar. A meta não se comprova aumentando duração forçadamente.
- L12 L: controle de escopo. Próxima sessão deve utilizar skills compactas existentes, um único checkpoint e pequenos lotes; nenhuma nova pesquisa genérica ou remodelagem visual extensa antes de aprovar gameplay.

## Acervo visual complementar (29/12, 15h03)

[Catálogo e distribuição por agentes](../../../dead_caseConcepts/README.md) é a fonte suplementar de referências visuais para os lotes P0–P7. Aplique os DC-C IDs pertinentes e gates adicionais sem substituir os 122 IDs de auditoria, a Bíblia, os critérios de aceite ou a sequência vigente. Para cada entrega, cite as pranchas efetivamente consultadas, a interpretação ou desvio de cânone e a prova na build padrão. Prancha não é teste, importação nem aprovação. Se faltar a pasta em branch antiga, consulte origin/main. Não importar o acervo no runtime, nem usar os três arquivos CONVERGE.
