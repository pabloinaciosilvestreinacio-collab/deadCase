# DEAD CASE — Laboratório 02: padrão de aprovação visual V1

**Data:** 28/12/2026, Fortaleza. **Finalidade:** ferramenta de revisão de arte para a Operação Cabana 07, não novo plano nem implementação. **Base consultada:** `main` f4e32431a2603268d9fad3458af4b311eca76b04, produção `c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb`, Studio arquivado `70c1578`. AGENTS, Bíblia [texto](../BIBLIA_REFERENCIAS.md) e [prancha](../referencias/biblia-de-referencias-preview.jpg), P0–P7, matriz, bugs, PRODUCAO_07, créditos, relatório de remodelagem, arquitetura e percurso consultados. Blocos: geometria, mood, ambiência, iconografia e época 2003. Não alterar a Bíblia/cânone. Campanha futura permanece ADORMECIDA.

## 1. Diagnóstico por evidência

As pranchas abaixo confrontam **capturas versionadas no checkpoint** com recortes da Bíblia original fornecida pelo humano. Não são capturas novas nem renders de uma remodelagem; referências são princípios de composição, proporção, material e ambiência, nunca assets para copiar. Não compare pixel a pixel com outra obra: compare critérios. O próximo antes/depois real deve ser obtido pela produção com a mesma câmera e configuração.

- [01 — Humanos](visual-lab/01-humanos.jpg): policial/parceiro, ensaio de recepcionista, paciente.
- [02 — Infectados](visual-lab/02-infectados.jpg): Common, Stalker, Brute.
- [03 — Arquitetura](visual-lab/03-arquitetura.jpg): recepção, cabana, enfermaria.
- [04 — Mundo](visual-lab/04-mundo.jpg): gerador, extração e lago/floresta.

A maior reprovação é o acabamento humano/artístico, não a falta de todas as mecânicas. Três variantes de infectados têm clipes próprios e diferenças visuais, mas as fotos não provam deformação natural, passos nem distinção de comportamento. Recepcionista R04 é ensaio com sorriso/mão fixos; paciente em rig parcial; parceiro percorre dois metros e permanece na entrada. A recepção A-frame existe, mas interiores e solo continuam simples; leitos de Cabana 07 e enfermaria têm pouco contexto funcional. Gerador tem transição de energia testada, ainda modelo provisório. Extração tem um modal encobrindo a cena: **não há prova limpa suficiente para julgar a clareira**. O lago apresenta margem/vegetação repetitiva com pouca variação e profundidade. A prancha turística e placas físicas são avanços preserváveis; conferir todas as bifurcações.

| Setor / checkpoint | Estado de arte | Ação prioritária | Prova ainda faltante |
|---|---|---|---|
| Policial, parceiro | Parcial / reprovado pelo humano | Piloto humano realista, roupa/rig e materiais; propagar ao parceiro | Frente, perfil, costas, close mãos/rosto, TPS, vídeo de movimento |
| Recepcionista | Ensaio, não aprovado | Ajustar pose, gesto, expressão, cabelo, roupa, identidade; não substituir funcionário canônico automaticamente | Diálogo, olhar e mãos, aproximação, retorno/interação |
| Paciente | Parcial | Corrigir apoio, gestos e expressão, roupas e sinais sutis de enfermidade | Perfil sentado, saída/retorno, interação e decisão |
| Common/Stalker/Brute | Reprovado como acabamento | Diferenciar anatomia humana, roupa, marcha e postura, sem distorcer malha | Três silhuetas em luz igual e clipes em movimento real |
| Recepção | Parcial | Preservar A-frame; terreno, caixilhos e interiores, placa e luz | Entrada, interior, saída e colisão de câmera |
| Cabana 07 / enfermaria | Parcial | Identidade distinta, mobiliário e evidências coerentes, luz e passagens | Portas nos dois sentidos, retorno, interação e enquadramento |
| Depósito | Revisão pendente | Gavetas físicas e conteúdo, sem itens flutuantes | Aberta, fechada, coleta, persistência, colisão e saída |
| Gerador | Reprovado pelo humano | Usar candidatos do Lab 01 como base da representação virtual, painel, fixações, materiais e iluminação | 3 ângulos + reserva/rede, teste de energia |
| Extração | Reprovado; visual encoberto | Clareira física e caminho de retorno, marcador discreto, luz e terreno | 3 ângulos limpos antes do modal; conclusão original preservada |
| Lago, trilhas, floresta, mapa | Parcial | Margens orgânicas, relevo, densidade/variação, sinalização física | Chegada, cruzamentos, cais, retorno, mapa coerente com posição real |
| Hotel / cabanas secundárias / corredor | Sem prova suficiente | Revisar escopo existente e completar quando elegível | Cobertura de cada setor, geometria navegável e retorno |

## 2. Rubrica de aprovação (sem média que esconda defeito)

Cada critério aplicável recebe **0 = reprova; 1 = parcial; 2 = atende com evidência; NE = não avaliado**. NA só com justificativa expressa. Para aprovar um asset/setor, todos os gates críticos devem estar em 2 e nenhum aplicável pode ficar em 0 ou NE. Um 1 é aceito apenas como *piloto em andamento*, nunca final. Aprovação técnica ≠ aprovação visual ≠ aceite humano. Em caso de falta de evidência, mantenha estado NE, não marque 2 por suposição. Os limites abaixo são metas de projeto/QA propostas para comparar, não medições do checkpoint.

### P1 — Humanos e infectados
| ID | Gate crítico | Como comprovar |
|---|---|---|
| H01 | Anatomia crível / escala | Frente, lateral, costas e 3/4 no mesmo piso, régua em metros e pose neutra; proporções adultas naturais (referência geral de ~7–8 cabeças, não regra rígida de diversidade). Mãos com dedos legíveis, pés e pescoço sem dobra impossível. |
| H02 | Silhueta / identidade / 2003 | Desaturar uma captura de 3/4 e outra de TPS. Identificar papel e cada infectado sem depender de cor, texto, ícone ou mutação exagerada. Roupa funcional, cabelo, equipamento, pose e volume proporcionais; não copiar personagem de referência. |
| H03 | Mesh e materiais | Inspecionar close de rosto, mãos, cabelo, roupa/solas em iluminação neutra e Main. Sem interseções, costuras abertas, pele plástica ou cores sem escala; textura de roupa e desgaste pontual. |
| H04 | Deformação e apoio | Captura em 30fps de caminhada, corrida, agachar, mira/strafe, recarga, interação, impacto, morte; observar quadril, joelhos, ombros, cotovelos, mãos e contato de pés, objetos e chão. Sem patinação perceptível, estiramento ou clipping persistente. Estado sentado e gestos para NPC aplicáveis. |
| H05 | Leitura em TPS | Distância e FOV reais em exploração e mira; transições sem salto visual de escala ou câmera, cabeça/ombro/equipamento sem obstruir interface, nenhuma colisão nova. |
| H06 | Diferenciação infectados | Common: leitura humana ordinária degradada; Stalker: mais ágil/baixo e assimétrico; Brute: robustez humana e peso. Filmar aproximação, alerta, busca, ataque fictício, reação e queda; testar navegação/colisão e nenhum bloqueio de rota. |
| H07 | Pipeline / regressão | Origem e licença, rig/rest pose/bone map, clipes e import reproduzível, LOD/material, memória e tempo de quadro. Não substituir CharacterBody/Input/IA para encaixar uma malha. Preservar 31 verificações e rotas. |

### P2/P5 — Arquitetura, objetos e atmosfera
| ID | Gate crítico | Como comprovar |
|---|---|---|
| E01 | Volumetria e escala habitável | Exterior frontal/3/4, interior, saída; portas/janelas/peitoril, telhado, vigas e paredes com espessura; personagem de referência no piso; teste de circulação, câmera e colisão. |
| E02 | Função e narrativa | Recepção: balcão, livro/chaves e pistas; Cabana 07: ambiente de hospedagem alterado pela observação, sem inventar cânone; enfermaria: leitos, cortinas, armário/equipamento; depósito: prateleiras e gavetas; gerador: equipamento/tarefa fictícia. Interiores distinguíveis sem rótulo. |
| E03 | Materiais e construção | Escala/textura de madeira, metal, piso e vidro; variação com desgaste onde faz sentido. Não aceitar caixas planas revestidas como acabamento. Evitar repetir textura ou objeto de forma evidente em sequência; luz coerente com luminárias. |
| E04 | Orientação física / mapa | Norte −Z e lago a oeste; mapa turístico e placas impressas coerentes com posição e caminhos reais. Todos os marcos nomeados (entrada, recepção, Cabana 07, depósito, enfermaria, gerador, extração, hotel e setores pertinentes). Confirmar bifurcações em percurso e retorno, não apenas editor. |
| E05 | Gerador | Prop virtual crível, painel visualmente distinguível, conduítes e ventilação cenográficos, ferramentas, suporte e iluminação. Não simular operação industrial real. Comparar antes/depois e preservar teste `energia.gd` correto/incorreto/reinício. |
| E06 | Extração | Três vistas antes de acionar ExtractionPoint: aproximação, vista lateral e saída/retorno. Ocultar apenas GameUI/WorldPromptLabel para a prova de arte, manter placas físicas. Depois rodar extração original com HUD e relatório. Sem texto gigante como substituto de geometria. |
| E07 | Lago e floresta | Margem irregular, relevo e caminho contornável, vegetação por camadas de profundidade, materiais úmidos, água com movimento sutil viável em GL Compatibility. Névoa fria não pode ocultar as rotas nem exigir Forward+. |
| E08 | Objetos e escala | Kit médico/bandagem/fusível, móveis e itens em gavetas; escala em metros, posição e uso legíveis no cenário; estados de coleta e persistência. Compare candidatos V1 antes de integrar. |
| E09 | Iluminação | Exterior frio azul/ciano com fontes quentes pontuais, interior quente/frio por função; separar primeiro plano do fundo, preservar leitura de portas, pistas, inimigos e UI. Compare dia/estado e energia; sem esmagar pretos, saturação excessiva ou truques pesados. |
| E10 | Desempenho e regressão | Câmera, salvamento, itens, energia, IA, rotas e saída passam; medir cena em 720p real, GL Compatibility, hardware alvo. 30fps/33,3ms é alvo, não certificação. |

## 3. Protocolo reproduzível de comparação

1. **Fixar base:** SHA, Godot 4.8, GL Compatibility, seed quando controlável, resolução interna e janela 1280×720 (se disponível), escala 100%, posição/transform da câmera e FOV, estado do jogo (energia, hora, luz, inventário, variante), preset gráfico. Se a imagem antiga é 960×540, refazer captura-base a 720p antes de comparar ou identificar a diferença. Não fingir igualdade.
2. **Humano:** ficha frente/perfil/costas/3⁄4 em luz neutra, close de mãos/rosto, TPS exploração e mira. Capturar vídeos curtos das ações H04/H06, com escala e plano de chão; verificar o quadro problemático em velocidade normal e pausado.
3. **Ambiente:** três ângulos por setor (entrada, interior/área jogável, saída), um vídeo de ida e retorno. Usar duas versões: prova de arte limpa, HUD desligado; prova funcional com HUD/contexto. Não desligar colisão, inimigos ou gameplay para mascarar defeitos. Se a cena de captura usa script/câmera de teste, documentar.
4. **Não confundir referência com teste:** referência artística fica em coluna separada; antes/depois só com capturas de builds. Registrar o que mudou, o que não mudou e a distância do alvo.
5. **Teste funcional:** executar testes existentes pertinentes (verificar nomes no HEAD: `tests/integracao_cabana.gd`, `tests/percurso.gd`, `tests/energia.gd`, `tests/entrada.gd`, `tests/trilhas.gd`, `tests/recepcao.gd`, `tests/mapa_visitante.gd`, checkpoint etc.). Salvar log e SHA; entradas simuladas não equivalem a playtest cego.
6. **Medição:** registrar CPU/GPU/RAM, renderer, preset, viewport, draw calls, mediana/p95 frame time e picos, memória e duração de percurso. Hardware alvo i3-7100/HD630/4 GB, meta 720p/30fps. Não extrapolar llvmpipe. Medir antes/depois no mesmo aparelho.
7. **Gate:** preencher [ficha de aprovação](visual-lab/ficha-avaliacao.json), registrar no handoff e matriz. Se houver falha crítica, corrigir menor causa e repetir a prova. Se houver falta de evidência, manter pendência. Não abandonar P0/A-B, estender a campanha ou reabrir Studio. Uma melhoria de arte não justifica reiniciar planejamento.

### Nomes de evidência
`<sha-curto>/<setor>/<estado>_<angulo>_<resolucao>_<render>.<ext>`, p.ex. `abc1234/gerador/rede_interior_720p_compat.png`. Referenciar caminho versionado em doc/commit; logs separados de vídeo e imagens. Nunca commitar saves pessoais, builds, cache ou segredos.

## 4. Sequência de aplicação no próximo ciclo elegível

- P0: continuar o passo A/B e preservar save/rotas; não antecipar trabalho concorrente.
- P1: um piloto protagonista e um infectado (Common) com gates H01–H07; depois propagar para elenco/variantes e revisar todas as ações. Use fontes e clipes do [Lab 01](2026-12-28-catalogo-assets-laboratorio.md) quando adequados e legalmente verificados. Manequim de teste não é personagem final.
- P2/P5: gerador e extração são alvos de alto impacto já reprovados; fazer um setor completo com fotos e passagem, propagar o padrão para todas as áreas. Não perder mudanças existentes.
- P6: consultar especificação de UI e mockups V2 aprovados como direção, ainda não funcional.
- P7: repetir medição, regressão e percurso cego. Meta da fase 65–75 minutos ativos, pelo menos 60, sem filler; esta análise visual não certifica isso.

## 5. Fontes de evidência

- [Bíblia original](../BIBLIA_REFERENCIAS.md) e preview versão main.
- [Matriz do checkpoint](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/docs/MATRIZ_RASTREABILIDADE.md) (vínculos exatos para capturas do elenco e mapa).
- [Arquitetura do resort](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/docs/ARQUITETURA_RESORT.md).
- [Percurso](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/docs/PERCURSO.md) e [relatório de remodelagem](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/docs/RELATORIO_REMODELAGEM.md).
- [P0–P7](../planos/em-execucao/2026-12-28-cabana07-prioridades.md), [Lab 01](2026-12-28-catalogo-assets-laboratorio.md).

**Resultado do Lab 02:** análise documental e visual de capturas existentes e critérios de aceite operacionalizáveis. Nenhuma alteração de gameplay, construção ou modelo, execução gráfica nova, playtest ou medição física foi realizada neste laboratório. Não há nenhum setor/artista reclassificado como aprovação final.
