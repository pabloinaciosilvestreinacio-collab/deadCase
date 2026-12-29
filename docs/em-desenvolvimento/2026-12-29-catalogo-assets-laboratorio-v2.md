# DEAD CASE — Asset Lab V2 | 29/12/2026
Status: **laboratório isolado, não integração**. Bíblia visual (prancha geometria, ambiência, mood e 2003) e AGENTS, handoff e prioridades consultadas contra checkpoint produtivo `c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb`. O projeto principal não foi editado. A/B e P0 continuam primeiro; campanha adormecida.

## Resultado medido
33/33 recursos instanciaram no Godot 4.8 stable GL Compatibility headless: 6 humanos, 3 variantes infectadas realistas, 16 infectados estilizados da origem, 5 props e 3 pilotos otimizados. Nos 19 infectados, todos os 95 clipes alteraram a pose de ossos ao comparar duas posições temporais. Isso prova importação/instanciação e mudança de pose, **não** retarget final em TPS, movimento físico ou FPS. 16 estilizados reprovados visualmente: o pacote recomendado traz somente o doador `zombie_cop.glb` em referências, nunca colocar o modelo cartunesco na Main. Os outros 15 permanecem na fonte gratuita, não no ZIP. As imagens são renders dos GLB/glTF reais, não arte gerada.

### Humanos: Rocketbox MIT (Copyright 2020 Microsoft)
[Repositório oficial](https://github.com/microsoft/Microsoft-Rocketbox), [licença MIT](https://github.com/microsoft/Microsoft-Rocketbox/blob/master/LICENSE.md), revisão `0943055db6ec570bcef9f2c8b41c9e5467c808f9`. Autores Microsoft Research/Rocketbox conforme README oficial. Licença permite modificação e redistribuição com inclusão do aviso; o pacote inclui o texto. Não assumir que marca/uniforme oficial pode ser copiado para publicação. Refazer brasões e sinalizações fictícios e conferir 2003.

| Modelo | Triângulos medidos | altura em Godot | Decisão de arte |
|---|---:|---:|---|
| Security_Female_01 | 8.426 | 1,74m | Melhor base inicial protagonista policial (rosto livre; refazer roupa/chapéu/colete e cabelo, identidade original) |
| Business_Female_01 | 8.966 | 1,74m | Recepcionista: traje proporcional, adaptar crachá, roupa do resort, face e material |
| Male_Adult_02 | 7.312 | 1,82m | Civil/sobrevivente, variar roupa e identidade |
| Medical_Male_01 | 7.581 | 1,81m | Funcionário médico, não paciente; ajustar função e roupa |
| Police_Female_01 | 9.583 | 1,85m | Alternativa tática, não a protagonista de rosto mascarado por padrão |
| Police_Male_02 | 9.787 | 1,84m | Alternativa policial tática, o original masculino sustenta a variante infectada |

- Todos têm 80 ossos de origem e uma malha skinned com materiais reais. FBX original refeito em Blender 4.3.2 para GLB, color/normal 1K, mapas de opacidade quando disponíveis; materiais antigos reconstruídos, specular legado não usado; três humanos armados tiveram as malhas de acessórios bélicos visuais removidas por material para que a produção use seu equipamento separado. Nenhuma arma funcional construída. Todos os assets originais seguem acessíveis.
- Primeira rodada 21/25: quatro humanos tinham dados de malha de ~1,7–1,85m, mas o nó do FBX trazia escala 0,01 no importado Godot. Reprovei e corrigi em Blender normalizando matriz de mundo de rig e malha, sem multiplicar escala na cena. Nova rodada 29/29 e final 33/33, dimensões em metros. Guardar a regressão.
- Humanos não possuem clips integrados. UAL1/UAL2 do Lab V1 continuam a opção para retarget humano natural, contato, animações TPS, mãos e equipamento. Não chamar de personagens finais; pequenas linhas/esquinas e qualidade da face devem melhorar no TPS.

### Infectados: três derivados proporcionais e cinco animações transferidas
[Polyy.AI pacote gratuito](https://polyyai.itch.io/3d-zombies-pack), licença CC0 1.0 no ZIP: modelos, texturas, pesos, rig e animações; pedido de não revender arquivos inalterados como seu próprio pacote respeitado. Obtenção gratuita sem compra, hash do ZIP e de cada dos 16 GLB no lock. Divulgação da origem: pack AI-assisted. Os desenhos cartunescos e desproporções não seguem a Bíblia; NÃO usar a malha no jogo. Doador de movimentos: somente `zombie_cop`, 52 ossos, 5 clips. O retarget experimental aplica direções de segmentos a 16 pares de ossos mapeados (16/16) no rig Rocketbox de 80, sem reconstruir geometria, preservar comprimentos e posições locais. Recoloração original via texturas (frio, desaturação e sujeira leve; não monstros deformados). As 3 variantes são MIT derivadas, com movimentos CC0, ambas as licenças incluídas.

| Piloto | Triângulos | Clipes Godot |
|---|---:|---|
| Infectado_Civil | 7.312 | 5 |
| Infectado_Medico | 7.581 | 5 |
| Infectado_Policial | 9.787 | 5 |

Os cinco clips são Idle, Shamble, Drag, Reach e Attack, remapeados para novo esqueleto, amostrados de dois em dois quadros. Retarget de direção não transfere twist, fingers, pose facial nem trajetória de raiz exata. A auditoria Blender avaliou nove amostras por clip, 135 amostras em 3 modelos: alturas de 1,47–1,81m durante poses; pés de -5 mm a 125 mm em relação ao solo, especialmente Attack/Drag. Isso confirma **defeito de contato** a corrigir com foot-lock/IK, não afirmar animação final. Possíveis mãos rígidas, necessidade de blend, hit reactions, morte, corrida e variação específica de Stalker/Brute. Não substituir Common/Stalker/Brute em massa, usar um piloto Common primeiro; aparência ainda precisa desgaste, olhos, cabelo e diferenças de silhueta. Não chamar o médico de paciente. Polícia tática tem rosto coberto e precisa identidade fictícia.

### Interiores: cinco novos props, originais + candidatos
Fonte [Poly Haven CC0](https://polyhaven.com/license); arquivos glTF 1K com .bin e texturas acompanhando a estrutura original; verificar hashes MD5 publicados e SHA-256. Dimensões/contagem reais medidas. 
| Asset / autor | Original | Piloto | Uso |
|---|---:|---:|---|
| [Metal Office Desk](https://polyhaven.com/a/metal_office_desk), Ulan Cabanilla | 6.898 | — | Recepção/enfermaria, 6 gavetas + 2 bandejas como malhas independentes; criar interação e colisão |
| [Painted Wooden Cabinet](https://polyhaven.com/a/painted_wooden_cabinet), Kirill Sannikov | 2.227 | — | Cabana/depósito, 2 portas + 2 gavetas separadas, armário com itens físicos |
| [Old Bed Frame](https://polyhaven.com/a/old_bed_frame), Luca B | 49.990 | 11.999 | Cabana/enfermaria, adicionar colchão/roupa de cama e colisão; ‑76% tris |
| [Wheelchair 01](https://polyhaven.com/a/wheelchair_01), Garreth Dean | 40.252 | 14.000 | Enfermaria, cadeira convincente; ‑65% tris |
| [Vintage Radio Transceiver](https://polyhaven.com/a/vintage_radio_transceiver), Mateusz Sadek | 42.350 | 9.987 | Rádio antigo de comunicação apenas ficcional, ótimo na mesa de recepção/segurança; ‑76% tris. 14 partes incluem microfone, dial e cabos; revisão de configuração visual necessária |

Redução de 96.606 triângulos-base nos três recursos em conjunto (132.592→35.986, −72,9%), sem confundir com FPS. Pilotos conservam malhas separadas, materiais e UV por processo; renders isolados visualmente próximos, inspeção TPS/UV/colisor ainda obrigatória. Não replicar modelos de alto custo no mapa inteiro; Lab04 mede custos por setor.

## Reprodução
Crie pasta descartável; jamais importar candidatos diretamente na produção. O ZIP contém 17 candidatos (6 humanos, 3 infectados, 5 props + 3 otimizações), doador CC0 separado, fontes/licenças, pranchas e resultados. Os 15 zumbis restantes reprovados não vão no pacote: obtenha o ZIP gratuito de origem pelo botão de download (zero contribuição) se precisar reproduzir 33/33; extraia somente rigged/*.glb na pasta isolada. Confirme o SHA-256 no asset-lock. Nenhum token de download/pagamento armazenado.
1. Crie `test-project` do zero, copie `codigo/project.godot` e `codigo/check.gd`. Crie `models`; copie GLBs de personagens e o conteúdo de interiores (mantendo subpastas/arquivos). Para rodar o teste completo, copie os 16 GLBs originais Polyy para models/ (incluindo doador; nenhum na produção). Para reproduzir exatamente, mantenha interiores em `models/props/`.
2. Godot 4.8: `godot --headless --path test-project --editor --import --quit`; `godot --headless --path test-project -s res://check.gd`. Resultado JSON em res://resultado.json. A rotação de osso deve mudar nos cinco clips de cada infectado, humanos em metros, todos com meshes não nulos. Teste usa headless; não é prova visual.
3. Regerar Rocketbox via `python codigo/download_rocket.py` (fixa árvore Git e hash de cada blob), depois `blender -b -P codigo/convert_rocket.py -- /copia/raw /copia/fixed`. Normalização do FBX é obrigatória; Python verifica lock. `python codigo/tint_infected.py fixed infect-textures`; `blender -b -P codigo/retarget_infected.py -- fixed /copia/zombie_cop.glb infect-textures infected`. Usar Python com numpy/Pillow para tint. Hash de saída pode variar por exportador, validar se regenerado.
4. `python codigo/download_props.py`, depois `blender -b -P codigo/optimize_render_props.py -- /copia/test-project/models/props /copia/props-render`. Os scripts de render e audit reproduzem evidências; arquivos binários existentes são os verificados.
5. P0 A/B primeiro. Em P1 um humano e um infectado testados isoladamente em movimento TPS, clips humanos UAL, mapa de ossos e material, contato dos pés e mãos, câmera, escala e colisão. Em P2/P5 primeiro uma mesa/gaveta ou armário e documento físico, rádio com mecânica existente, posteriormente enfermaria. Repetir 31 regressões da produção, percurso normal/alternativo, P7/benchmark. Nada integrado ou aprovado por mero headless. Registrar ASSET_CREDITS ao integrar; não ampliar campanha.
