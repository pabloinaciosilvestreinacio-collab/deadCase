# Base de conhecimento — DEAD CASE Research

## Índice de referências e decisão

| Disciplina | Conhecimento acumulado | Consulta canônica |
| --- | --- | --- |
| Game design / narrativa | Loop exploração → pistas → dedução/puzzle → escolha/risco → consequência → retorno; A–G, múltiplas rotas, tensão/descanso, descobertas independentes. | [P0–P7/P3](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md), [guia §§ 1, 5, 8, 9](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md), Studio encerrado |
| Arte / level | Ordem de qualidade piloto e propagação, geometria, volumetria, trilhas, placa/mapa turístico, arquitetura, interiores, gerador e extração, névoa/água, retorno alterado. | [Bíblia e imagem](../../BIBLIA_REFERENCIAS.md), [guia §§ 1, 4, 9](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md) |
| Assets / rig | MakeHuman/MPFB, Polyy, UAL, KinemIQ, 100STYLE, candidatos de props Poly Haven; validar licença/redistribuição, rig/retarget, escala, rest pose, alvos de animação e material. | [guia §§ 3–4](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md), [créditos](../../ASSET_CREDITS.md) |
| Programação / mecânicas | Godot 4.8, input/câmera, FSM/Navigation, AnimationTree, persistência e interações; compatibilidade, evitar duplicação, testes de regressão. | [guia §§ 2, 7, 9](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md), [matriz](../../MATRIZ_RASTREABILIDADE.md), [bugs](../../BUGS.md), HEAD real |
| UX / áudio | HUD contextual, menu/idiomas, onboarding ambiental, diário/legendas, remapeamento, clareza de som e ameaça, acessibilidade; não copiar UI. | [guia §§ 6, 9](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md), Bíblia iconografia/UI |
| QA / performance / produção | Medição por setor, mediana/p95, memória, draw calls, captura real antes/depois, testes de save/rotas e playtest cego; build Windows, estágio piloto, QA overlay, CI opcional sem custo. | [guia §§ 7–9](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md), [P0/P7](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md), [teste manual](../../TESTE_MANUAL.md) |

O [guia integral](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md) contém as fontes primárias, links específicos, recursos e critérios que fundamentam a tabela. Não substitua sua leitura por este índice. As seis skills de game dev devem ser combinadas conforme a pergunta. O perfil Codex segue o [formato oficial de subagentes](https://learn.chatgpt.com/docs/agent-configuration/subagents).

## Método de avaliação

1. Identificar prioridade e problema observado com arquivo/commit ou feedback humano. Distinguir do que se deseja adicionar.
2. Examinar o projeto: o que existe? quais contratos, estados, dependências e riscos? Não inferir progresso a partir de descrição.
3. Consultar pesquisa existente e fonte primária atual. Em assets, confirmar termos no autor e licença exata da versão; em referências, extrair princípio de design; em APIs, versão compatível.
4. Comparar opção de menor risco com alternativa plausível; avaliar impacto **no jogador**, custo de produção, desempenho, editabilidade, validade legal e regressões. P0 vence; não bloquear entrega por ideias de refinamento.
5. Recomendar uma decisão concreta e pequena, com teste de aceite reproduzível (quando/onde/com qual evidência). Se falta dado essencial, indicar a menor validação necessária; não inventar.
6. Enviar síntese à produção, preservar rastreabilidade; atualizar guia/histórico quando houver novo achado, sem reescrever histórico. Não implementar em paralelo ao Codex.

### Formato do parecer ao chat principal

- ID / prioridade / HEAD verificado:
- Evidência (arquivo, fonte e data):
- Problema percebido pelo jogador:
- Ação recomendada e justificativa:
- Alternativa rejeitada e motivo:
- Riscos, dependências, custo, licença (se aplicável):
- Teste de aceitação e prova exigida:
- Grau de evidência: proposta / inspecionada / testada / testada no hardware.
- Próximo passo, sem reiniciar planejamento:
- Incertezas / decisão que cabe ao humano:

### Exemplo de uso

Antes de substituir protagonistas/infectados: abrir referência geométrica, conferir a malha atual e os clipes, comparar piloto refinado com candidato licenciado, testar na câmera TPS e olhar contato dos pés/mãos, silhueta e FPS. Não afirmar que o asset está aprovado só porque parece bom no catálogo. Depois, a produção integra a opção vencedora, verifica e propaga.


## Aprofundamento de UX (28/12, 22h12)

[Pesquisa de UI, menu e iconografia](../../em-desenvolvimento/2026-12-28-pesquisa-ui-menu-iconografia.md): auditoria do game_ui.gd, direção Arquivo Pinewood, fluxo Novo/Continuar/Carregar, configurações reais, três famílias de ícones e fontes/licenças, tutorial ambiental e critérios QA. Leitura obrigatória antes de decidir em P6. As sugestões não autorizam ampliar a fase nem atrasar P0–P2.

## Acervo narrativo adormecido — campanha e pipeline (28/12, 23h25)

**Status: adormecido por decisão do humano.** As quatro referências a seguir são mantidas apenas como acervo futuro. Revoga-se qualquer obrigação anterior de consultá-las agora; não implementar ou aprofundar até pedido explícito. Preservar cânone confirmado e P0–P7; o agente de pesquisa continua ativo para a Cabana 07.

### Campanha e continuidade narrativa (28/12, 22h34)

[Proposta de campanha narrativa V2](../../em-desenvolvimento/2026-12-28-campanha-narrativa-v2.md): referência para consultas futuras após reativação; cruzamento da história original com D-01–D-06, correção da janela de cinco horas, sete capítulos e três hubs, duração de design 6–7h, casos A–O, estado dos personagens e quatro finais modulares, referências primárias e verificações. Proposta para a autora da história e Pablo Inácio (coautor), **não novo cânone ou expansão autorizada da frente**. A implementação da Cabana 07 permanece no passo atual A/B e P0–P7. A identidade V-07 continua não confirmada, não identificar Sam como V-07.

## Expansão narrativa V3 (28/12, 22h52)

[História expandida V3](../../em-desenvolvimento/2026-12-28-historia-expandida-v3.md) aprofunda prólogo de Amy, arcos de Sam/July/Yuna/enfermeira, investigação, caso antigo opcional, conflito AMSC e desfechos. A autora original mantém autoridade criativa; Pablo é coautor. Alvo sugerido 7–8h principal e 9–10h explorador, não verificado; manter V2 e suas fontes como base de continuidade. Proposta editorial para revisão humana, não iniciar expansão de fases ou mudar os documentos canônicos por conta própria.


## Tratamento cinematográfico V4 (28/12, 23h09)

[DEAD CASE — A Noite Sem Nomes](../../em-desenvolvimento/2026-12-28-tratamento-cinematografico-v4.md): 30 cenas em sete capítulos, diálogos originais, arcos, três reviravoltas plantadas, integração dos casos A–O, estados de finais, fotografia, montagem, som, princípios de direção e onze fontes com links. Meta proposta 8–9h (10–11h com opcionais), não testada. Autoridade da autora original e Pablo coautor. V4 é revisão editorial pendente, preserva V2/V3 e não autoriza mudar cânone ou escopo P0–P7; consultar somente após reativação, sem reabrir o Studio ou interromper Cabana 07. D-06 00h14 administração, 00h28 chamada anônima, D-04 00h32. Sam não é V-07.


## Pipeline narrativo de estúdio (28/12, 23h18)

[Manual de produção narrativa de estúdio](../../em-desenvolvimento/2026-12-28-pipeline-narrativo-estudio.md): fonte de pesquisa sobre Naughty Dog, Remedy, Capcom, Campo Santo, inkle, Telltale, Eidos-Montréal, BioWare e cinema. Nove etapas de sala de roteiro a QA, distinção entre tratamento e roteiro implementável, ficha e shot list da recepção S08, banco de falas PT-BR/EN, caso E e testes. Recomendação: roteiro + gameplay iterados em paralelo, dados leves e ações condicionadas aos fatos, previz antes de gravação/arte final. Manter adormecido; após reativação, aplicar quando pertinente, preservando P0–P7 e contratos existentes; V4 segue proposta não canônica. Não introduzir novo framework, compras, frentes ou mudanças de escopo por causa do estudo.

## Laboratório de assets V1 (28/12/2026)
- [Catálogo com fontes, licenças e resultados](../../em-desenvolvimento/2026-12-28-catalogo-assets-laboratorio.md). Inclui lock SHA-256, downloader e teste Godot. 11/11 recursos importados e instanciados: seis props CC0, dois packs Standard de animações (43 entradas cada, rig de 65 ossos), manequim e dois derivados médicos (6.000/4.998 triângulos). A inspeção isolada não substitui retarget, medição nem aprovação visual em TPS. Quinze arquivos tevy comprimidos foram rejeitados por incompatibilidade; não incorporar. Não houve alteração do jogo; respeitar P0 e A/B antes de integrar por lote.

## Laboratório 02 — Controle visual (28/12/2026)
- [Padrão de aprovação visual V1](../../em-desenvolvimento/2026-12-28-lab02-controle-visual.md): quatro pranchas comparativas com capturas reais versionadas em c920302 e recortes da Bíblia, 17 critérios H01–H07/E01–E10, protocolo de câmera igual, ficha preenchível, estados de evidência e gates. Não confundir referência e antes/depois real. Consultar em P1/P2/P4/P5/P7, sem alterar a fila ou exigir planejamento paralelo. Nenhuma aprovação final de asset decorre dessa análise.

## Laboratório 03 — Playtest e avaliação da experiência (28/12/2026)
- [Protocolo e ferramentas](../../em-desenvolvimento/2026-12-28-lab03-protocolo-playtest.md): observador sem spoilers, modalidades cego/QA/benchmark, 9 marcos, A–G, 9 grupos de regressão, questionário, consentimento e preparação local anônima. Painel HTML com cronômetro ativo, eventos e JSON/CSV; script resumo por build e hardware. Lógica testada com dados sintéticos, Chromium real indisponível: não declarar validação de layout, gameplay, duração real ou HD630. P0/P7 continuam; usar depois da etapa elegível, sem reabrir Studio ou campanha.

### Lab 04 — desempenho medido estruturalmente (29/12)
[Relatório e scripts](../../em-desenvolvimento/2026-12-29-lab04-desempenho.md). Cópia isolada c920302: Lago replica 32 conjuntos de 6 rochas. Piloto Blender CC0 reduz lago 2.020.544→444.800 (-78%) e Main 3.224.290→1.648.546 (-49%) triângulos-base instanciados; cinco rotinas headless passam em ambas. Não são FPS nem custo renderizado. Benchmark fixo por 8 setores + resumo frame-time preparado; medir 720p no alvo, comparar TPS e testar percurso vivo antes de integração. Candidato GLB no ZIP de entrega ou regenerar via script; hash verificado. Preservar A/B, P0 e escopo.

### Asset Lab V2 — humanos, infectados e interiores (29/12)
[Relatório e scripts](../../em-desenvolvimento/2026-12-29-catalogo-assets-laboratorio-v2.md) e lock: 33/33 instanciados, 6 humanos Rocketbox MIT com 80 ossos e escala corrigida; Security_Female_01, Business_Female_01, Male_Adult_02, Medical_Male_01, Police_Female_01 e Police_Male_02. 16 zumbis Polyy CC0 reprovados no estilo, usar só doador zombie_cop (não malha). Três variantes proporcionais Civil/Médico/Policial com 5 clips CC0 transferidos no rig de 80, todos mudam pose; falta contato pés/IK (até 125mm), mãos, animações humanas UAL e arte final. 5 props Poly Haven CC0: mesa de 6 gavetas, armário 2 portas/2 gavetas, cama, cadeira de rodas, rádio; 3 pilotos (-72,9% triângulos nesses três). Candidatos ainda não integrados, verificar TPS e Lab04. Preservar P0/A-B.
