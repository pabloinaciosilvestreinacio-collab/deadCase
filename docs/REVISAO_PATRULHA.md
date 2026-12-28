# Operação Cabana 07 · revisão da protagonista

Checkpoint de 28/12/2026 na branch `frente/cloud-qualidade-visual`. Base remota `32ba5a0`, duas entregas após `dda5e03`. Modelo em `a8f508f`. Sem integração em main.

| Vista | Base | Revisão |
|---|---|---|
| Frente | ![Frente anterior](evidencias/cloud/antes-frente.png) | ![Frente atual](evidencias/cloud/depois-frente.png) |
| Costas | ![Costas anteriores](evidencias/cloud/antes-costas.png) | ![Costas atuais](evidencias/cloud/depois-costas.png) |
| TPS | ![TPS anterior](evidencias/cloud/antes-tps.png) | ![TPS atual](evidencias/cloud/depois-tps.png) |

## Leitura visual

Consultei a Bíblia e abri o preview. A seção de geometria orientou a silhueta de patrulha, o colete, a identificação de polícia e a mochila. A paleta fria e o rádio com antena acompanham o cenário canadense de 2003. O teste inicia a missão na recepção. A vista TPS usa a câmera de jogo e HUD. Nos retratos a câmera fica mais próxima, com a personagem virada para a mesma luz do mapa em ambas as versões. Nenhuma luz adicional.

A profissão fica legível nas costas e no peito. Ainda há rigidez nas alças, recorte abrupto na testa, tecido uniforme demais e expressão pouco natural. O coque, o tom facial por vértice e a curvatura dos dedos são uma primeira passagem. A base MakeHuman continua genérica. A revisão artística segue aberta. Antes de replicar, melhorar linha capilar, olhos, anatomia feminina, costuras e dobras, conferir contato das mãos com armas e deformação do colete em corrida e agachamento. NPCs, infectados, interiores e exteriores continuam pendentes.

## Verificação na nuvem

Blender 4.3.2, Godot 4.8 stable 6b1d9928d, Xvfb, Mesa llvmpipe GL Compatibility. O GLB passou de 30.808 para 36.912 triângulos e manteve 32 animações exportadas. O teste cobre 26 delas e encontrou 19 ossos. A versão intermediária tinha 44.268 triângulos. As inscrições agora usam faces planas.

- Importação headless e abertura do projeto pela cena principal sem erros de script. V-Sync indisponível no driver virtual. Áudio desativado nos testes gráficos.
- Integração gráfica com entradas simuladas em 640×360 passou nas 31 verificações, incluindo portas, rádio, ruído, gerador e extração.
- O teste antigo da maca falhou medindo o quadril oculto em 0,74 m. O novo verifica o clipe seated, as coxas, canelas e tornozelos do esqueleto visível. Passou nos quatro instantes das duas pernas. Não houve ajuste do paciente.
- Sem medição no i3-7100 com 4 GB, validação de áudio, percurso manual completo ou aprovação artística. O prompt mestre não retornou conteúdo pela Library.

## Reprodução na raiz

```sh
blender -b --python-exit-code 1 -P tools/personagem/gerar_protagonista.py
godot --headless --import
godot --headless --script tests/verificar_personagem.gd
godot --headless --script tests/pose_paciente.gd
godot --audio-driver Dummy --resolution 960x540 --script tests/retrato.gd -- /tmp/patrulha-
godot --audio-driver Dummy --resolution 640x360 --script tests/integracao_cabana.gd
```

Créditos e licenças em [ASSET_CREDITS](ASSET_CREDITS.md).
