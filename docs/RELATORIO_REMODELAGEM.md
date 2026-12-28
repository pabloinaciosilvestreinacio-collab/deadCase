# Relatório de remodelagem

## Resultado

Foram integradas malhas humanas com rig para jogador, sobreviventes e infectados. O projeto inclui clipes retargeteados da UAL1 e animações próprias. A seleção de locomoção, combate, reação e interação usa o estado do jogador. As construções receberam novos detalhes de fachada e interior. A floresta, o lago e os leitos receberam geometria própria. O HUD e os itens receberam ícones SVG.

## Evidências gráficas

As imagens abaixo foram capturadas no Godot 4.8 com o renderizador Compatibility. As câmeras de captura são posicionadas por scripts de teste.

![Personagem](../evidencias/remodelagem/personagem.png)

![Lago](../evidencias/remodelagem/lago.png)

![Paciente](../evidencias/remodelagem/paciente.png)

## Verificação executada

- Importação pelo editor Godot 4.8 em modo headless.
- `tests/verificar_personagem.gd` verificou 19 ossos e 26 clipes obrigatórios.
- `tests/integracao_cabana.gd` executou graficamente 31 verificações com entradas simuladas e terminou sem falhas. Cobriu movimento, mira, portas, interação, ruído, rádio, documentos, gerador, extração, inventário e dano de alvo virtual.
- As três capturas foram inspecionadas visualmente. O ambiente utilizou Intel HD 630 via ANGLE.

## Limitações

O resultado ainda precisa de revisão visual de mãos, equipamentos, transições e contatos dos pés durante um percurso manual. Os rostos e materiais têm detalhe limitado. Os interiores e a vegetação precisam de maior densidade e variedade. O lago é uma superfície visual sem simulação de natação. Não foi feita medição de desempenho em diferentes máquinas. A cobertura de animações por ação ainda precisa ser ampliada, especialmente para interações específicas e recarga. Não há aprovação visual de qualidade equivalente a uma produção de estúdio para PS5.

## Reprodução

Os geradores de personagens estão em `tools/personagem/gerar_protagonista.py`. Execute com Blender em segundo plano e use `DEADCASE_VARIANT` para selecionar a variante conforme o script. Os geradores de ambiente estão em `tools/ambiente/`. Consulte `docs/ASSET_CREDITS.md` para as fontes e licenças.

Para repetir uma captura, execute Godot com `--path . --script res://tests/capturar_lago.gd -- <caminho.png>`. Os scripts de personagem e paciente seguem a mesma convenção.
