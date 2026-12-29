# Relatório de integração — Cabana 07

## Auditoria

Base `b8e3885`. As três branches foram comparadas com a base e integradas em cópia de teste.

| Branch | Alterações | Resultado |
| --- | --- | --- |
| `frente/personagem-rigging` | Cena do ator, pose, testes e captura | Integrada. A geometria continua primitiva. |
| `frente/correcao-bugs` | Projeção da seleção em `player.gd` e registro BUG-003 | Integrada. Seleção e passagem da porta da recepção verificadas por entrada simulada. |
| `frente/coordenacao` | Regras, matriz e registros | Integrada. Sem conflito de código. |

Não houve conflito textual. A cena do ator é compartilhada com o funcionário, por isso o ajuste de pose fica restrito ao paciente. A seleção usa a projeção da câmera sobre o ombro e conserva o fallback de proximidade.

## Alterações na integração

- Passos emitem ruído em intervalos distintos ao caminhar, correr, agachar e mirar.
- O rádio da recepção permite emitir estática localizada para atrair a investigação dos infectados. O sinal tem intervalo de reutilização.
- A busca mantém a última posição conhecida após um ataque.
- O painel do gerador exige fusível e a sequência auxiliar/principal. A ordem incorreta permite nova tentativa sem consumir outro fusível.
- A decisão do sobrevivente não pode ser repetida para consumir recursos ou alterar a confiança.
- A extração considera seis documentos para indicar coleta integral.
- A direção narrativa e as lacunas foram registradas em [narrativa](narrativa/).

## Testes executados

Godot 4.8 stable, GL Compatibility. O projeto foi importado em modo headless. O teste gráfico `tests/integracao_cabana.gd` carregou `Main.tscn` com entradas simuladas e concluiu 31 verificações sem falhas. Cobriu movimento TPS, agachamento, mira com deslocamento lateral, seleção e passagem pela porta da recepção, abertura e fechamento de quatro portas, investigação de ruído, rádio, conversa, seis documentos, sobrevivente, inventário, diário, gerador, extração, reinício e dano virtual em infectado. O teste geométrico `tests/pose_paciente.gd` também passou em modo headless.

O driver Intel HD 630 acionou ANGLE. O log do teste gráfico não apresentou erros de script. A captura da pose está em [evidências](evidencias/paciente-pose.png).

## Limites e próximos passos

Os testes são automatizados. Parte das interações usa chamadas diretas e posicionamento controlado. O controle de janelas falhou ao conectar ao serviço nativo, impedindo um playtest manual contínuo. Ainda é necessário percorrer a missão com controles reais, verificar seleção através de obstáculos, conferir animações e medir desempenho no percurso completo.

O mapa mantém geometria provisória em vários pontos. Não há biblioteca externa de animação integrada nesta entrega. A IA atual se desloca diretamente para a posição conhecida e pode ficar presa em obstáculos. A próxima etapa de maior impacto é validar a rota completa e integrar modelos e animações compatíveis com a Bíblia, com licença e evidência visual.
