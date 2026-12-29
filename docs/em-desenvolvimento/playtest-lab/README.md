# DEAD CASE — Playtest Lab 03
Abra DEAD_CASE_Playtest_Lab03.html em Chrome/Firefox/Edge. Painel do observador, sem backend ou telemetria, não mostre ao participante cego. 
1. Preencha código anônimo, SHA e consentimento (para teste humano). 
2. Inicie no primeiro controle do jogo; registre setor/eventos; use pausa real somente para interrupções fora do jogo.
3. Escolha resultado, encerre, responda debrief e exporte JSON. CSV contém só os eventos.
4. Use `python resumir_playtests.py sessao1.json sessao2.json --saida resumo.json` para agregar por build. Não envie dados individuais ao GitHub.
Leia PROTOCOLO.md (observador). Ficha CSV alternativa.
`node validar_lab.js` testa lógica com dados sintéticos e produz arquivos de teste; não confundir com sessão real. O HTML não foi executado em navegador real neste ambiente; Chromium indisponível e download bloqueado. Nenhum teste humano ou benchmark realizado.
