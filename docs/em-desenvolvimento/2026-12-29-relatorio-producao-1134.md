# DEAD CASE — relatório integral de produção, 29/12/2026

**Janela:** 11h01–11h34, Fortaleza. **Branch de produção:** `frente/cloud-qualidade-visual`. **Base:** [e999c34](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/commit/e999c347f12602b5506b0eb0258f9295e4f726a0). **Checkpoint final:** [a8f0c2a](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/commit/a8f0c2af2cf7e232a7ff22f82f3ddb0ca6c1eabe). 15 novos commits em 3 lotes publicados; 138 arquivos alterados na comparação. O quarto lote falhou por limite de uso, sem novo commit publicado. A plataforma indicou 19h01 para nova tentativa; não é garantia de liberação. Main de produção não foi mesclada. Não há dados de consumo exato de tokens.

## Cronologia comprovada
- **11h01**: retomada antecipada aceita, mesma tarefa e checkpoint e999c34.
- **11h12**: [ed27c2a](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/commit/ed27c2a8b07ffd7963dcd572b4ec25771e9c1cfc), seis commits, 20 execuções: 15 clipes no piloto policial, recarga e coleta, seis candidatos de elenco, pista P-03, menu V2 e redução de geometria das rochas.
- **11h22**: [663b151](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/commit/663b151f76727161b91c83842bcb3de97c76f8e0), seis commits, 21 execuções: apoio/IK, elenco opcional na Main, F reconstrução espacial, G etiqueta de mala, mapa atualizado, medição de memória.
- **11h28**: a8f0c2a, três commits, 23 execuções: um esqueleto por ator no piloto, distinção do brute, bancada do gerador, iluminação, maca e acessório digital da pistola.
- **11h30**: Pablo observou que a pistola não era a referência previamente mostrada. Direção de arte corrigida na tarefa; [referência visual CC0](https://polyhaven.com/a/service_pistol). A substituição ainda não foi publicada.
- **11h34**: quota interrompeu o lote seguinte; HEAD a8f0c2a intacto.

## Auditoria por prioridade
| Prioridade | Entrega publicada / evidência | Pendência |
|---|---|---|
| P0 Estabilidade | 34 verificações de integração e 23 execuções finais, 4 percursos (ordens e entradas alternativas), restauração F/G, morte, gavetas, HUD, diário, desfechos do paciente. | Teste manual cego; assegurar estabilidade quando piloto deixar de ser opcional. |
| P1 Elenco e animações | Piloto 15 clipes, seis candidatos e sete instâncias; esqueletos únicos no piloto, recarga/coleta, correção da passada e mão de apoio. Brute com aparência/postura distinta. | Arte não aprovada; contato dos dedos/início dos golpes, transições e expressão, contraste e custo gráfico. Substituição do elenco padrão ainda não ocorreu. |
| P2 Mapa | Posto D-06 com bancada, prancheta, receptor e foco de luz. Maca de resgate com colisão, clareira e ângulos limpos. | Hotel principal, setores secundários, arquitetura/interiores detalhados, vegetação, relevo, placas e acabamento integral da fase. |
| P3 Investigações | P-03 marcas na trilha; reconstrução F cruzando D-04/D-06/P-03 e caminho até clareira; P-04 etiqueta de mala cruzada com capa do caderno em G; marcadores e passagem de serviço persistem. F/G opcionais, sem inventar autoria. | Revisar a experiência real A–G, pistas e ritmo; manter fatos, relatos e inferências separados. Nenhuma duração humana confirmada. |
| P4 Mecânicas | Recarga e coleta por entrada real; testes de contato, esquiva, combate e quatro rotas. | Polimento e teste humano de furtividade/distração/combate/fuga; sincronia de animações e feedback. |
| P5 Objetos e atmosfera | Bancada, luz localizada, maca e prop visual original da pistola. | Usar/comparar referência visual de pistola já pesquisada; kit, bandagem, fusível, objetos em gavetas e materiais/atmosfera ainda precisam revisão visual. |
| P6 UX | Menu V2 com hierarquia e foco, ícones próprios de bandagem, munição, pistola e chave; mapa marca pistas descobertas e entrada de serviço, diário e F/G. | Comprovar aderência ao conceito V2 aprovado; idioma/região, remapeamento, áudio, navegação completa por controle, acessibilidade e tutorial ambiental. |
| P7 QA e desempenho | Rochas 63.127 → 13.885 triângulos por conjunto (-78%); 32 instâncias preservadas. FPS não validado no PC. Piloto de elenco com memória menor. | Medir execução gráfica no i3-7100/HD630/4 GB a 720p, 30 FPS alvo; tempo mediano/p95, memória e estabilidade. Playtest cego de 65–75 minutos ativos. |

## Métricas e limites
- **Apoio dos pés:** 94,3 → 24,3 mm de deslocamento horizontal médio nos mesmos 30 pares amostrados perto do chão; redução de aproximadamente 74%. Ainda há deslizamento; não comparar diretamente com ensaios de amostragem diferente.
- **Mão:** erro de palma inferior a 1 mm em quadro de teste específico; não prova contato contínuo nem dedos corretos.
- **Lago:** 529.951 → 439.795 primitivas renderizadas na câmera de ensaio; 398 chamadas em ambas as versões. Software llvmpipe 401,4 → 367,1 ms/quadro, sem extrapolar para hardware real.
- **Memória:** pico RSS médio do piloto completo 513,7 → 494,3 MiB, redução de 19,4 MiB em processos headless; base final 435,6 MiB, piloto ainda +58,7 MiB. Não mede VRAM nem FPS.
- **23 execuções finais:** não somar as baterias de 20 e 21 como testes exclusivos; elas cobrem regressões repetidas. Logs e capturas foram produzidos em ensaios automatizados, não em playtest humano.

## Galeria de evidências (Godot)
- [Elenco TPS](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/a8f0c2a/docs/evidencias/plantao/elenco.jpg), [recarga e coleta](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/a8f0c2a/docs/evidencias/rocketbox/coleta).
- [Pistola provisória](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/a8f0c2a/docs/evidencias/plantao/mira.jpg), [posto e resgate](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/a8f0c2a/docs/evidencias/plantao).
- [Menu V2](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/a8f0c2a/docs/evidencias/menu-v2).
- [Trilha norte, F/G, diário e regressões](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/a8f0c2a/docs/evidencias/trilha-norte).
- [Lago](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/tree/a8f0c2a/docs/evidencias/lago).
- [Matriz atualizada](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/a8f0c2a/docs/MATRIZ_RASTREABILIDADE.md).

## Próxima produção: estratégia de economia
**Sem reiniciar, sem merge e sem reabrir labs.** As duas skills novas são um roteador do ciclo de produção e um consultor de pesquisa focado. Não substituem as seis especialidades nem as leituras obrigatórias. Não repetem a Bíblia, matriz, pesquisas ou logs. Evitam novas pesquisas quando já há resposta, relatórios de microajustes, recarregar arquivos grandes, agentes redundantes e duplicação das baterias de QA. Testes direcionados durante mudanças pequenas e regressão completa ao fechar lotes, com checkpoints seguros e evidência real. Não há promessa de consumo específico de tokens.

Ordem de retomada: P0 proteger saves/rotas; P1 qualidade de elenco, animações e revisão de arte; P2 mapa/arquitetura e interiores; P3 investigar A–G; P4 polimento de mecânicas; P5 props e atmosfera, incluindo corrigir a referência visual de pistola no lote já em andamento; P6 UI/acessibilidade; P7 medir/testar continuamente. A lista é o mapa de decisão, não uma fila rigidamente serial. Priorizar dependências e entregas elegíveis, e não esquecer nenhuma pendência.

**Conclusão:** o jogo continua testável em ensaios automatizados e ganhou funcionalidades reais; ainda é uma versão de produção experimental, não a fase final. Não há prova de uma hora de gameplay humano, 30 FPS no PC alvo nem aprovação final de personagens/mapa/UI.
