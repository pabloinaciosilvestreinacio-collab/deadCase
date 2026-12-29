---
name: dead-case-debug-verify
description: Corrigir uma regressão de Godot, física, estado, animação ou IA em um lote autorizado, com teste direcionado; não usar para refatoração geral.
---

# Diagnóstico mínimo e verificação

Adaptação de systematic-debugging, TDD e verification-before-completion de [Superpowers](https://github.com/obra/superpowers). Use apenas após o gate de liberação.

- Reproduza a falha por input/rota/teste existente; registre expectativa, observado, erro/log e símbolo responsável. Não inventar resultado.
- Isole hipótese única e escreva ou adapte teste comportamental quando viável. Registre falha anterior à correção; se teste automático não reproduzir, descreva passo gráfico/manual e a limitação.
- Corrija a menor causa comprovada nos arquivos reservados. Preserve save, input, rotas e mecanismos existentes. Não mascarar por tolerância/teste fraco.
- Faça teste dirigido após correção; preserve o log, exit code e evidência. Regressão integrada uma vez no marco, cedo em alto risco. Se duas tentativas sem progresso, escale ao supervisor com dados.
- Entregue P/ID, diff/HEAD, comandos, evidência e pendência. Diferencie teste headless, simulado, jogo gráfico, playtest e hardware real.
