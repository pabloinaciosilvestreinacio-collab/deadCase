# Roteiro de validação — Cabana 07 (revisão de integração)

1. Abra `project.godot` no Godot 4.x e execute `scenes/Main.tscn`.
2. Confirme que o projeto importa as 7 texturas como Texture2D e não mostra erro de recurso inválido.
3. Inicie a operação. Confirme o minimapa no canto superior direito e os nomes dos setores.
4. Caminhe até a porta da recepção. O prompt `E — Abrir porta da recepção` deve aparecer a até cerca de 3,5 m. Pressione E e atravesse.
5. Repita nas portas da Cabana 07, depósito, enfermaria e sala do gerador. Ao abrir, o vão deve ser atravessável; ao fechar, a folha volta a bloquear.
6. Confirme visualmente teto e luz interna em recepção, cabana, depósito, enfermaria e sala do gerador.
7. Converse com o funcionário, leia D-01 e D-04; J abre o diário.
8. Investigue Cabana 07 e leia D-02. Siga o objetivo para o depósito.
9. Dentro do depósito, aproxime-se da bancada e use E na gaveta SECURITY. Aguarde abrir, confira a pistola dentro da gaveta e pressione E para coletar. Verifique a gaveta vazia, o TAB e a mira e o disparo virtuais.
10. Abra as demais gavetas e recolha munição, kit médico, atadura e fusível. Volte à bancada para conferir que a coleta persistiu. Teste também a mensagem de recuo perto demais e a coleta com inventário cheio. A HUD deve indicar item e munição.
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

O projeto foi validado estruturalmente por inspeção de referências e arquivos. A execução final do motor deve ser conferida no Godot instalado no PC, pois este ambiente não possui o executável Godot.

### Cruzamento opcional no diário
Recolha D-01 e D-04 em qualquer ordem. Abra o diário e selecione “Cruzar hóspedes e chaves”. Cancele, reabra, escolha a retirada da chave e confira a dica. Selecione o acesso sem registro. Reabra o diário após D-06 e compare a chamada com o controle de chaves. Tente 14 e depois 4 minutos. Confira o resumo ao reabrir e o desaparecimento dele numa nova partida. Verifique também a extração sem investigar.
