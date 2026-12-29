# Handoff — godot-prototipo

- **Papel:** dono do protótipo Godot: render mais leve, mundo visualmente menos quadrado e integração de assets/rigging no jogo. Bugs e erros do jogo existente são da frente [`correcao-bugs`](../correcao-bugs/HANDOFF.md).
- **Status:** ativo
- **Atualizado em:** 2026-12-28
- **Último harness/modelo:** subagente de `godot-prototipo` (OpenCode / DeepSeek V4.1 Flash)
- **Worktree:** `.worktrees/godot-prototipo` · **Branch:** `frente/godot-prototipo`
- **Bíblia de referências (leitura obrigatória antes de qualquer tarefa):** [`docs/BIBLIA_REFERENCIAS.md`](../../BIBLIA_REFERENCIAS.md) e prancha em [`docs/referencias/`](../../referencias/biblia-de-referencias-preview.jpg).

## Estado atual

- Baseline do protótipo (`f144b2b`) versionado; em 2026-12-27 os P0 de console limpo (BUG-001) e dano de arma em infectados (BUG-002) passaram para a frente `correcao-bugs`; o backlog fica em [`docs/BUGS.md`](../../BUGS.md).
- **P1 — render, simplificação inicial aplicada sem executar o Godot nem medir FPS** (a pedido do humano):
  - `project.godot`: atlas de sombra direcional e posicional em 2048 (padrão 4096).
  - `scenes/Main.tscn`: `DirectionalLight3D` com 2 splits, distância máxima de sombra 60 m e `shadow_blur = 1.5`; sombra direcional continua ligada.
  - `scenes/props/Tree.tscn`: `visibility_range_end = 80.0` (fade de 10 m) nos 7 `MeshInstance3D`; `cast_shadow = 0` em raízes e topo (`RootA`, `RootB`, `Canopy4`).
  - `scenes/player/Player.tscn`: lanterna (`Flashlight`, SpotLight3D) sem sombra (`shadow_enabled = false`); `cast_shadow = 0` em 8 malhas pequenas.
  - `scenes/world/ModelEnhancements.tscn`: `cast_shadow = 0` nas 121 malhas de detalhe; as 2 `OmniLight3D` já estavam sem sombra.
  - `scenes/world/ArchitectureFixes.tscn`: `cast_shadow = 0` em 11 malhas de detalhe; as 5 `OmniLight3D` já estavam sem sombra.
  - `scenes/world/Cabana07.tscn`: `cast_shadow = 0` em 26 malhas de piso/estrada/trilha e props pequenos.
  - `scenes/props/Interactable.tscn`, `scenes/actors/Infected.tscn`, `scenes/actors/Actor.tscn`: `cast_shadow = 0` em malhas minúsculas.
- Nada foi aberto no Godot nesta sessão: sintaxe dos `.tscn` conferida só por revisão textual e **não há baseline nem ganho medido**.
- Leitura inicial anterior (mantida): `scripts/player.gd` (movimento, câmera TPS, arma, melee, animações procedurais), `scripts/infected.gd` (IA, variantes, vida, animações procedurais), `scripts/game_ui.gd` (UI construída por código), cena principal `scenes/Main.tscn` → `scenes/world/Cabana07.tscn`.
- `README.md` original ainda diz que o projeto não foi aberto no Godot; não confie nessa nota para o estado atual.

## Próximos passos

1. Abrir a worktree `.worktrees/godot-prototipo` no Godot 4.8 gráfico e registrar **baseline e depois** (FPS/tempo de quadro, draw calls, luzes/sombras) na cena inicial e em combate; para o "antes", usar `c265ecd` (commit anterior à simplificação de render) ou `git stash` das mudanças.
2. Validar visualmente os pontos de risco da simplificação: lanterna sem sombra projetada, fade das árvores entre 70 e 80 m (evitar pop visível nos limites do mapa), sombra direcional sumindo após 60 m, placas/vigas sem sombra e possíveis erros de shader/console.
3. Continuar o P1 — render: `MultiMeshInstance3D` para as 28 árvores (hoje 28 × 7 = 196 `MeshInstance3D`; colisões ficam nos `StaticBody3D` atuais), `cast_shadow = 0` nos glTF instanciados (5 caixotes e 3 lamparinas em `ModelEnhancements`, via cena importada ou filhos editáveis), agrupamento de malhas estáticas por material e revisão de luzes/qualidade do GL Compatibility.
4. Melhorar o visual do mundo (substituir primitivos por modelos 3D, iluminação, composição) e integrar o personagem riggado entregue por `personagem-rigging` e os lotes de `assets-procedurais`.
5. Atualizar plano, histórico, memórias e handoff; commitar na branch e fazer push.

## Bloqueios e dependências

- Modelo/rig do personagem e assets procedurais ainda não entregues; o baseline de performance e as melhorias de mundo não dependem deles.
- Medição de FPS/draw calls depende de rodar o Godot 4.8 gráfico no PC de referência (não feito nesta sessão por pedido explícito do humano).
- Bugs/erros do jogo existente: registrar em `docs/BUGS.md` e avisar `correcao-bugs`; regressões introduzidas por esta frente são corrigidas aqui.

## Contexto para retomar

- **Plano:** [`docs/planos/em-execucao/2026-12-27-prototipo-godot.md`](../../planos/em-execucao/2026-12-27-prototipo-godot.md)
- **Plano-mestre:** [`docs/planos/em-execucao/2026-12-27-fase-1-prototipo.md`](../../planos/em-execucao/2026-12-27-fase-1-prototipo.md)
- **Bugs e erros:** backlog único em [`docs/BUGS.md`](../../BUGS.md), dono `correcao-bugs`; pistas do BUG-002 (dano de arma em infectados) estão na entrada do bug. Não corrigir bug do jogo existente por conta própria sem combinar: registrar/avisar `correcao-bugs`.
- **Contrato com outras frentes:** não editar `scripts/game_ui.gd`, `scripts/minimap.gd` e `scenes/ui/` (frentes `ui` e `interfaces-jogador`); mudanças em `player.gd`/`infected.gd`/`actor.gd` para rigging são compartilhadas com `personagem-rigging`; patches de `correcao-bugs` nesses arquivos chegam com aviso no handoff.

### Adendo cloud 29/12
Na frente cloud-qualidade-visual, P0/P3 passou quatro combinações de percurso simulado e retomada A/C/F/G. P2 gerador e extração ainda em revisão. P1 piloto isolado em docs/evidencias/rocketbox, falta locomoção e contato. Ver matriz e preservar personagem ativa até avaliar o piloto em movimento.

- Após ba86262 e 44d7515, piloto UAL com quatro movimentos, clareira arborizada e comportamento de olhar e marcha revisados. Quatro percursos passaram. Priorizar contato horizontal da passada e equipamento do piloto, comparação de NPCs e infectados, bancada do gerador. Sem troca de elenco.

- Posto de rádio remodelado e testado. Manter sinal ligado diretamente a set_visible do visor, evitando referência inválida ao recriar Main. Evidências e medição em docs/evidencias/servico/posto.txt.

- Cloud após 2b27562. Piloto jogável em tests/patrulha_jogavel.gd, isolado por linha de comando, apoio ainda desliza. Mãos e transições incompletas. Caderno opcional P-02 no armário 07, persistência validada. Provas e logs em docs/evidencias/interiores. Repetir tests/rotas.sh ao alterar gameplay. Próximos focos em passada horizontal, equipamento, rig alternativo por classe e vestígios físicos da trilha norte. Campanha adormecida.

## Continuidade após e999c34

Pilotos em tests/patrulha_jogavel.gd e tests/elenco_ual.gd, sem promoção de arte. Margem simplificada e menu revisado. P-03 opcional em (-12, -21), restaurado por checkpoint. Executar GODOT=godot bash tests/rotas.sh com perfil temporário criado pelo script. Pendentes contato das mãos, deslizamento residual, papéis distintos, rota dedutível F e aferição em hardware real. Campanha adormecida.

## Após ed27c2a
Rodar godot --script tests/patrulha_jogavel.gd -- elenco para testar o lote integrado no editor de desenvolvimento. Ainda experimental, não exportado. Revisar contato inicial da gaveta, sincronia dos golpes e custo dos rigs em duplicidade. O mapa recupera P-01 a P-03 e Service07. A campanha permanece adormecida.

Continuação em faa290b • Caso F com traçado persistente, G com inspeção da mala. 21 execuções. O piloto com elenco consome cerca de 80 MiB adicionais de pico RSS em headless. Medir novamente após substituir a duplicação dos controladores visuais. Ainda sem aprovação de arte ou playtest humano.

## Piloto com esqueleto único
O modo elenco já substitui os rigs originais após instanciar a cena. A implantação continua opcional. Rever dedos durante recarga, início dos golpes, animação de retirada e custo no PC alvo. Os objetos de plantão e resgate já pertencem à Main padrão. Consultar docs/evidencias/plantao. Testes automatizados não confirmam duração ou aprovação visual.

## Primeira onda supervisionada
Base 87bd79b. P0-FIS e P0-EST foram admitidos com GPT-5.6-Luna/low, IDs /root/p0_fis_impl e /root/p0_est_impl. Consultados contrato e receitas em a81309a, Bíblia e DC-C01/06/32 e DC-C12/20/08 no briefing. P0 rastreado em ab5d064, 117d078 e 03151fc. O lote de alas e o piloto em andamento permanecem no worktree local. Faltam revisão de câmera obstruída e prova humana. Evidências em docs/evidencias/p0-supervisionado.
