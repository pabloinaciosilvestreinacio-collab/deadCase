# DEAD CASE — Operação Cabana 07 (reconstrução integrada)

> **Nota de organização (27/12/2026):** este README veio do pacote original e é mantido como registro histórico. O snapshot está versionado neste repositório; regras e visão geral ficam em [`AGENTS.md`](AGENTS.md), frentes ativas e handoffs em [`docs/agentes/README.md`](docs/agentes/README.md), planos em [`docs/planos/em-execucao/README.md`](docs/planos/em-execucao/README.md), bugs/erros em [`docs/BUGS.md`](docs/BUGS.md) e a bíblia de referências visual (leitura obrigatória para todo agente) em [`docs/BIBLIA_REFERENCIAS.md`](docs/BIBLIA_REFERENCIAS.md), com a prancha em [`docs/referencias/`](docs/referencias/biblia-de-referencias-preview.jpg).

Projeto Godot 4.x, renderer Compatibility. A cena principal é `scenes/Main.tscn`.

## Conteúdo implementado
- Mapa de 120 × 100 m, terreno, barreiras de limite, trilhas, árvores de pinho, clareira de extração, coberturas em todas as edificações, sala fechada do gerador e iluminação interior.
- Recepção mobiliada com funcionário, CRT, telefone, rádio e documentos D-01 e D-04.
- Cabana 07 mobiliada, pertences de estudantes, prontuário D-02 e infectados.
- Depósito com pistola, munição, fusível, kit médico e atadura.
- Enfermaria com macas, armário médico, sobrevivente ferido e documentos D-03/D-05.
- Pátio do gerador com gerador a diesel, painel, rádio e documento D-06.
- Extração com veículo e interação de conclusão. HUD inclui minimapa superior direito com áreas identificadas e localização atual.
- Jogador CharacterBody3D, câmera TPS com SpringArm de colisão, WASD, mouse, corrida, agachamento, pulo, mira, disparo, recarga, dano e animação procedural básica de braços/pernas.
- Portas com dobradiça animada, sensor de interação dedicado e colisão liberada imediatamente ao abrir; inclui porta da sala do gerador.
- Inventário de 8 espaços, pilha de munição, diário de evidências, leitor de documentos, diálogos e objetivos.

## Controles
- WASD: mover
- Mouse: câmera
- Botão direito: mirar
- Botão esquerdo: disparar
- Shift: correr
- Ctrl: agachar
- Espaço: pular
- E: interagir / abrir portas / coletar / ler
- R: recarregar
- H: usar kit médico/atadura em si
- Tab: inventário
- J: diário
- Esc: pausa / fechar janela

## Fluxo principal
1. Fale com o funcionário na recepção.
2. Investigue a Cabana 07 e leia D-02.
3. Encontre suprimentos no depósito.
4. Na enfermaria, decida ajudar ou abandonar o sobrevivente.
5. Pegue o fusível no depósito e restaure o gerador.
6. Leia D-06 e vá à clareira para solicitar extração.

## Nota de validação
Este projeto foi montado como uma reconstrução completa a partir das especificações disponíveis nesta conversa. O ambiente de criação não possui o executável Godot, então não foi possível abrir a cena no editor nem executar uma sessão headless. A estrutura e os arquivos foram verificados estaticamente; faça a primeira abertura no Godot 4.x e reporte qualquer mensagem de parser para correção pontual. Não é honesto declarar “zero erros” sem executar o motor.

## Correções de integração desta revisão
- Corrigidos os tipos dos 7 recursos de textura para Texture2D.
- Portas adicionadas ao grupo `interactables` e equipadas com Area3D própria para detecção pelo raycast.
- Interação de jogador usa raycast e busca de proximidade frontal como fallback.
- Pickups recebem modelos distintos, nome visível, marcador e animação flutuante.
- Criada sala fechada do gerador com paredes, teto, porta, acesso pavimentado e iluminação.
- Adicionados tetos físicos às quatro edificações existentes e luzes internas.
- Criado minimapa e identificação de setor na HUD; armas e itens recebem marcação visual mais clara.
- Adicionadas animações procedurais simples para braços e pernas de jogador, funcionário, sobrevivente e infectados.

- Coberturas em duas águas, beirais e sala do gerador fechada com acesso próprio.
- Complementos de modelos 3D na recepção, depósito, enfermaria e gerador (CRT, teclado, telefone, grelhas, painel, camas, puxadores).
- Animações procedurais de locomoção/idle nos personagens e movimento visual nos itens coletáveis.


## Como abrir portas e obter a pistola (guia rápido)
- Aproxime-se de qualquer porta até cerca de 2,8 m. O letreiro 3D `E • ABRIR` aparece sobre o vão e a HUD também mostra a ação. Pressione **E**; a folha abre e a colisão é desligada imediatamente. Use E novamente para fechar.
- Na Cabana 07, examine o prontuário D-02. O objetivo passa a indicar o depósito no lado leste do mapa.
- Entre no **DEPÓSITO** (marcado no minimapa), vá até a bancada central e procure o letreiro iluminado **ARMAMENTO • PISTOLA 9 MM**. A pistola está destacada sobre o suporte; aproxime-se e pressione E.
- A câmera TPS fica atrás do personagem, portanto o sistema de interação agora usa um raio estendido e uma busca de proximidade baseada na posição do jogador.
- O minimapa também mostra a direção do jogador; as placas físicas externas identificam RECEPÇÃO, CABANA 07, DEPÓSITO, ENFERMARIA e SALA DO GERADOR.
- Portas possuem moldura, puxador, etiqueta luminosa e sensor de interação; a seleção funciona por alcance real do personagem, sem precisar acertar o puxador com o centro da mira.
- Telhados com textura metálica oxidada, cumeeiras e nervuras; janelas, postes, letreiros e detalhes de cenário adicionais.

## Nota de compatibilidade Godot 4.8

Este pacote inclui a correção dos valores `rotation` serializados nos arquivos `.tscn` para o formato `Vector3(0, 0, 0)`. Consulte `CHANGELOG.md` para os arquivos alterados. Ao substituir uma extração anterior, extraia este ZIP em uma pasta nova ou sobrescreva a pasta completa do projeto.
