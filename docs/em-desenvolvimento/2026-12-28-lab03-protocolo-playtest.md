# DEAD CASE — Laboratório 03: playtest e qualidade da experiência

**Data:** 28/12/2026 (Fortaleza). **Escopo:** Operação Cabana 07. **Base:** main 08b2da4daa6176a6e3833022fcc6ff311c0a1907, produção c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb. Consultados AGENTS, Bíblia textual e preview (iconografia, mood, geometria, ambiência, 2003), P0–P7, TESTE_MANUAL, MATRIZ, BUGS, PRODUCAO_07, PERCURSO, Studio casos/recursos, Lab 01 e Lab 02. Nenhum teste humano ou benchmark físico novo executado. Este laboratório prepara instrumentos, não altera a produção nem reativa a campanha futura.

## 1. O que precisamos descobrir

- O jogador entende onde está e o que fazer sem instruções diretas e sem decorar um walkthrough?
- Exploração, leitura física de pistas, dedução, escolha e consequência se conectam de modo satisfatório? A volta por um lugar conhecido muda a situação?
- O medo vem de antecipação, som, isolamento, recursos e comportamento do inimigo, e não de desorientação injusta, câmera ou travamentos?
- A duração é substancial: **65–75 min de gameplay ativo na primeira exploração cega**, mínimo desejado de 60 min, sem repetição artificial. Não estender se o jogador se perde, morre repetidamente ou espera.
- O jogo é agradável mesmo para quem não conhece survival horror? O estilo visual, contraste e HUD sustentam a compreensão?
- O PC alvo i3-7100/HD630/4 GB entrega 720p/30 fps de forma jogável de fato? Tempo de quadro, p95, memória e gargalo observados, não inferidos de llvmpipe.

### Três modalidades que não podem ser misturadas
| Modalidade | Quem | O que responde |
|---|---|---|
| **Cego** | Pessoa 16+ que não viu a solução e não trabalhou na fase; sem walkthrough | Duração, descoberta, terror, diversão, fricção. Registrar ajuda e distinguir conclusão limpa/assistida. |
| **Guiado / QA** | Desenvolvimento ou tester instruído, inclusive quem conhece mapa | Reproduzibilidade, combinações e acessibilidade; não conta como primeira exploração cega. |
| **Benchmark** | Operador técnico, mesmo hardware/settings/passe | Desempenho, frame time e memória, não percepção humana. |

Antes de chamar testers externos, executar P0 e confirmar build jogável de início ao relatório. A base c920302 registra 31 checks e duas rotas simuladas, mas a chave/serviço A/B, setores e acabamento humano continuam pendentes. Testar o que existe agora como piloto de observação, e refazer o teste completo após atingir o escopo. Não mascarar bugs ou prometer 60 min já implementados.

## 2. Equipe, autorização e sessão

- Rodada piloto: 2 pessoas que não viram a fase para descobrir problemas graves, uma por sessão. Após correções, rodada inicial de 5–8 novos participantes, equilibrar experiência baixa e alta em TPS/horror, teclado/mouse e controle quando suportado. Amostra exploratória, não validade estatística ou pesquisa de mercado. Reteste com pessoas novas para reduzir memorização.
- Moderador observa sem sugerir solução; anotador registra eventos em outro dispositivo com o [painel local](playtest-lab/DEAD_CASE_Playtest_Lab03.html) ou a [ficha](playtest-lab/ficha-playtest.csv). Quem joga não vê o roteiro de casos nem a tela do observador.
- Consentimento voluntário, 16+ conforme a proposta do jogo; se menor de idade, seguir autorização de responsável e ambiente apropriado. Informar terror, conteúdo ficcional e direito de pausar/parar sem justificativa. Não induzir medo real com exposição excessiva. Não filmar rostos, vozes, nomes ou dados pessoais por padrão; gravação de gameplay só com autorização explícita. Use código anônimo P001 etc. Não publicar sessões individuais sem autorização.
- Preparar nova partida, slot de QA isolado (nunca substituir save pessoal), build SHA/canal, versão Godot, idioma/controle/dificuldade, CPU/GPU/RAM, resolution/viewport, preset. Registrar se há perfil anterior de jogo. Instalar/configurar antes da sessão; manter teste no hardware real se possível.
- Testador vê menu inicial e escolhe idioma, brilho, legenda e controles com autonomia. O observador pode anotar duração de menu e prólogo separadamente. Começar relógio de gameplay ativo no primeiro controle efetivo, encerrar ao relatório pós-extração ou desistência. **Tempo ativo inclui menus dentro da partida, leitura, exploração, tentativas, mortes e retornos; exclui pausa de vida real, explicação externa, setup e espera fora do jogo.** Se pausou para receber explicação, contabilizar tempo e ajuda separadamente. Não recortar tempo de morte/caminhada para fabricar meta. Registrar total de interrupções.

### Texto neutro para ler ao participante
> Estamos testando o jogo, não sua habilidade. Jogue do jeito que achar natural. Não existe uma forma certa de explorar. Pode pensar em voz alta se quiser, mas não precisa explicar tudo. Se quiser parar, faça isso. Durante o jogo eu só observo; posso ajudar se você pedir ou se houver um bloqueio técnico. No final farei algumas perguntas.

Evitar 'você deve ir ao depósito', 'o gerador está atrás da cabana', 'preste atenção no V-07'. Se perguntar o que fazer, responder inicialmente "O que você espera encontrar agora?" apenas se necessário, sem mostrar caminho. Registre H1 (prompt neutro), H2 (dica ampla sem solução), H3 (instrução direta) e H4 (intervenção técnica). Assistência em menu/acessibilidade pedida pelo participante não deve ser negada, mas registrar a intervenção e separar resultado. Em risco de desconforto, pare.

## 3. Ritmo, percurso e tensão

Os marcos abaixo vêm da direção de produção e são **hipóteses de ritmo**, não cronograma obrigatório ao jogador. Caminho alternativo, revisita e opcionais são válidos; marque a ordem real.

| Marco | tempo alvo acumulado | Pergunta de observação | Ritmo desejado |
|---|---:|---|---|
| Chegada | 0 min | Entendeu direção pela arquitetura/placas? | Curiosidade, segurança aparente |
| Recepção | 7 min | Compreendeu conversa e pistas? | Estranheza, promessa de problema |
| Cabana 07 | 16 min | Encontrou acesso, examinou e investigou? | Vulnerabilidade e primeira ameaça |
| Depósito | 27 min | Descobriu gavetas, recursos e custo? | Escolha e preparação |
| Enfermaria | 35 min | Entendeu situação e decisão sem tutorial explícito? | Decisão moral, alívio/incerteza |
| Gerador | 47 min | Conectou documentos, peça e consequência de ligar energia? | Tensão crescente, recompensa física |
| Retorno pela margem | 57 min | Percebeu mudança no mundo e escolheu rota? | Perigo e mudança de leitura |
| Extração | 67 min | Encontrou ponto físico e compreendeu ação? | Pressão seguida de resolução |
| Fechamento | 72 min | Relatório deixa perguntas claras sem inventar desfecho? | Alívio e vontade de continuar |

Registre início de setor, descoberta de pista, tentativa, conclusão, erro recuperado, momento vazio, combate/fuga/furtividade, morte, dica, pausa e bug. Medir tempo de setor por diferença de entrada/saída; revisitas somam. Não confundir tempo entre marcos com tempo gasto exatamente no puzzle. Marcar início/fim de fricção (aguardando sem saber como avançar); atenção especial a >2 min de desorientação sem descoberta útil e >5 min de repetição estéril. Os limites são gatilhos de investigação, não prova automática de problema.

Após a sessão, pedir para relembrar os momentos de tensão e alívio, associando às áreas visitadas. Notas de tensão 1–5 são relato do próprio participante, nunca diagnóstico. Não interromper o medo a cada minuto para perguntar. O anotador pode registrar observação concreta (parou, retornou, ouviu) sem atribuir emoção; perguntar no debrief. O objetivo não é 5 o tempo inteiro: alternância de ameaça e respiro, sem zona longa de tédio.

## 4. Casos investigativos (roteiro reservado ao QA)

| ID | Questão e fonte | Ação/resultado a verificar | Limite e variantes |
|---|---|---|---|
| A | Hóspedes: D01 + planta/etiqueta/reserva | Reconhece 14 e acomodação 07; gaveta da reserva e chave quando integradas | Não deduzir nome civil; rotular "não implementado" se objeto não existir |
| B | Área proibida: D04 + registro/placas | Ordem 21h40 → 22h15 → 00h32; chave ou acesso de serviço e retorno | Fazer sem chave e recuperar registro; sem atravessar geometria |
| C | AMSC / fichas D02 e D03 | Diferença V-03/V-07, encontro de evidência comum, armário e recurso | D03 antes D02; erro→correção, inventário cheio; não identificar Sam como V-07 |
| D opcional | D05 confrontado com D01/D03/D06 | Identificar contradição/restrição e lacuna no relatório | Não transformar relato/alegação em fato sobre consentimento; omitir sem bloquear |
| E | D06 + D04, fusível e painel | D06 antes D04; 00h14 ≠ 00h32; erro recuperável, consumo único, mudança da energia e rádio | Não atribuir autoria da chamada; recuperar peça se contrato permitir; teste E sem energia |
| F opcional | D04/D06/mapa e pista norte | Relacionar 01h06 a hipótese, reconhecer observatório/atalho quando implementado e retorno alterado | Sair por rota normal sem F, sem atribuir autor |
| G opcional | D01/D02/D05 + mala/livro | Cruzar contexto de alunos e nomes apenas comprovados | Jamais afirmar Sam = V-07; sem G e sem objetos, extração possível |

Para cada caso: oportunidades (chegou/teve acesso), pistas coletadas na ordem real, tentativas, dica usada, conclusão correta/errada/não feita, consequência vista, ficou travado?, estado após checkpoint e reinício. **Não contar D/F/G pulados como falha** se eram intencionalmente opcionais. Cego mede descoberta independente; guiado mede cobertura do sistema. Pedir ao participante que diga o que aprendeu em palavras próprias antes de mostrar o caso; o avaliador compara com fatos/relatos/hipóteses, sem inventar respostas. Não confundir solução memorizada com dedução.

## 5. Matriz técnica de regressão e QA

| ID | Prova e variação | Gate |
|---|---|---|
| T01 | Primeira execução / parser/import, menu, Novo Jogo, idioma PT-BR/EN quando disponível, configurações realmente alteram brilho/legendas/áudio/teclas/HUD, foco, retorno | Impedir início quebrado; ausências são pendências, não passam |
| T02 | Caminhar, corrida, agachar, pular, mira sobre ombro, strafe, transições, recarga/equipar/guardar, interação real E, física e câmera nas cinco portas | Sem clipping/câmera bloqueada ou jogo travado |
| T03 | A/B chave vs serviço, depósito cedo vs tarde, ambas as combinações com ajuda/abandono do paciente; conservar regra de rota | Nenhum softlock; anotar combinações efetivamente executadas |
| T04 | Inventário cheio, gaveta, coleta/consumo/descarte, fusível perdido/recuperação conforme contrato, gerador incorreto e correto, rádio opcional, saída sem D/F/G | Recursos e estados coerentes |
| T05 | Salvar no chão, voltar menu, Continuar, morrer e retomar; porta/gaveta/energia/casos/itens; v1 legado e save corrompido sem perder slot válido, conforme P0 | Não apagar dados pessoais; sem perda/regressão |
| T06 | Furtividade, ruído/distração, fuga, encontro moderado, três infectados Common/Stalker/Brute quando integrados, ações de NPC, dano virtual, morte | Comportamento justo, navegável, feedback claro |
| T07 | Mapa/placas, todos setores, extração limpa sem modal para arte; em gameplay acionar e ver relatório (preservar original), opção D/F/G ausente | Leitura e retorno real |
| T08 | Fonte/contraste, ícones distintos, escala HUD, dica contextual, legendas/pistas de som, remapeamento, opção de câmera/brilho; teste com teclado e controle quando suportado | Não exigir que jogador dependa só de cor/som |
| T09 | Benchmark 720p e hardware alvo + medição de log, frame time e memória; primeira execução fria e repetição aquecida registradas separadamente | Não usar software render como prova de HD630 |

Executar as 31 verificações existentes e scripts pertinentes do HEAD; exemplos na revisão c920302: `tests/integracao_cabana.gd`, `tests/percurso.gd` (alternativo), `tests/entrada.gd`, `tests/energia.gd`, `tests/armario.gd`, `tests/radio.gd`, `tests/dossie.gd`, `tests/checkpoint.gd` (isolado), `tests/menu.gd`, `tests/hud.gd`, `tests/mapa_visitante.gd`, `tests/trilhas.gd`; confirmar arquivos e argumentos no commit real antes de rodar. Reportar cada PASS/FALHA/NE com log. Não contornar etapas chamando interação diretamente no teste manual; não teletransportar/usar invulnerabilidade no cego.

## 6. Questionário de saída (formulário do painel)

Escala de 1 (discordo) a 5 (concordo), NE se não jogou o suficiente. Não colocar resposta desejada na pergunta.
1. Eu gostei da experiência.
2. Eu quis continuar jogando para descobrir o que aconteceu.
3. O jogo me deixou tenso de forma interessante.
4. Eu compreendi o que o jogo esperava de mim.
5. Os enigmas exigiram raciocínio, sem parecer arbitrários.
6. O desafio pareceu justo.
7. Cenário, som e luz contribuíram para a atmosfera.
8. Controles e interface facilitaram minhas ações.

Perguntas abertas: Qual momento mais marcou? Onde ficou confuso ou entediado? O que acredita que ocorreu na Cabana 07 (fato x hipótese)? Qual escolha pareceu ter consequência? O que cortaria ou acrescentaria? Registrou dificuldade visual, sonora, motora ou de leitura? Nota única não substitui observação. Permitir desistência e feedback negativo.

## 7. Critérios de decisão e ciclo

Metas exploratórias sugeridas para a rodada de 5–8, ajustáveis pela coordenação com justificativa:
- **Bloqueante:** 0 travamentos/perda de save/softlocks na rota principal e 100% das regressões obrigatórias aprovadas. A/F/G pendentes não podem ser declarados entregues. Se algum arquivo ausente, NE.
- Duração: mediana de **sessões cegas completas, sem solução direta (H3/H4), ≥60 min**, preferir 65–75. Mostrar n, mínimo/máximo, duração de todas as sessões, completudes e desistências. Se só 1 pessoa completa, não afirmar que meta foi validada. H1/H2 permanecem assistência e precisam ser reportados separadamente; usar também mediana estritamente sem ajuda. Não tratar desistência como duração zero. Não excluir participantes lentos por conveniência.
- Meta inicial 4 em 5 sessões cegas chegam ao relatório sem H3/H4; para amostra diferente, apresentar contagem e proporção, não falsa precisão. Investigar toda desistência e todo bloqueio.
- Mediana diversão/curiosidade/tensão interessante ≥4/5 como sinal, não aprovação automática; cada nota ≤2 abre observação. Clareza e justiça ≥4/5 como alvo. Se ritmo forte porém confusão elevada, melhorar pistas/feedback em vez de simplificar todos os enigmas.
- Casos obrigatórios: proporção de resolução sem ajuda entre quem realmente teve oportunidade; opcionais separados. Nenhum resultado que depende de misturar D06/D04, nem conclusão civil inventada. Investigar qualquer solução por tentativa cega, não aumentar quantidade de passos arbitrários.
- Hardware alvo: média FPS, p50 e p95 frame time, picos >50ms e >100ms, memória do processo, draw calls e GPU/CPU quando disponível. 30fps ~33,3ms é meta; propor p95 ≤50ms como alerta de fluidez para rodada inicial, não substituir meta de 30fps. Nenhum benchmark em hardware diferente valida HD630/4GB. Registrar perfis real e versão.
- Arte: Lab 02 é gate visual separado. Só aprovar após H01–H07/E01–E10 aplicáveis, comparação de mesma câmera e testes. Teste humano elogiar cenário não substitui inspeção técnica.

**Triage:** P0: crash/softlock/perda de save/câmera inacessível/rota impossível, parar e corrigir antes de seguir. P1: bloqueio recorrente, falha de leitura ou fricção que prejudica núcleo. P2: incômodo, polish, narrativa ou UI menos clara. P3: sugestão sem defeito observado. Registrar contexto, passos, esperado/obtido, frequência n/N, evidência, SHA, severidade, dono e teste de repetição. Priorização de produção P0–P7 continua vigente; estas severidades de playtest são rótulos locais, não renomeiam o plano. Fazer uma alteração por hipótese de UX sempre que possível; testar com novo participante, manter logs antigos. Não adicionar conteúdo para inflar tempo.

## 8. Medição técnica, sem atrapalhar o jogador

Use **build exportada** quando disponível para desempenho representativo; sessões de debug/profiler separadas. Resolução interna e janela confirmadas; VSync/frame cap/preset/renderer, CPU/GPU/RAM, sistema, driver e processo de fundo registrados. Faça 1 aquecimento de 60 s e três amostras de 60 s na mesma cena/câmera ou percurso reprodutível (recepção, lago/floresta, combate e gerador ligado). Teste inicial frio registrado à parte. Capture timestamps dos quadros por ferramenta compatível ou monitor técnico existente, não calcule p95 a partir de uma leitura instantânea de FPS. Use Godot Profiler/Monitors para identificar gargalos (consultar versão, Visual Profiler pode não estar disponível em Compatibility): scripts, física, objetos, draw calls e memória; profiling tem custo. O observador coleta métricas separadamente para não interromper gameplay. Repetir antes/depois mesma configuração. Não gravar vídeo durante benchmark se isso muda custo; faça captura visual em execução distinta.

## 9. Ferramentas e dados

- [Painel Playtest Lab 03](playtest-lab/DEAD_CASE_Playtest_Lab03.html) — HTML local, sem servidor, conta, telemetria ou backend; cronômetro ativo e pausa, registro por evento/setor/caso, bloqueios, dicas, mortes, notas, questionário, exportação JSON/CSV e recuperação local. Abrir arquivo baixado num navegador. Não é jogo, não captura automaticamente eventos ou FPS do Godot. O observador registra manualmente; o painel marca NE quando não informado.
- [Ficha CSV](playtest-lab/ficha-playtest.csv) — alternativa manual para planilha, sem macros; linha por evento/achado. 
- [Teste funcional da ferramenta](playtest-lab/validar_lab.js) e [laudo](playtest-lab/resultado-testes.txt): Node com DOM simulado, sem execução do Godot.
- [Script de resumo](playtest-lab/resumir_playtests.py) — lê JSON exportados da ferramenta, usa biblioteca padrão do Python, gera resumo agregado com completude, duração, fricção, notas, severidade e benchmark por hardware, distingue cego/guiado e ajuda. Não inferir causalidade entre versões. Nenhum resultado real acompanha o pacote.
- Salvar sessões individuais fora do repo em pasta de QA com acesso restrito, e só versionar resumo anonimizado mediante autorização. SHA, cenário, logs permitidos e resultado agregado entram na matriz/handoff.

## 10. Referências metodológicas
- [Valve — iteração por playtest](https://www.valvesoftware.com/pt-br/about): testar protótipos com jogadores e iterar; método adaptado ao nosso porte.
- [Godot — debugger e monitores](https://docs.godotengine.org/en/stable/tutorials/scripting/debug/debugger_panel.html) e [Profiler](https://docs.godotengine.org/pt-br/4.x/tutorials/scripting/debug/the_profiler.html): medição de tempos/monitores, separar custo de profiling.
- [Godot — otimização CPU](https://docs.godotengine.org/en/stable/tutorials/performance/cpu_optimization.html): medir em hardware alvo, hardware e gargalos distintos.
- [Xbox Accessibility Guidelines](https://learn.microsoft.com/gaming/accessibility/guidelines), [dificuldade](https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/108), [entrada](https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/107/): referências para opções e testes, não certificação.
- [Plano P0–P7](../planos/em-execucao/2026-12-28-cabana07-prioridades.md), [direção da produção](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/docs/PRODUCAO_07.md), [casos Studio encerrado](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/70c1578d4d8633aa48ebaf16a9591fc5d5a5e092/docs/em-desenvolvimento/estudio-work/casos.md).

**Resultado:** kit de playtest preparado, lógica do painel e cálculos validados com DOM/relógio simulados e dados sintéticos identificados. O Chromium real não estava disponível e a instalação de navegador foi bloqueada; layout e interoperabilidade em navegador real ficam pendentes. Nenhuma sessão humana real, duração ou desempenho do jogo medidos. Produção retoma A/B, P0–P7 continuam na ordem aprovada; Lab 03 é suporte ao próximo teste elegível.
