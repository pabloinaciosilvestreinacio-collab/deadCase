# DEAD CASE — Laboratório 04: desempenho e orçamento de cena
**Estado:** candidato isolado e benchmark preparados; NÃO integrado à produção. 29/12/2026.
Checkpoint imutável: `c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb` (frente/cloud-qualidade-visual). Godot 4.8, Compatibility. A frente A/B e sua ordem P0→P1→P2 não mudam. Não substituir assets sem revisão artística, execução TPS e validação de hardware.

## Descoberta concreta
A Lago.tscn replica 32 vezes o conjunto Poly Haven de seis malhas de rochas (63.127 triângulos por conjunto), e não uma rocha por instância. Sem alterar a colocação, uma cópia com Blender 4.3.2 soldou vértices coincidentes (5e-6), decimou para cerca de 22% da topologia e exportou GLB contendo as seis malhas. A textura, UV, material, posições e escala foram conservados no processo; render comparativo isolado confirma aparência próxima, não aprovação visual no jogo.

| Métrica estrutural | Base | Piloto |
|---|---:|---:|
| Triângulos de um conjunto de seis rochas | 63.127 | 13.885 |
| Lago (inclui margens/água) | 2.020.544 | 444.800 |
| Main total | 3.224.290 | 1.648.546 |
| Nós / MeshInstance3D | 1.874 / 1.009 | 1.874 / 1.009 |
| MultiMesh / instâncias | 5 / 453 | 5 / 453 |
| Luzes / luz com sombra | 24 / 1 | 24 / 1 |

Redução de 1.575.744 triângulos-base instanciados (-78% lago; -49% Main). Contagem de get_faces()/3 multiplicada pelas instâncias; inclui geometria oculta e fora da câmera, sem medir culling, LOD, shader, passagens de sombra, FPS, VRAM ou custo real de GPU. A floresta tem 441.594 triângulos-base instanciados, 5 MultiMeshes; cena possui 234 colisores, 8 skeletons/152 ossos, 13 AnimationPlayers/130 entradas. Ver inventários completos no pacote. O relatório anterior de custo_entrada registrou llvmpipe 960×540, 1.024 draw calls/368.578 primitivos; sombras econômicas, 600/270.197 (janela de oito frames). É evidência antiga, não referência de HD630 nem ganho atribuível ao piloto.

## Teste executado
Importação base e piloto headless; 5/5 rotinas em ambas: integração 31/31, percurso com e sem resgate (6 documentos e extração), trilhas/cais, energia reserva/rede. Aviso ObjectDB de 2 instâncias ao encerrar a integração piloto; investigar, sem falha da asserção. Uma única URI em Lago.tscn foi substituída na cópia. O modo gráfico foi recusado corretamente quando headless (exit 2). Sem display gráfico disponível, não há medição nova de FPS/VRAM nem teste do hardware de Pablo. O render real de comparação foi feito em Blender, mesma câmera, geometria e iluminação para as duas versões, não captura Godot TPS.

## Reproduzir de modo isolado
Arquivos em `performance-lab/`; pacote de entrega traz GLB candidato e imagem comparativa. Fonte existente CC0: [Poly Haven Rock Moss Set 01](https://polyhaven.com/a/rock_moss_set_01). Verifique `hashes.json`. Para gerar:
```bash
blender -b -t 4 -P otimizar_rochas.py -- /copia/assets/models/polyhaven/rock_moss_set_01/rock_moss_set_01_1k.gltf /saida/rock-pilot.glb
```
O hash do GLB entregue corresponde à geração verificada neste laboratório; diferenças de exportador podem gerar outro hash, exigindo revalidação. Em cópia descartável do checkpoint, sem tocar saves/produção, `python aplicar_piloto.py /copia --confirmar-copia-descartavel --candidate /saida/rock-pilot.glb`. O script checa SHA256 dos recursos e Lago original. Para reverter, descarte a cópia. Copie `bench_lab04.gd` para tests/ na cópia; importe recursos. Use perfil de SO descartável (em Linux XDG_CONFIG_HOME/XDG_DATA_HOME/XDG_CACHE_HOME separados). Não usar saves reais.

```bash
godot --headless --path /copia -s res://tests/bench_lab04.gd -- --mode=inventory --sha=c920302 --out=/saida/inventario.json
godot --path /copia --resolution 1280x720 --audio-driver Dummy -s res://tests/bench_lab04.gd -- --mode=view --site=lago --variant=base --sha=c920302 --out=/saida/lago-base.json
python resumir_benchmark.py /saida/lago-base.json
```
Em Windows, usar executável Godot e caminhos absolutos Windows. Repetir base e piloto nos oito setores: recepcao-exterior, recepcao-interior, cabana07, deposito, enfermaria, gerador, lago, extracao. Comparar também `--variant=sombras` (toggle econômico existente), mantendo mesmas definições, câmera, resolução, energia e GPU. Padrão três amostras de 10 s, 5 s de aquecimento; registra tamanho de janela, textura viewport, escala 3D, adaptador, método e intervalos de quadro; não inferir resolução interna apenas da janela. VSync desligado e limite FPS removido. A cena pausada sem HUD mede renderização, não IA/física/UI; complementar Lab03 com percurso real. O resumo produz FPS médio, p50/p95/p99, hitches >50/100 ms, mediana de draw calls/primitivos e memória estática se disponível. Null não é zero. Teste sintético do resumo passou. Registrar VRAM e RAM do processo pelo monitor do SO/driver separadamente, pois o contador Godot de memória estática não é RAM total.

## Gates e sequência de produção
- P0: consolidar A/B e regressões; os labs não tomam a frente de produção.
- P1 piloto: quadro TPS e silhueta de pedras próximas/distantes, UV/normais/texturas e transição de margem em dia e iluminação pretendida; sem prop flutuando/interseção grave, sem perda das pistas e caminhos. Comparativo antes/depois no mesmo checkpoint e câmera; QA repete os cinco testes e percorre lago.
- Medir baseline e candidato no PC-alvo i3-7100/4 GB, Intel HD 630 se confirmada: 720p Compatibility, 30 FPS como meta inicial (p95 ≤ 33,3 ms ideal), nenhum travamento >100 ms durante percurso estável como alvo, registrar valores reais, tolerâncias e gargalos. Se não atingir, priorizar perfil com maior contribuição; não prometer 30 FPS sem a evidência. Não rebaixar brilho/legibilidade/estilo por padrão.
- P2: floresta por setores, avaliar MultiMesh em células espaciais e distância de ocultação (grupos grandes podem não ser bem descartados), LOD seletivo das pedras, materiais compartilhados e atlas se o perfil indicar draw calls, testar orçamento de texturas por importância e sombras econômicas de 23 m já existentes. Occlusion culling só se suportado/medido no renderer e cenário, não culpar a névoa antes de perfilar; revisar água/reflexo e luz em testes A/B separados. IA, rig e física somente após perfil de jogo ativo; este inventário não revela seu custo.
- Sem migração de engine, sem inventar ganho de FPS e sem comprometer a direção de arte ou alterar toda a cena em lote. Aprovar um candidato por vez. Registrar decisões na base e no handoff.

## Referências técnicas
[Otimização 3D Godot](https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html) · [LOD](https://docs.godotengine.org/en/stable/tutorials/3d/mesh_lod.html) · [Escala de resolução](https://docs.godotengine.org/en/stable/tutorials/3d/resolution_scaling.html) · [Monitores Performance](https://docs.godotengine.org/en/stable/classes/class_performance.html) · [Occlusion culling](https://docs.godotengine.org/en/stable/tutorials/3d/occlusion_culling.html).
