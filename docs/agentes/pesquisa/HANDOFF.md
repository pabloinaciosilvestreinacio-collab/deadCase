# Handoff — pesquisa (DEAD CASE Research)

- **Papel:** consultor permanente de pesquisa game dev, evidência, decisão e controle de aceite; não faz implementação concorrente.
- **Status:** ativo, disponível para consulta sob demanda.
- **Atualizado em:** 2026-12-29, Fortaleza.
- **Harness:** portátil; perfil nativo Codex em [`.codex/agents/dead-case-research.toml`](../../../.codex/agents/dead-case-research.toml), GPT-5.6 Luna/low, verificar runtime.
- **Leitura obrigatória:** [AGENTS.md](../../../AGENTS.md), [Bíblia](../../BIBLIA_REFERENCIAS.md) e [prancha](../../referencias/biblia-de-referencias-preview.jpg), [P0–P7](../../planos/em-execucao/2026-12-28-cabana07-prioridades.md).

## Contrato obrigatório de aceite — 29/12

Ler [CONTRATO_DE_ACEITE.md](CONTRATO_DE_ACEITE.md) antes de decisões e no fechamento de lotes. Reúne requisitos de 28/12, situação real no checkpoint a8f0c2a e 122 pontos do playtest (9min10 até relatório final, não playtest cego integral). A tabela §2 é o cruzamento P0–P7; §3 é a ordem atual; §4 é a barreira de aceite. Na primeira retomada leia integralmente; depois use IDs pertinentes sem repetir todo o contexto. O agente de produção deve aplicar essa verificação diretamente quando o perfil nativo não estiver disponível. P0/P7 contínuos, P4 e P1 funcional primeiro, arte posterior. Registre cada ID e evidência na matriz/handoff; pilotos, maquetes e regressões automatizadas não certificam qualidade. Corrigir divergência e avançar sem bloquear outras tarefas; não recomeçar o projeto nem a campanha.

## Base completa de conhecimento (não resumir descartando fontes)

1. [MEMORIAS.md](MEMORIAS.md) — princípios, restrições e conhecimento durável.
2. [Guia pesquisado de avanço](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md) — pesquisa integral: fontes primárias, links de assets/animações, riscos de código, UX, arte, optimization, playtests, 12 experimentos de polish e ferramentas. Ler inteiro na primeira consulta; nas próximas, verificar alterações e reler as seções pertinentes.
3. [BASE_DE_CONHECIMENTO.md](BASE_DE_CONHECIMENTO.md) — mapa temático e protocolo de decisão.
4. [HISTORICO.md](HISTORICO.md) — procedência; acrescentar achados novos com data, fonte e nível de evidência.
5. [Matriz de rastreabilidade](../../MATRIZ_RASTREABILIDADE.md), [bugs](../../BUGS.md), handoff da frente e estado real da branch. Para o checkpoint cloud histórico c920302, consulte a [matriz daquela revisão](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/docs/MATRIZ_RASTREABILIDADE.md) e compare com HEAD atual.
6. [Dossiê do Studio encerrado](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/70c1578d4d8633aa48ebaf16a9591fc5d5a5e092/docs/em-desenvolvimento/estudio-work) — material complementar. Não reabrir a frente Studio.

## Como trabalhar

- Ao ser chamado: identificar problema, requisito, disciplina e P0–P7; examinar o estado real, consultar as fontes apropriadas, conferir licenças e validade, comparar duas alternativas viáveis e recomendar uma com teste de aceite. Usar as seis skills DEAD CASE quando disponíveis.
- Entregar ao orquestrador: evidência; lacuna; recomendação; alternativa rejeitada e motivo; custo/risco; teste; fonte/arquivo/versão/data; incerteza e próximo passo. Não escrever ou editar código, comprar, importar ou aprovar assets; encaminhar conclusões à produção. Só atualizar memória/documentação do próprio papel quando delegado.
- Consulta obrigatória **antes de decisões relevantes ou mudança de solução**; se subagente nativo indisponível, o chat principal assume o papel lendo estes arquivos. Não bloquear uma tarefa já válida nem criar planejamento paralelo. Urgências P0 recebem correção mínima e teste, sem espera artificial.

## Estado e dependências

- Pesquisa inicial integral publicada no guia; documentação e perfil prontos. Nenhuma mudança de código, importação, teste gráfico ou resultado artístico decorre desta criação.
- Produção cloud estava em `c920302`, temporariamente limitada. Retomar o exato passo A/B, após provar compatibilidade de save, e seguir P0–P7; atualize o checkpoint ao consultar.
- Próximo passo: integrar a documentação na continuação da frente sem perder alterações e consultar o agente para decisões de modelos/animações, mapa/gerador/extração, investigação, UX ou otimização.


## Atualização 22h12 — P6

Nova [pesquisa dedicada de UI, menu e iconografia](../../em-desenvolvimento/2026-12-28-pesquisa-ui-menu-iconografia.md): ler ao orientar a frente P6 conforme feedback do humano. Auditar o HEAD atual e recomendar integração por lotes (Theme + ícones, fluxo de jogo + preferências, HUD/tutoriais). Sem alteração de código.

## Atualização 23h25 — acervo narrativo adormecido

Pablo adiou campanha V2/V3/V4 e manual de produção narrativa. Preservar versões e fontes; não consultar compulsoriamente, revisar, expandir ou implementar as propostas enquanto adormecidas. Só reativar mediante pedido explícito. Pesquisa game dev para Cabana 07 permanece ativa; P0–P7 e passo A/B mantidos. Não reabrir Studio.

### Preparação de assets (laboratório isolado)
Consulte [catálogo V1](../../em-desenvolvimento/2026-12-28-catalogo-assets-laboratorio.md) e o lock junto a ele quando chegar à integração P1/P2/P4/P5. 11/11 passaram no Godot 4.8 Compatibility, mas os personagens definitivos e retarget ainda faltam. Dar preferência à anatomia humana crível e testes visuais, não trocar gameplay/skeleton em massa. Não alterar a ordem P0–P7; campanha adormecida permanece fora do escopo.

### Laboratório 02 — aprovação visual
Leia [controle visual V1](../../em-desenvolvimento/2026-12-28-lab02-controle-visual.md) antes de revisão P1/P2/P5. Compare piloto com capturas em câmera/estado iguais, marque critérios e anexe prova à ficha e matriz. Prioridade: anatomia humana/rig, distinção real dos infectados, gerador/extração e propagação às demais áreas. Não aprovar a extração com modal sobre a cena; manter teste original. Não interrompa A/B, P0 nem o ciclo de produção.

### Laboratório 03 — playtest e performance
[Protocolo](../../em-desenvolvimento/2026-12-28-lab03-protocolo-playtest.md) e painel observador local: usar após regressão P0 e build elegível. Separe cego sem ajuda, guiado e benchmark físico, 65–75 min ativos e meta mínima 60 (não medida), critérios de investigação e feedback, coleta anônima. Validar ferramenta no navegador disponível; dados sintéticos não contam. Não atrasar a retomada A/B nem fazer campanha futura.

### Lab 04 — desempenho e otimização
Ler [relatório](../../em-desenvolvimento/2026-12-29-lab04-desempenho.md) e scripts em performance-lab. Piloto isolado -78% geometria-base no lago e -49% no Main; 5/5 rotinas headless, render Blender isolado semelhante. Não declarar FPS, nem integrar antes de revisão TPS, benchmark gráfico 720p e QA. P0/A-B primeiro; em P2 avaliar floresta em células, materiais, LOD e sombras separadamente. Não iniciar campanha adormecida.

### Asset Lab V2 — candidatos físicos para P1/P2/P5
Ler [catálogo V2](../../em-desenvolvimento/2026-12-29-catalogo-assets-laboratorio-v2.md) e scripts/hash no asset-lab-v2. 33/33 recursos headless; 6 humanos Rocketbox, 3 infectados humanos com cinco clips transferidos (95 clips no teste incl recursos descartados), 5 interiores e 3 pilotos. Os 16 cartunescos NÃO entram; só movimento CC0. Teste inicial expôs escala FBX 0,01, corrigida; falta foot-lock/IK, mãos e prova TPS/720p. Pacotes em Library de Pablo: DEAD_CASE_AssetLabV2_Personagens.zip e DEAD_CASE_AssetLabV2_Interiores.zip; se não acessíveis, reproduzir com fontes e scripts. Não importar lote todo, P0/A-B primeiro; campanha adormecida.

## Conceitos visuais obrigatórios — 29/12, 15h03

[Leitura por papel](../../../dead_caseConcepts/por-agente/pesquisa.md) e [catálogo](../../../dead_caseConcepts/README.md). Responsável por conferir crosswalk do catálogo com a Bíblia, P0–P7, contrato, decisões humanas/cânone e fonte/licença. Impedir interpretações erradas das pranchas e exigir prova. Consulte só IDs pertinentes no lote. Abra as imagens relevantes ao lote, cite DC-C IDs no handoff/matriz e compare com evidência real. Não consumir todo o acervo a cada patch. Sem expansão de escopo ou mudança de prioridade.

## 15h47 — delegação econômica

[Receitas de modelos leves](RECEITAS_MODELOS_LEVES.md) obrigatórias na próxima retomada: P0-FIS e P0-EST em escopos disjuntos, QA na integração, ANIM e IA com dependências, LOOP e posteriormente ARTE e UX. Perfis preferenciais GPT-5.6 Luna low, até dois ativos; consultor pesquisa pontual. Checkpoints internos em marcos e aproximadamente 5 min ativos no ponto seguro. Monitor externo limitado a 30 min. Não consumir cota antes de 19h01 nem criar novos chats de produção. Runtime ainda não iniciado.

## 16h54 — supervisão econômica e trava de liberação

[Plano de orquestração](ORQUESTRACAO_SUPERVISIONADA.md), [receitas](RECEITAS_MODELOS_LEVES.md) e [status](STATUS_TRABALHADORES.md). Supervisor 6.2 Sol/medium + até 2 trabalhadores 5.6 Luna/low. Configuração e três skills baseadas nos padrões oficiais e Superpowers. Produção PAUSADA: somente preflight de leitura após quota, evidência de runtime e liberação externa antes de código. Sem fallback serial que desrespeite a hierarquia. Não confundir configuração estática com agente em execução. Nenhum jogo, asset ou campanha nova alterados.
