# Memórias — pesquisa

## Decisões duráveis

- Pinewood Eco Resort, Canadá, 2003; TPS survival horror semiaberto, terror forte, combate moderado, investigação, escolhas, pistas e exploração. A história confirmada e a prancha visual governam; não inventar vínculos ou fatos de cânone. Personagem da campanha e elenco da fase-teste não devem ser confundidos.
- Manter Godot 4.8, GDScript, GL Compatibility e projeto editável. Alvo de hardware i3-7100/HD630/4 GB; 720p/30 fps é meta a medir, não promessa. Não trocar engine nem gastar ou instalar dependências sem autorização.
- P0 e P7 contínuos; maior reprovação humana: modelos distorcidos, gerador e ponto físico de extração. Aplicar pipeline piloto de protagonista policial e infectado, depois propagar qualidade; concluir todos os setores e NPCs, não só o piloto.
- Referências: The Last of Us (peso de movimento, câmera, comunicação e HUD discreto), Resident Evil (puzzles coerentes, retorno e investigação), Alien: Isolation (contraste e percepção). Aprender princípios e criar expressão original, não copiar conteúdo protegido.
- Pistas e casos A–G: questão, fontes independentes, conclusão, ação, consequência, alternativas; fatos/relatos/inferências distintos. Ordem reversa, cancelamento e save; rotas convergem; não confundir horários ou pessoas. Meta ≥ 60 minutos de exploração ativa, 65–75 min em teste cego, sem padding artificial.
- Arte: anatomia, roupas 2003, rig e deformação verificáveis, névoa fria versus interiores quentes, outono, sinalização física, objetos em gavetas, espaços habitáveis; modelo de arma apenas virtual para o jogo. UI contextual, tutorial ambiental, PT-BR/EN, resumo, acessibilidade e configurações persistentes.
- Pesquisa inicial integral, incluindo todos os links de candidatos, análises e experimentos: [guia de avanço](../../em-desenvolvimento/2026-12-28-guia-avanco-cabana07.md). Não duplicar listas a ponto de divergirem; atualize a fonte canônica com evidência datada.

- Decisão humana de 29/12: a revisão conjunta de acordos e playtest é leitura obrigatória em [CONTRATO_DE_ACEITE.md](CONTRATO_DE_ACEITE.md). P0/P7 contínuos, jogabilidade/mecânicas/animações P4/P1 funcional antes de remodelagem 3D. Não perder requisitos de ontem. Aceite por ID e evidência real na build padrão; uma lacuna reprova a entrega, não paralisa outras tarefas. A análise de 9min14 evidenciou regressões de câmera, lago, objetivos e loop; ver evidências e critérios no contrato em vez de replicar a lista em várias memórias.

## Achados verificáveis de engenharia (checkpoint histórico c920302)

- `checkpoint.gd` limitava B/C/D/E, D-01..D-06 e coordenadas X±62/Z±52/Y±6. Risco: saves inválidos ao ampliar A/F/G e mapa; comprovar v1/novo save, corrupção, morte e persistência antes de ampliar.
- `player.gd` já tem componentes parciais de melee, esquiva e ataque furtivo; evitar duplicação. InputMap em _ready pode reintroduzir padrões; medir busca de interações antes de alterar.
- Janela 1280×720 ≠ resolução interna; confirmar viewport/render real. Testes em software e regressões automáticas não equivalem a desempenho em HD630, qualidade artística ou playtest humano.
- Preservar as 31 verificações de referência, contratos de IA e interações; testar rotas, energia e captura de extração antes do modal, sem remover teste de conclusão. Revalidar estes achados no HEAD, não tratá-los como erros eternos.

## Restrições

- Nunca considerar candidato de asset aprovado nem download realizado. Verificar licença de uso comercial, redistribuição no repositório, atribuição, formatos, pesos/rig e custo; registrar fonte por arquivo. Imagem conceitual não é captura real.
- Não criar novo escopo para satisfazer pesquisa; propostas são hipóteses a testar, não exigências novas. Em conflito, pedido humano mais recente, Bíblia, cânone e P0–P7 precedem recomendações.
- Sem validação visual ou dados inventados. Registrar distinção entre proposta, inspeção de fonte, import, execução e teste físico.

- Decisão humana de 28/12, 23h25: acervo de campanha V2/V3/V4 e pipeline narrativo adormecido até reativação explícita; manter a Cabana 07 e suas obrigações aprovadas. Não converter pesquisa arquivada em tarefas ativas.

- 29/12, 15h03: [acervo de conceitos por papel](../../../dead_caseConcepts/README.md), inspeção de 32 imagens: 30 DEAD CASE, 2 CONVERGE e um MP4 identificado por título como CONVERGE. Registrar DC-C IDs e comparação em lote. Arte não atropela jogabilidade/animações; textos/números/nomes gerados não viram cânone; as duas variantes femininas ainda exigem decisão visual. Arquivos CONVERGE ficam fora dos briefings.
