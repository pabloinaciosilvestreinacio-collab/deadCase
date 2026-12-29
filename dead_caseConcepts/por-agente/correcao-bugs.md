# Referências obrigatórias — correcao-bugs

Use câmera/física, locomoção, interações, IA, extração e loop como roteiros de regressão da build padrão. Não aprovar uma correção só por semelhança visual.

[Catálogo geral](../README.md) · [Handoff do papel](../../docs/agentes/correcao-bugs/HANDOFF.md) · [Contrato de aceite](../../docs/agentes/pesquisa/CONTRATO_DE_ACEITE.md)

Abra os arquivos nas tarefas pertinentes e registre IDs. Não alterar precedência P0–P7, não tratar nomes/textos da imagem como cânone.

| Conceito | Usar para | Gate |
| --- | --- | --- |
| [DC-C01](../Camera_and_physics_concept_sheet_e9ca7b92.jpg) — Câmera e física (P0/P4/P7) | Exploração TPS, troca para mira, porta estreita, escadas, agachar, margem do lago, vegetação e alcance de objetos. | Reproduzir cada situação na build padrão; câmera não atravessa paredes, não anda sobre água, sem travas/teleporte. |
| [DC-C03](../Character_locomotion_concept_sheet_43e3cf79.jpg) — Locomoção TPS (P4/P1) | Idle, caminhar/correr, arrancar/parar, virar, ré/strafe, andar agachado, salto/pouso e esquiva. | Movimento e transição com input real, pés firmes; homem é manequim de pose, não troca da protagonista. |
| [DC-C05](../Combat_animation_concept_sheet_673c1a60.jpg) — Animações de combate digital (P4/P1) | Pose, mira de ombro, strafe, transição, efeito fictício de disparo/recarga, reação, esquiva e derrota. | Testar game feel e sincronismo de estado com movimento; prancha não é footage real nem autorização para arma real. |
| [DC-C08](../Dead_Case_gameplay_loop_concept_6423219a.jpg) — Loop 12–15 min (P3/P4) | Chegada, pista, escolha, descoberta, furtividade/combate, consequência, retorno. | Validar um trecho curto com escolhas e ação real, não confundir com meta de ≥60 min; usar casos canônicos, não as novas identidades/itens. |
| [DC-C12](../Extraction_area_concept_sheet_la%E2%80%A6_2452f600.jpg) — Extração (P0/P2/P4/P5) | Clareira acessível, veículo, equipe, maca, preparação antes/depois e sobrevivente. | Estado visível e animação/resgate coerentes antes de modal; testar rotas e sobrevivente; sem exigir modelo real citado. |
| [DC-C17](../Infected_AI_concept_sheet_47488672.jpg) — IA e encontros (P4/P1/P7) | Estados de patrulha, suspeita, alerta, investigação, busca, perda de contato; comum, stalker e brute. | IA de jogo consistente, percepção e retorno, evitar atravessar obstáculos, feedback legível; não tomar texto/novos nomes como cânone. |
| [DC-C28](../Settings_and_accessibility_conce%E2%80%A6_580c074a.jpg) — Configurações e acessibilidade (P6/P7) | Controles, idioma, brilho/gráficos, áudio, HUD, legendas e foco. | Navegação por teclado/controle, persistência, alternativas não cromáticas, resolução alvo; confirmar cada controle. |
| [DC-C32](../World_interaction_concept_sheet_cb6569ee.jpg) — Interação com mundo (P0/P3/P4/P1) | Portas, gavetas/caixas, documento, coleta, cura, painel fictício, diálogo e assistência; início-contato-fim. | Contato e animação, cancelamento, estado consistente, inventário/save sem duplicação, NPC visível; sem criar ação não aprovada. |
