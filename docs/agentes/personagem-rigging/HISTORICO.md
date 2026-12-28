# Histórico — personagem-rigging

## 2026-12-27 — Papel criado e contrato de personagem mapeado pela coordenação

- **Harness/modelo:** coordenação (OpenCode / DeepSeek V4.1 Flash); a frente ainda não abriu sessão própria
- **Plano:** [`2026-12-27-personagem-rigging.md`](../../planos/em-execucao/2026-12-27-personagem-rigging.md)
- **O que foi feito:** lidos `scripts/player.gd`, `scripts/infected.gd`, `scripts/actor.gd`, `scenes/player/Player.tscn` e cenas de atores; mapeados os caminhos de nós e as animações procedurais existentes; importado o baseline (`f144b2b`).
- **Resultado:** contrato de integração documentado; nenhum asset importado ou código alterado.
- **Commits:** `f144b2b` — feat(prototipo): importar baseline do protótipo Godot 4.8
- **Próximo passo:** primeira sessão confirmar o personagem/arquivo fonte com o humano e iniciar a importação.

## 2026-12-28 — Correção da pose do paciente

- **Harness/modelo:** Codex.
- **Bíblia consultada:** geometria, vestuário e época 2003.
- **Entrega:** posicionamento do quadril na borda da maca e articulação dos joelhos em `Actor.tscn` e `actor.gd`. A pose anterior deslocava e inclinava todo o corpo.
- **Validação:** Godot 4.8 importou e executou 90 frames headless. A execução gráfica por 180 frames usou ANGLE no Intel HD 630 e terminou sem erros de script. O teste `tests/pose_paciente.gd` confirmou quadril a 0,82 m e pés fora da maca.
- **Limitação:** não houve inspeção visual da pose em gameplay nem validação de todos os personagens. A geometria permanece primitiva.
- **Commit:** fix(personagem): apoiar paciente na borda da maca.

## 2026-12-28 — Evidência gráfica

- A [captura da cena](../../evidencias/paciente-pose.png) mostra a pose na enfermaria. O colete vermelho em bloco foi removido do paciente e substituído por uma faixa no braço.
- A imagem ainda mostra a limitação da geometria primitiva. A substituição por um modelo humano permanece pendente.
- Para repetir a captura com Godot gráfico, execute `godot --path . --script res://tests/capturar_paciente.gd -- <caminho.png>`.

## 28/12/2026 — Malhas humanas e animações externas

- Integradas três variantes humanas em GLB, com 19 ossos e 26 clipes exigidos pelo teste de rig.
- Retarget da UAL1 com alinhamento das poses de repouso. Locomoção, agachamento, reação e interação conectados ao jogador.
- A pose sentada do paciente foi posicionada na borda do leito. Captura gráfica disponível em `evidencias/remodelagem/paciente.png`.
- A qualidade facial, o contato de mãos em ações e todas as transições ainda exigem revisão visual. O teste automatizado de rig verifica estrutura e clipes, sem aprovar a aparência.
