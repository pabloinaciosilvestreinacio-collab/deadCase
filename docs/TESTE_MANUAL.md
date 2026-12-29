# Roteiro de validação — Cabana 07 (revisão de integração)

1. Abra `project.godot` no Godot 4.8 e execute `scenes/Main.tscn`.
2. Confirme que o projeto importa as texturas como Texture2D e não mostra erro de recurso inválido.
3. Inicie a operação. Observe a chegada do parceiro. Aproxime-se da prancha à direita e pressione E. Compare a planta com o mapa tático em J → Mapa. Em Esc, ative os indicadores permanentes e confira o minimapa após reiniciar.
4. Caminhe até a porta da recepção. O prompt `E — Abrir porta da recepção` deve aparecer a até cerca de 2,95 m. Pressione E e atravesse.
5. Repita nas portas da Cabana 07, depósito, enfermaria e sala do gerador. Ao abrir, o vão deve ser atravessável; ao fechar, a folha volta a bloquear.
6. Confirme visualmente teto e luz interna em recepção, cabana, depósito, enfermaria e sala do gerador.
7. Converse com o funcionário, leia D-01 e D-04; J abre o diário.
8. Investigue Cabana 07 e leia D-02. Siga o objetivo para o depósito.
9. Dentro do depósito, aproxime-se da bancada e use E na gaveta SECURITY. Aguarde abrir, confira a pistola dentro da gaveta e pressione E para coletar. Verifique a gaveta vazia, o TAB e a mira e o disparo virtuais.
10. Abra as demais gavetas e recolha munição, kit médico, atadura e fusível. Volte à bancada para conferir que a coleta persistiu. Teste também a mensagem de recuo perto demais e a coleta com inventário cheio. Confira a munição ao mirar e a saúde após dano.
11. Na enfermaria, leia D-03 e D-05 e decida ajudar ou abandonar o sobrevivente.
12. Entre na sala do gerador, leia D-06 e use o painel com E; confirme que o fusível é consumido e o gerador ativa.
13. Siga pelo minimapa até a extração e pressione E.
14. Teste Esc, corrida, agachamento, pulo, mira, tiro, recarga e cura.

## Critérios de aprovação
- Sem erros vermelhos na importação/execução.
- Todos os setores possuem cobertura e iluminação própria.
- Todas as 5 portas exibem prompt e podem abrir/fechar, com passagem livre abertas.
- Pistola e itens de missão são localizáveis e coletáveis.
- Minimap identifica recepção, Cabana 07, depósito, enfermaria, gerador e extração; jogador aparece no mapa.
- Documentos, inventário, diálogos, objetivos e extração respondem.

Consulte os resultados da nuvem na matriz de rastreabilidade. A execução no PC alvo ainda precisa de validação local.

### Cruzamento opcional no diário
Recolha D-01 e D-04 em qualquer ordem. Abra o diário e selecione “Cruzar hóspedes e chaves”. Cancele, reabra, escolha a retirada da chave e confira a dica. Selecione o acesso sem registro. Reabra o diário após D-06 e compare a chamada com o controle de chaves. Tente 14 e depois 4 minutos. Confira o resumo ao reabrir e o desaparecimento dele numa nova partida. Verifique também a extração sem investigar.

### Armário clínico
Na face norte do armário à direita da enfermaria, confira a indicação de fichas com E. Reúna D-02 e D-03. Confira as etiquetas, tente uma associação incorreta e depois confirme a observação comum aos registros de V-07. Reabra com E, retire a atadura e veja se o aviso desaparece. Repita com inventário cheio e depois de usar o diário para sustentar a conclusão.

### Retomar operação
Use Esc no chão, salve e confirme a mensagem. Volte ao menu, confira Cancelar e depois confirme a saída sem salvar. Use Continuar, confira posição e recursos, colete uma gaveta e retome após morrer. O slot anterior deve permanecer disponível até nova gravação manual.

Para a automação, defina XDG_DATA_HOME=/tmp/deadcase-qa em um ambiente de QA isolado. Rode godot --headless --fixed-fps 30 --script tests/checkpoint.gd -- gravar e repita sem os argumentos finais de gravação. A primeira etapa substitui o slot do diretório de QA.
