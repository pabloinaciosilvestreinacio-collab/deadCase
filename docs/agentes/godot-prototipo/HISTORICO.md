# Histórico — godot-prototipo

## 2026-12-27 — Papel criado e baseline analisado pela coordenação

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash); a frente ainda não abriu sessão própria
- **Plano:** [`2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **O que foi feito:** inspeção estática de `scripts/` e `scenes/`; contagem de malhas, luzes e corpos; execução headless em cópia temporária (importação no editor + 90 frames) sem erros no console; importação do baseline (`f144b2b`).
- **Resultado:** baseline versionado e pronto para diagnóstico; nenhum código de jogo alterado.
- **Commits:** `f144b2b` — feat(prototipo): importar baseline do protótipo Godot 4.8
- **Próximo passo:** primeira sessão da frente reproduzir os erros de console e o bug de dano de arma no Godot gráfico.

## 2026-12-27 — P0 de console e dano de arma transferidos para `correcao-bugs`

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash)
- **Plano:** [`2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **O que foi feito:** a pedido do humano, criada a frente `correcao-bugs` com backlog em `docs/BUGS.md`; BUG-001 (erros de console no modo gráfico) e BUG-002 (infectado não recebe dano de arma) saíram deste plano e passaram para aquela frente; plano, handoff, memórias e histórico do `godot-prototipo` ajustados para focar em render, mundo e integração.
- **Resultado:** `godot-prototipo` segue com performance/render, melhorias visuais, integração de rigging e assets; correção de bugs/erros existentes fica com `correcao-bugs`.
- **Commits:** `docs(agentes): criar frente de correção de bugs e registro de erros`
- **Próximo passo:** primeira sessão registrar o baseline de performance e iniciar a otimização do render.

## 2026-12-27 — P1 render: simplificação inicial de sombras e detalhes (sem execução do Godot)

- **Harness/modelo:** subagente de `godot-prototipo` (OpenCode / DeepSeek V4.1 Flash)
- **Plano:** [`2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **O que foi feito:** simplificação de render por leitura e edição direta de cenas/config, **sem executar o Godot, sem testes e sem medir FPS** (a pedido do humano).
  - `scenes/world/ArchitectureFixes.tscn` e `scenes/world/ModelEnhancements.tscn`: as 7 `OmniLight3D` já estavam com `shadow_enabled = false` (nada a mudar); `cast_shadow = 0` em 11 malhas de detalhe de `ArchitectureFixes` (placas, faixa de acesso, vigas de beiral) e em todas as 121 malhas de detalhe de `ModelEnhancements`.
  - `scenes/Main.tscn`: `DirectionalLight3D` mantém sombra, mas com `directional_shadow_mode = 1` (2 splits em vez do padrão de 4), `directional_shadow_max_distance = 60.0` (padrão 100) e `shadow_blur = 1.5`.
  - `project.godot`: `lights_and_shadows/directional_shadow/size=2048` e `lights_and_shadows/positional_shadow/atlas_size=2048` (padrão 4096).
  - `scenes/props/Tree.tscn`: `visibility_range_end = 80.0` com margem de fade de 10 m (`visibility_range_fade_mode = 1`) nos 7 `MeshInstance3D`; `cast_shadow = 0` em `RootA`, `RootB` e `Canopy4` (tronco e copas principais continuam projetando sombra); colisão do tronco preservada.
  - `scenes/player/Player.tscn`: `Flashlight` (SpotLight3D) com `shadow_enabled = false` (continua iluminando, deixa de renderizar mapa de sombra por quadro); `cast_shadow = 0` em 8 malhas pequenas do personagem.
  - `scenes/world/Cabana07.tscn`: `cast_shadow = 0` em 26 malhas de piso/estrada/trilha e props pequenos.
  - `scenes/props/Interactable.tscn`, `scenes/actors/Infected.tscn` e `scenes/actors/Actor.tscn`: `cast_shadow = 0` em malhas minúsculas (visual de itens/documentos, mancha/queixo/olhos do infectado, crachá/mãos do ator).
- **Validação:** apenas revisão textual (CRLF/UTF-8 preservados, IDs de recursos e `load_steps` inalterados, sem chaves duplicadas em nó; colisões e nós referenciados por script intactos). O Godot não foi executado.
- **Resultado:** simplificações aplicadas; ganho **não medido**. Baseline e comparação antes×depois seguem como próximo passo.
- **Commits:** `perf(render): aliviar sombras e detalhes do mundo e do jogador`; `docs(agentes): registrar simplificação inicial de render`
- **Próximo passo:** rodar o Godot 4.8 gráfico no PC de referência, comparar com `c265ecd` (versão anterior a esta simplificação) e validar visualmente os pontos de risco (lanterna sem sombra, fade das árvores entre 70 e 80 m, sombra direcional limitada a 60 m).

- Frente cloud, 29/12. Bíblia consultada em geometria e ambiência. 0ee9f16 ligou a reserva e o acesso de serviço ao fluxo e validou fontes de casos. Pesquisa consultada sobre bloqueio de cápsula e contrato de save. Remodelagem do resgate e painel com três vistas sem HUD em docs/evidencias/servico. Próxima revisão em P1, sem aprovação artística.

- Frente cloud 29/12. P1 ensaiou Rocketbox MIT em Main conforme consulta de pesquisa. Bíblia conferida em silhueta e época. Duas poses e quatro câmeras em docs/evidencias/rocketbox. Uniforme de segurança e rig ainda não aceitos.

- P1 cloud. Bíblia conferida em roupa e proporção. Quatro movimentos UAL em Rocketbox e deslocamento TPS registrados em docs/evidencias/rocketbox/ual. Manter piloto separado até avaliar mãos, velocidade e apoio.

- Frente cloud. Bíblia consultada em ambiência e silhueta. Novas capturas da clareira 44d7515, correção do olhar na recepção e marcha do stalker em investigação. Ver docs/evidencias/elenco/movimento e matriz.

- P2/P7 cloud. Bancada de comunicações modelada no Blender. Bíblia de época e luz consultada. Provas de energia e correção de conexão no checkpoint em docs/evidencias/servico/posto.txt.

- Cloud, piloto jogável com prova TPS e IK. Bíblia consultada em silhueta e equipamento. Quatro rotas repetidas após a correção do visor. Ver docs/evidencias/rocketbox/jogavel.

- P2/P3 cloud. Bíblia consultada em interiores e luz. Mesas, bagagem, luminárias e gaveta de efeitos pessoais com P-02 persistente. Ver docs/evidencias/interiores. Não há identificação de estudante.

- Cloud. P1 avançou retarget e transições sem trocar a malha ativa. Bíblia conferida em postura e leitura TPS. Comparação em docs/evidencias/rocketbox/acoes.

- Cloud. P7 reproduziu Lab04 e comparou a margem em Main. Bíblia conferida em ambiência e geometria. Provas em docs/evidencias/lago.

- P6 cloud. Bíblia de iconografia e direção Arquivo Pinewood consultadas. Menu em gradiente, foco e nove ícones, teste em Main 720p em docs/evidencias/menu-v2.

P1 • Piloto de seis rigs em tests/elenco_ual.gd. Retarget e ensaio em Main, sem troca de atores.

P-03 • Pista da trilha norte recuperável no diário, minimapa e checkpoint v1. Testes em tests/rotas.sh incluem elenco, trilha, paciente e menu.

P1 • Teste de recarga e coleta real no depósito com piloto e base integrado às 20 execuções. Ver docs/evidencias/rocketbox/coleta.

P1 • A opção elenco do piloto combina os seis perfis com controladores da Main. Alça e apoio revistos. P2/P3/P6 • Marcadores de campo persistentes e descoberta do serviço, 21 execuções em tests/rotas.sh.

F/G • Traçado opcional em Casos e inspeção da etiqueta da mala. Save v1 aceita ausência de route_step e luggage_seen. Os testes de interiores e checkpoint cobrem as duas ordens de descoberta.

206267d e 2e2065c • Esqueleto único no piloto, clipes ligados à IA, mão de apoio, acessório, D-06 e maca. 23 testes em tests/rotas.sh. Provas em docs/evidencias/plantao.
