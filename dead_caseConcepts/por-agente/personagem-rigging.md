# Referências obrigatórias — personagem-rigging

Use as pranchas 03/05/32/17 primeiro como referências de movimento, transição e contato. Só depois, no marco de arte, trate as pranchas de anatomia/roupa/LOD e escolha de variante feminina.

[Catálogo geral](../README.md) · [Handoff do papel](../../docs/agentes/personagem-rigging/HANDOFF.md) · [Contrato de aceite](../../docs/agentes/pesquisa/CONTRATO_DE_ACEITE.md)

Abra os arquivos nas tarefas pertinentes e registre IDs. Não alterar precedência P0–P7, não tratar nomes/textos da imagem como cânone.

| Conceito | Usar para | Gate |
| --- | --- | --- |
| [DC-C01](../Camera_and_physics_concept_sheet_e9ca7b92.jpg) — Câmera e física (P0/P4/P7) | Exploração TPS, troca para mira, porta estreita, escadas, agachar, margem do lago, vegetação e alcance de objetos. | Reproduzir cada situação na build padrão; câmera não atravessa paredes, não anda sobre água, sem travas/teleporte. |
| [DC-C02](../Character_concept_sheet_for_game_6daebbf1.jpg) — Elenco humano (P1) | Silhuetas diferenciadas: policial parceiro, recepcionista, paciente e sobrevivente; roupas e proporções naturais. | Usar arquétipos, não os nomes/idades inventados; validar anatomia, pose, contato com chão e leitura TPS. |
| [DC-C03](../Character_locomotion_concept_sheet_43e3cf79.jpg) — Locomoção TPS (P4/P1) | Idle, caminhar/correr, arrancar/parar, virar, ré/strafe, andar agachado, salto/pouso e esquiva. | Movimento e transição com input real, pés firmes; homem é manequim de pose, não troca da protagonista. |
| [DC-C04](../Character_production_concept_sheet_0c4aee03.jpg) — Produção de personagens (P1/P7) | Separação roupa/cabelo/acessórios, rig humanoide, LOD e deformação. | Orçamento e rig medidos no Godot; desenho não é modelo/rig pronto nem aprovação de contagem. Referência masculina técnica apenas. |
| [DC-C05](../Combat_animation_concept_sheet_673c1a60.jpg) — Animações de combate digital (P4/P1) | Pose, mira de ombro, strafe, transição, efeito fictício de disparo/recarga, reação, esquiva e derrota. | Testar game feel e sincronismo de estado com movimento; prancha não é footage real nem autorização para arma real. |
| [DC-C12](../Extraction_area_concept_sheet_la%E2%80%A6_2452f600.jpg) — Extração (P0/P2/P4/P5) | Clareira acessível, veículo, equipe, maca, preparação antes/depois e sobrevivente. | Estado visível e animação/resgate coerentes antes de modal; testar rotas e sobrevivente; sem exigir modelo real citado. |
| [DC-C17](../Infected_AI_concept_sheet_47488672.jpg) — IA e encontros (P4/P1/P7) | Estados de patrulha, suspeita, alerta, investigação, busca, perda de contato; comum, stalker e brute. | IA de jogo consistente, percepção e retorno, evitar atravessar obstáculos, feedback legível; não tomar texto/novos nomes como cânone. |
| [DC-C18](../Infected_character_concept_sheet%E2%80%A6_47f31a6b.jpg) — Infectados (P1/P4) | Três arquétipos críveis, roupa e silhueta distintas, locomoção própria. | Sem monstros distorcidos; distinguir comportamento e animação em jogo. Não estabelecer novas pessoas/tipos fora do GDD. |
| [DC-C23](../Protagonist_concept_sheet_for_game_b1aee2a4.jpg) — Protagonista V1 (P1) | Policial feminina realista de cabelo curto, uniforme de época, mochila, vistas e rosto. | Variante de direção, não identidade/nome aprovado; preservar policial, sem confundir com recepcionista ou Amy. |
| [DC-C24](../Protagonist_concept_sheet_for_game_fcdaa003.jpg) — Protagonista V2 (P1) | Policial feminina com cabelo preso, uniforme, mochila, mãos/acessórios e vistas. | Comparar com V1 e Bíblia no momento de arte; seleção final não automática; validar rig, silhueta e FPS. |
| [DC-C32](../World_interaction_concept_sheet_cb6569ee.jpg) — Interação com mundo (P0/P3/P4/P1) | Portas, gavetas/caixas, documento, coleta, cura, painel fictício, diálogo e assistência; início-contato-fim. | Contato e animação, cancelamento, estado consistente, inventário/save sem duplicação, NPC visível; sem criar ação não aprovada. |
