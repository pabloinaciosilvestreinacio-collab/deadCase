# Cabana 07 — reconstrução integrada

- Recriados os setores ausentes: recepção, depósito, enfermaria, pátio do gerador e extração.
- Incluídos funcionário, sobrevivente ferido e infectados visíveis.
- Adicionados documentos D-01 a D-06, inventário de 8 espaços e diário de investigação.
- Corrigidos os pontos frágeis de input do WASD, hierarquia CharacterBody3D e colisão das portas.
- Todas as estruturas do ambiente estão em cenas `.tscn` com nós e meshes editáveis no editor 3D.


## Revisão de interação, leitura visual e animação (27/12/2026)
- Interação E transferida para o ciclo de física, com seleção recalculada no instante do comando.
- Raio de interação estendido pela distância real do SpringArm TPS e fallback de proximidade priorizando portas.
- Portas com sensores maiores, letreiro 3D E • ABRIR/FECHAR, moldura, luz indicadora e colisão física desligada durante a abertura.
- Pistola movida para o centro da bancada do depósito com identificação iluminada.
- Membros dos personagens convertidos em pivôs com malhas filhas para animações rotacionais mais naturais.
- Detalhes 3D adicionais na recepção, entradas, depósito, enfermaria e sala do gerador.
- Interação E processada no ciclo de física; seleção considera a distância do SpringArm TPS e proximidade do personagem.
- Sensores das portas ampliados; portas já pertencem aos grupos de interação na própria cena, além do registro pelo script.
- Molduras físicas decorativas (sem colisão), puxadores, letreiros E ABRIR/FECHAR e luzes indicadoras nas portas.
- Abertura desativa tanto a forma quanto a camada de colisão da folha; fechamento restaura ambas quando a folha retorna ao batente.
- Telhados receberam textura metálica oxidada, nervuras, cumeeiras e acabamentos; janelas, postes, sinalização, luzes e detalhes industriais adicionados.
- Pivôs de braços e pernas ajustados para a animação ocorrer nas articulações em vez do centro das malhas.
- Minimap agora também mostra a direção para a qual o personagem está apontando.

## Correção de compatibilidade com Godot 4.8 — 27/12/2026

- Corrigida a serialização das rotações nos arquivos `.tscn`: `Vector3.ZERO` foi substituído por `Vector3(0, 0, 0)`.
- Arquivos corrigidos: `scenes/actors/Actor.tscn`, `scenes/actors/Infected.tscn`, `scenes/world/ModelEnhancements.tscn` e `scenes/player/Player.tscn`.
- Os erros reportados em `Cabana07.tscn` e `Main.tscn` eram falhas em cascata causadas pelas cenas instanciadas acima; as referências foram auditadas.
- Auditoria estática: 11 cenas verificadas; IDs de recursos únicos, referências `ExtResource`/`SubResource` resolvidas e caminhos `res://` existentes.
- Integridade do pacote ZIP verificada. A execução dentro do editor Godot 4.8 ainda deve ser confirmada localmente.

## 28/12/2026 — Remodelagem de personagens e cenário

- Integradas malhas humanas rigadas e clipes da UAL1, variantes de infectados e pose de paciente.
- Remodeladas fachadas, leitos, vegetação e lago. Atualizados ícones e visibilidade dos rótulos.
- Godot 4.8 gráfico passou nas 31 verificações de integração. Teste de rig verificou 19 ossos e 26 clipes.
- Evidências e limitações em [RELATORIO_REMODELAGEM](docs/RELATORIO_REMODELAGEM.md).
