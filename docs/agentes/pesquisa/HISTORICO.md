# Histórico — pesquisa

## 2026-12-28 — Consolidação da pesquisa e criação do papel permanente

- **Harness:** Dev Junior / coordenação, com pesquisas anteriores das seis disciplinas.
- **Plano:** [P0–P7](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md).
- **Bíblia consultada:** [texto](../../BIBLIA_REFERENCIAS.md) e [preview](../../referencias/biblia-de-referencias-preview.jpg), iconografia/UI, mood, geometria, ambiência e época 2003.
- **O que foi feito:** vinculada pesquisa integral publicada em `4bdd3a77` e aprofundada em `b6012ad`, com 12 experimentos, identificação de riscos do save e propostas por disciplina; criado perfil Codex nativo e memória portátil; AGENTS.md exige consulta antes de decisões relevantes.
- **Resultado:** papel consultor registrado no repositório, sem código de jogo alterado, execução de runtime, download de asset ou nova frente de implementação. Configuração disponível em clientes Codex que suportam perfis customizados; fallback pela leitura dos documentos.
- **Commit:** `docs(agentes): registrar consultor permanente de pesquisa do Dead Case`.
- **Próximo passo:** consultar na retomada da produção; manter pesquisa e evidência atualizadas por demanda.

## 2026-12-28 — Aprofundamento UI, menus e iconografia

- Bíblia consultada nos blocos de iconografia/UI, mood, ambiência e época; skill dead-case-ux aplicada. Inspeção estática do game_ui.gd em c920302, fontes oficiais Capcom, PlayStation, Xbox, Godot e catálogo/licenças dos autores.
- [Pesquisa dedicada](../../em-desenvolvimento/2026-12-28-pesquisa-ui-menu-iconografia.md) inclui direção artística, recursos com licença, atlas, fluxos, opções, ensino ambiental e testes. Nenhuma alteração de código nem asset importado. Vinculada ao plano P6 e ao guia; próximo passo: produção aplicar o lote elegível sem perder saves ou desviar do andamento.


## 2026-12-28 — Tratamento cinematográfico V4

- Bíblia textual e preview consultados (mood, geometrias, ambiência e 2003); AGENTS, P0–P7, matriz, bugs, V2/V3 e registros D-01–D-06 em c920302 consultados. Pesquisa em fontes BAFTA/BFI, Naughty Dog, GDC, Remedy, Capcom, Frictional e Supermassive.
- [Tratamento V4](../../em-desenvolvimento/2026-12-28-tratamento-cinematografico-v4.md) entregue em livro/PDF à coautoria: 30 cenas, sete capítulos, diálogos, viradas, desenvolvimento e critérios de QA. Evidência: proposta editorial, nenhuma implementação ou playtest. Não alterar a frente atual ou cânone sem revisão dos autores.


## 2026-12-28 — Pesquisa de pipeline narrativo profissional

- Consultadas Bíblia textual/preview (mood, ambientação, geometria e época), AGENTS, P0–P7, mapa de pistas, V4 e game_state.gd/dossie.gd/checkpoint.gd em c920302. Fontes de equipes e documentação primária listadas no [manual de produção narrativa](../../em-desenvolvimento/2026-12-28-pipeline-narrativo-estudio.md).
- Resultado: roteiro em 9 etapas, ficha aplicada à recepção e ao rádio, exemplos de linhas e estados, shot list e matriz QA; nenhuma implantação, novo asset, gravação ou alteração de cânone. A produção retoma o A/B e prioridades atuais, aplicando o método quando relevante.

## 2026-12-28 — Acervo narrativo adormecido (23h25)

- Pablo adiou a campanha expandida e o processo narrativo de estúdio. Preservados V2, V3, V4 e manual com status explícito e regra no AGENTS, base, memória e handoff. Bíblia textual e preview consultados (ambiência, época, geometria e UI); P0–P7 preservados. Nenhuma alteração de jogo, cânone ou prioridade ativa. Reativar somente por pedido humano.
- 28/12/2026 — Laboratório V1: 11/11 assets instanciados fora da Cabana 07. Prop médico piloto com redução moderada validada visualmente em render isolado; primeira decimação recusada. Catálogo, lock, script e laudo versionados em `docs/em-desenvolvimento/asset-lab/` e [catálogo](../../em-desenvolvimento/2026-12-28-catalogo-assets-laboratorio.md). Nenhum binário ou código de gameplay incorporado à main.
- 28/12/2026 — Lab 02: quatro pranchas comparativas reais versus Bíblia (geometria, mood, ambiência, época), 17 critérios de aceite e ficha de evidência. [Relatório e pranchas](../../em-desenvolvimento/2026-12-28-lab02-controle-visual.md). Inspeção de capturas existentes c920302; nenhum novo render de jogo, asset integrado, teste físico ou aprovação final. P0–P7 e produção A/B preservados; campanha adormecida.
- 28/12/2026 (virada local 29/12) — [Lab 03](../../em-desenvolvimento/2026-12-28-lab03-protocolo-playtest.md): protocolo, painel local, CSV, resumo Python, teste de lógica/DOM e relógio simulados. Bíblia consultada (UI, mood, ambiência, geometria, 2003); evidência sintética: 70 min ativos/75 decorridos, fricção e ajuda corretamente separados. Chromium ausente, instalação impedida; teste real de navegador, sessão humana e desempenho pendentes. Nenhum código do jogo ou ordem do plano alterados.

- 29/12 00:14 — Lab04: análise real c920302, reprodução de seis rochas decimadas, inventário base/piloto + cinco rotinas headless, render comparativo e benchmark gráfico preparado. Não integrado nem medido em GPU; referência `docs/em-desenvolvimento/2026-12-29-lab04-desempenho.md`.

- 29/12 00:27 — Lab V2: Bíblia consultada (geometria, ambiência, época), 33/33 instanciados em Godot 4.8 Compatibility headless, 95 clips com mudança de pose. Rocketbox MIT, Polyy CC0 (malhas descartadas, doador de movimentos), Poly Haven CC0. Corrigida escala FBX e preparado retarget de três infectados com ressalvas de foot-lock; 5 props e 3 pilotos, render antes/depois. [Catálogo](../../em-desenvolvimento/2026-12-29-catalogo-assets-laboratorio-v2.md). P0 e código de produção intocados.

## 2026-12-29 — Contrato de aceite obrigatório

- Revisão comparativa do playtest humano de aproximadamente 9min14s, frente `frente/cloud-qualidade-visual` em `a8f0c2a`, Bíblia/prancha visual (quatro blocos) e P0–P7 de 28/12.
- [Contrato de aceite](CONTRATO_DE_ACEITE.md): tabela acordos/estado/correções, 122 pontos com IDs e critérios, sequência P0/P4/P1 funcional e barreira de aceite por evidência. Provas de piloto e automação não promovem entrega. Gravação privada não publicada.
- Configuração do perfil, handoff, memória, índice, AGENTS.md, plano e skill de produção atualizados; não houve alteração de cenas/código do jogo, não houve merge e não consumiu quota Codex. Atualização é documental, não prova de correção.

## 2026-12-29 — Curadoria de conceitos e distribuição obrigatória por papel

- Origem: upload humano 794974ed971676ffa2c32327dc64b769b798fad9. Bíblia consultada (iconografia/UI, mood cores, geometria, ambiência e época 2003). Revisadas visualmente as 32 imagens; 30 DEAD CASE aptas a referência, 2 CONVERGE excluídas; MP4 CONVERGE identificado pelo nome, não reproduzido.
- [Índice geral](../../../dead_caseConcepts/README.md) e oito recortes por agente, vínculos aos handoffs e regras/skills de pesquisa/produção; .gdignore evita importação. Todos os binários originais preservados.
- Resultado: briefing e aceite rastreável por DC-C IDs; critérios de conflito e prova. Sem jogo ou arte implementada, teste runtime ou aprovação de variante nesta entrega; seguir prioridades vigentes.

## 2026-12-29 16h54 — equipe supervisionada

- Pedido: parar produção até foco em subagentes de baixo processamento supervisionados por um modelo superior. Catálogo da conta confirmou 6.2 Sol/medium e 5.6 Luna/low; leitura da Bíblia textual, prioridades e contrato preservados. Configuração pronta, não execução. Fonte oficial OpenAI Subagents, Skills e Superpowers documentada no [plano](ORQUESTRACAO_SUPERVISIONADA.md).
- Perfis existentes preservados, bloqueio pré-liberação explícito e revisão de marco; skills locais enxutas com fontes. Monitor deve obter prova efetiva do runtime antes de liberar, sem desviar do plano. Nenhuma mudança no jogo.
