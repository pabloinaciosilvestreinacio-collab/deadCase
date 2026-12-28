# Caderno de investigação · 0.1

**Estados do diário**  Em aberto → indício → sustentada. Guardar pergunta, IDs independentes e conclusão limitada. Releituras, fotos e transcrição do mesmo documento contam como uma origem. Permitir desfazer ligações, errar e retomar sem perda. Mostrar a pista concreta antes de oferecer explicação, somente a pedido ou após inatividade. A conclusão do jogador é separada do estado de um mecanismo.

|Fonte|Local e conteúdo verificável|Casos|
|---|---|---|
|D01|Recepção, 17/10. Excursão de 14 alunos, acomodação especial 07, nomes retirados a pedido médico.|A D G|
|D04|Recepção. Chave da trilha às 21h40, acesso 07 às 22h15, solicitação de bloqueio às 00h32 de 18/10.|B E F|
|D02|Cabana. AMSC, composto noturno V-07, febre, agitação, hipersensibilidade sonora e perda de resposta verbal. Isolar se agressão. Nota sobre Sam levada à cabana.|C G|
|D03|Enfermaria. V-07 com febre, desorientação e alteração motora. V-03 agressivo e sem resposta verbal. Frascos sem nome e hospital sem autorização.|C D|
|D05|Enfermaria. A enfermeira relata acordo de observação e consentimento, piora de Sam, proibição de chamar a polícia e acusa a Albert’s Medical Study Center de encobrir fatos.|D G|
|D06|Gerador. 00h14 pedido de desligar rádio, 00h28 pessoa desconhecida pede que não enviem ambulância, 01h06 ruído na trilha norte, 01h19 chamada de emergência. Gerador desativado depois.|D E F|

## Quadro de casos e testes de aceite

Os IDs P são propostas de objetos, sem alegação de integração. Cada caso herda o teste de ordem inversa, tentativa errada, saída, checkpoint e retomada. Estado de produção segundo a [matriz](../../MATRIZ_RASTREABILIDADE.md) e [percurso](../../PERCURSO.md).

|ID e pergunta|Ação e consequência|Teste específico e limite|Estado|
|---|---|---|---|
|A · Quem se hospedou?|D01 + P01 planta + P02 pertences. Contar 14, localizar 07 e casar etiqueta de reserva com gaveta de ficha e chave.|Sem código aleatório. Mostrar lacuna nominal, jamais apontar sequestrador.|Base documental parcial, gaveta de reserva proposta|
|B · Quem abriu a área proibida?|D04 + P03 quadro de chaves + P04 marcas. Ordenar 21h40 → 22h15 → 00h32. Usar tag da trilha ou encontrar serviço e liberar trava pelo lado interno.|Completar sem chave, recuperar registro pelo outro lado e voltar sem atravessar parede. Horário não identifica portador.|Cruzamento D01/D04 parcial, serviço proposto|
|C · O que fizeram na 07?|D02 + D03 + P05 cama + P06 códigos sem nome civil. Distribuir fichas V-03 e V-07 por fonte. Abrir armário com documento e suprimento.|Ausência de resposta verbal aparece nos dois registros em momentos distintos. Aceitar D03 primeiro. Não inferir causa, identidade ou agressão de V-07 pela condicional.|Documentos existentes, puzzle proposto|
|D · Por que faltou ajuda? Opcional|D05 confrontado com D01, D03 e D06. Distinguir restrição, alegação e consentimento. Alterar hesitação do funcionário ou paciente conforme confiança.|D03 apoia restrição, D01 omissão, nenhum prova consentimento. Reconhecer ligação às 01h19. Pular e ver lacuna no relatório.|Diálogo base, confronto proposto|
|E · Quem cortou contato?|Intercalar D04 em D06 entre 00h28 e 01h06. P07 ordem de serviço indica gavetão. Combinar símbolo do fusível fictício com painel, ativar setores, ouvir mudança de patrulha e chamar extração.|Manter 00h14 e 00h32 distintos. Recuperar peça perdida em ponto seguro somente se não instalada. Errar e repetir sem consumir duas vezes. Autoria aberta.|Energia e chamada simuladas, diário parcial, mesa ampliada proposta|
|F · O que houve na trilha norte? Opcional|D04 + D06 + P08 mapa. Seguir placa → bifurcação → serviço → portão, descobrir observatório e atalho. Retorno com reação audível.|Conectar 01h06 a hipótese de passagem. Sair pela rota normal sem observatório. Sem atribuir autoria.|Orientação parcial, reconstrução proposta|
|G · Quem eram os alunos? Opcional|P02 mala, anotações e livro da excursão com D01/D02/D05. Desbloquear pausa segura e contexto de Sam.|Foto só com identidade comprovada. Diário pessoal em rascunho. Testar sem objetos. Sam ≠ identificação comprovada de V-07.|Proposta|

**Relatório**  Separar registros, depoimentos e perguntas abertas. Enfermaria e D06 enriquecem o relatório. Preservar confiança, ajuda ou abandono do ferido, custo do kit e gancho AMSC. Não revelar destinos, origem da infecção ou arco completo. Amy, Sam, July e Yuna continuam no material narrativo. Preservar albinismo e interesse de Amy pelo ocultismo e perseguição atribuída a July e Yuna como legado a confirmar. Não preencher nomes civis por dedução.
