# DEAD CASE — direção de interface, menu e iconografia

**28/12/2026 · 22h12 Fortaleza · Pesquisa P6 com P0/P7 contínuos.** Pedido explícito do humano: a UI está pobre, parece composta apenas por quadrados; melhorar especialmente iconografia, e fazer menu de jogo completo, estilo console/PC, com alternância de páginas, criar novo jogo, configurações de brilho/HUD e tutorial ambiental na fase de teste. Este documento é parecer do [agente de pesquisa](../agentes/pesquisa/HANDOFF.md), lido junto com o [plano P0–P7](../planos/em-execucao/2026-12-28-cabana07-prioridades.md), [Bíblia](../BIBLIA_REFERENCIAS.md) e [guia de avanço](2026-12-28-guia-avanco-cabana07.md). Não cria nova frente paralela nem altera código.

## 1. Auditoria do que existe de verdade

[game_ui.gd no checkpoint c920302](https://github.com/pabloinaciosilvestreinacio-collab/deadCase/blob/c920302cd01dcd68c9c8cdabd8b77cec90a0a0bb/scripts/game_ui.gd). Conferir HEAD atual antes da implementação.

| Evidência no código | Lacuna/recomendação |
|---|---|
| Linhas 660–703 e 869–900: menu com `janela.jpg`, painel fixo 484×620, logo textual, breve sinopse e Continue/Nova Operação/Configurações/Créditos/Sair. Páginas 0–2 reusam corpo de texto e um layout. | Não apagar o que funciona. Transformar Nova Operação em Novo Jogo com seleção explícita de sessão, resumo e confirmação; criar Carregar Jogo/estado sem save e sistema de subtelas real. Alternância visual de área/arte, títulos e descrição contextual, não apenas trocar texto. |
| Linhas 579–608: duas opções persistidas no `user://hud.cfg` (HUD permanente e sombras econômicas) compartilhadas com pausa. | Expandir para preferências gerais e categorias, com preview de brilho/HUD, opções persistentes, reset/voltar e migração do arquivo existente. Não criar sliders sem efeito real. |
| Linhas 1003–1033: inventário usa botões 108×108, ícones 34×34 posicionados por código; medkit e bandage usam o mesmo `medico.svg`; muitos itens caem em `item.svg`. | Falha semântica e visual. Ícones distintos e consistentes, miniaturas de objetos, foco forte e texto de seleção. Manter os oito espaços e regras de inventário; não adicionar RPG inventado. Evitar destruir/recriar todos os botões a cada seleção, pois foco pode se perder; atualizar seus conteúdos e estados. |
| Linhas 127–153: HUD contextual já esconde elementos com timers; minimapa e dicas apenas em HUD permanente; vida baixa tem pulso e dano flash. Linhas 155–170: parte das ações usa teclas fixas. | Preservar sistema contextual; disponibilizar opções granulares, modo reduzido, acesso a pistas sem cor, modo sem pulsos e ações reais remapeáveis. |
| Linhas 832–866: `Checkpoint.read_slot()`, uma retomada visível quando válido, save manual, reload e restore. | Começar com o slot existente e carregamento seguro; não simular múltiplos slots sem persistência. Compatibilidade de v1, erro de slot, New Game sem sobrescrever save automaticamente e confirmação de sobrescrita. |
| Layout por código em `game_ui.gd`, `GameUI.tscn` mínimo; funções públicas usadas pela lógica. | Extrair gradualmente Theme e componentes editáveis, sem reescrever toda UI de uma vez; manter API e integração. |

## 2. Direção artística original escolhida: Arquivo Pinewood

Interface de sobrevivência com identidade de **dossiê de operação policial, outubro de 2003**: fundo do resort e imagens autênticas de cenário, tipografia condensada e editorial, placas de arquivo, pequenos números de evidência como metadados, composição assimétrica, espaço negativo e pouco cromado. Não fazer menu de loja, cartão colorido, dashboard web, estilo neon, clone de Resident Evil ou HUD permanente cheio de caixas. Não confundir UI extradiegética com tecnologia disponível à personagem em 2003.

- **Paleta inicial para teste:** preto azulado `#0B1318`, grafite `#192529`, branco quente `#F0EDE3`, âmbar `#D6A365` para foco/ação, azul lavado `#91BDC4` para informação, vermelho `#C8665C` acompanhado de símbolo e texto para risco. Amostras precisam passar teste de contraste sobre fundo real; não usar red/green como única distinção.
- **Tipografia:** Barlow Condensed Semibold para títulos/placas de seção/itens principais; Barlow Regular/Medium para textos e números; fonte monoespaçada existente ou legalmente obtida apenas para ID, horário e documento, sem apertar a leitura. [Barlow original](https://github.com/jpt/barlow) é OFL 1.1; distribuir licença junto aos arquivos e conferir acentos PT-BR. Uma família consistente é melhor que cinco fontes.
- **Escala inicial 720p:** nome principal 56–76 px, menus 24–28 px, legenda e corpo 18–22 px, captions auxiliares 16–18 px, ícones gerais 24–32 px, itens 64–88 px. Medir na resolução física, não só viewport. Ajuste de escala 100/125/150%, margens seguras e quebra de textos sem recorte em PT-BR e EN. Textos importantes com contraste alvo ≥4,5:1, borda/placa semitransparente onde necessário. Foco é linha/chevron + sublinhado/realce e texto, não cor isolada.
- **Movimento:** transições curtas de 150–220 ms (hipótese de partida), crossfade de imagem e deslocamento suave de título; menu mantém alvo de foco e não atrasa input. Reduzir movimento desativa animações não essenciais. Sons de UI discretos e originais/licenciados (foco, confirmar, voltar, erro) com controle de volume e mudo. Sem baixar áudio de jogos conhecidos.
- **Fundo:** na tela principal, paisagem real do lago/resort já existente, luz de recepção ao fundo e composição escura à esquerda. Ao alternar entre Novo Jogo, Carregar e Configurações, usar composição distinta ou reenquadramento de captura genuína da mesma área (recepção, trilha/cabana, imagem de calibração); pequeno efeito atmosférico apenas se medido. Não manter 3D pesado rodando atrás do menu; pré-render leve recomendado no PC alvo. Nada de imagens que prometam cenários inexistentes.

## 3. Fluxo de telas: sensação de jogo comercial, sem escopo vazio

```
Primeiro acesso → idioma PT-BR / English → calibração de brilho (três marcas)
  → acessibilidade essencial (legendas, escala HUD, movimento reduzido)
  → título / menu principal
    Continuar → último save válido (se houver)
    Novo jogo → "Operação Cabana 07" → sessão e resumo sem spoiler
      → experiência Padrão / assistências opcionais validadas → confirmar → entrada jogável
    Carregar jogo → card de checkpoint: setor, horário/data de save, progresso confirmado, carregar
    Configurações → abas Vídeo | Áudio | Controles | Interface | Acessibilidade | Idioma
    Créditos → equipe e licenças → voltar
    Sair → confirmar
Em jogo → pausa → Retomar / Salvar / Carregar / Configurações / Reiniciar / Voltar ao menu
Morte → Tentar novamente / Retomar último checkpoint / Voltar ao menu
Extração → relatório e decisões → Novo jogo / Menu
```

Não confundir idioma com país: “Português (Brasil)” e “English”, sem selecionar países sem tradução real. Primeiro acesso concluído persiste; todas opções continuam acessíveis depois. No primeiro acesso, foco em brilho/legendas antes da missão; jogador pode pular ajustes e retornar. Sinopse original dentro do cânone: outubro de 2003, uma excursão escolar no resort, comunicações interrompidas, policial e parceiro enviados para investigar. Apresentação breve com opções de pular/reler e sem revelar AMSC ou soluções. A fase de teste é introdução jogável, não “versão de laboratório” na cara do jogador; modo QA separado, visível só em debug. Não cobrar criação de personagem ou campanha inteira sem decisão humana.

**Save/novo jogo:** usar a validação do checkpoint existente e migrar v1 conforme P0. No estado inicial, Continuar aparece desabilitado com “Nenhum checkpoint”; Carregar abre a lista com estado vazio. Novo Jogo prepara nova sessão sem destruir o save anterior (aviso/confirmar antes de sobrescrever no save). Se for seguro implementar slots, 3 manuais + autosave é uma expansão candidata, não pré-requisito para o primeiro lote. Não inventar hora, miniatura ou estatística; se não existe metadado no save, não exibir ou guardar com versão compatível. UI sempre diferencia “reiniciar missão” de “voltar ao menu” e de “carregar”.

## 4. Iconografia — substituir quadrados por linguagem visual

Três famílias coerentes, cada uma com função. Ícone precisa ser reconhecido em monocromático a 24 px; a miniatura do item deve ser reconhecível a 64 px. Evitar mistura aleatória de emojis, fontes de símbolos, glyphs diferentes por estado e fundos de blocos coloridos.

| Família | Recomendação | Fonte/licença verificada |
|---|---|---|
| Interface geral (menu, lupa, brilho, áudio, idioma, voltar, confirmar, diário, mapa, objetivo, alerta, acessibilidade) | Lucide, recortar somente SVGs necessários; traço padronizado, variantes preenchidas para foco se preciso. Exemplos: settings, sun, volume-2, subtitles, map, notebook, eye, lock, check, arrow-left, triangle-alert, compass, crosshair. | [Lucide catálogo](https://lucide.dev/icons/), [licença oficial](https://lucide.dev/license): ISC; alguns glyphs derivados de Feather são MIT. Manter os avisos de ambos quando aplicáveis. |
| Ações/controle (teclas, mouse, D-pad, ombros e botões de controle) | Kenney Input Prompts, escolher os glyphs do dispositivo ativo; nomes acessíveis e fallback textual, atualizar automaticamente quando input mudar. | [Pacote oficial do autor](https://kenney-assets.itch.io/input-prompts), CC0. Não usar logotipos de plataformas para insinuar certificação. |
| Objetos e estados especiais (kit médico, bandagem, munição virtual, fusível, lanterna, chave, rádio, documentos) | Silhuetas Game-icons para base e peças originais quando o catálogo não corresponder; preferir miniaturas reais de itens 3D em inventário. | [Game-icons](https://game-icons.net/about.html), CC BY 3.0; registrar por arquivo autor/URL/licença e adaptação. [Kit médico – Delapouite](https://game-icons.net/1x1/delapouite/first-aid-kit.html), [bandagem – Lorc](https://game-icons.net/1x1/lorc/bandage-roll.html), [lanterna – Delapouite](https://game-icons.net/1x1/delapouite/flashlight.html), [rádio – Delapouite](https://game-icons.net/1x1/delapouite/walkie-talkie.html). Chave/fusível/munição e arma virtual: desenhar silhueta original coerente com asset real; não reutilizar genérico incompatível. |

### Atlas proposto (mínimo para a operação)

- Navegação: confirmar, voltar, menu, configurações, som, brilho, tela, acessibilidade, idioma, teclado, controle, salvar, carregar, sair, informação, perigo, bloqueado, concluído, não descoberto, nova pista.
- Jogador: vida, fôlego, agachar, correr, mira, arma virtual equipada, munição, recarga, lanterna on/off, cura, percepção/alerta, ruído, direção de ameaça (opcional), interação, conversar, examinar, pegar, usar, voltar.
- Inventário: kit médico fechado, rolo de bandagem, fusível elétrico com terminais, chave de serviço dentada, caixa de munição virtual, silhueta do equipamento virtual, rádio, documento, envelope/ficha clínica, mochila. Cada um com nome real, quantidade e ação; itens bloqueados têm cadeado + texto; raridade colorida sem sentido está fora de escopo.
- Mapa/dossiê: Você, aliado, recepção, Cabana 07, enfermaria, gerador, depósito, hotel, cais, extração, porta bloqueada, caminho liberado, documento/pista, caso ativo/concluído, fato/relato/inferência. Objetivos desconhecidos não têm nome ou localização revelada sem descoberta; opção de lista textual de lugares.
- **Pipeline:** SVGs limpos com viewBox 24/32/64, traço uniforme ~2 px em 24 px, sem texto incorporado, padding óptico; export/import SVG 2× quando necessário, transparência, cache de Texture2D. Testar 24/32/64 em fundo claro e escuro, modo alto contraste e escala. Para miniaturas, capturar prop 3D em ângulo consistente com luz neutra e fundo transparente (128/256 px, PNG); comparar com item em gaveta, não inventar miniatura incompatível. Usar `res://assets/ui/icons/` e manifest sem inflar atlas com milhares de símbolos. Fonte e licença de cada arquivo em ASSET_CREDITS.md, sem carregar bibliotecas inteiras.

**ChatGPT Image, opcional:** gerar somente concept board original e isolado, não copiar layouts/icones proprietários, não pedir texto operacional dentro da imagem nem usar render gerado como evidência de jogo. Se ferramenta indisponível, vetor manual é a melhor opção para pictogramas. Prompt reutilizável: “Prancha de direção de arte original para survival horror canadense 2003: 16 pictogramas monocromáticos de arquivo e sobrevivência, silhuetas inequívocas, mesma espessura, espaçamento e grid, fundo transparente, sem texto e sem logotipos; lanterna, maleta médica, bandagem enrolada, fusível, chave antiga, rádio portátil, evidência, mapa, pasta, olho, cadeado, alerta, fôlego, vida, som, brilho. Estética tática sóbria, editorial, legibilidade a 24 px; nenhuma cópia de assets de videogame.” Redesenhar cada ícone como SVG vetorial para implementação. Não foi realizada geração de imagem nessa pesquisa; nenhum pack incorporado.

## 5. Configurações: efeito real, persistência e prévia

| Aba | Opções essenciais para fase | Comportamento e aceite |
|---|---|---|
| Vídeo | Brilho/calibração 3 símbolos, resolução, janela/tela cheia, preset leve/normal, escala de render interna, sombras econômicas, VSync/limite FPS se suportado | Preview de scene real (escuro/quase visível/visível); ajustar exposição/ajuste de brilho compatível com GL, não cobrir tudo de branco, preservar UI. Alteração disruptiva de resolução precisa confirmação e reversão temporizada; hardware real medido. |
| Áudio | Master, ambiente, diálogos, efeitos, UI; legendas desde início | Sliders ligados a buses do Godot; redução de fundo durante fala, não silenciar pista necessária sem texto; volume 0 realmente silencioso. |
| Controles | Sensibilidade horizontal/vertical, inversão Y, mira/andar agachado manter/alternar, remapeamento de ações existentes, controle se suportado | Visualizar binding atual, detectar conflito, cancelar, reset, nenhum binding UI essencial removido; reabrir/morrer não restaura defaults indevidamente. |
| Interface | HUD contextual padrão/Completo/Reduzido, escala 100–150%, opacidade/contraste, mapa e objetivo separados, legenda de botões, mira/feedback, duração de dicas | Preview ao ajustar, aplicar imediatamente, menus/diário legíveis independentemente do modo HUD. Não ocultar instruções críticas de modo irreversível. |
| Acessibilidade | Legendas tamanho/fundo/identificador, pictograma+texto, pistas sonoras visuais, alto contraste UI, reduzir tremor/pulsação e movimento de menu, assistência de navegação/dicas sob demanda | Sem informações essenciais apenas por som/cor; impedir flashing forte, fornecer pausa/voltar, alternativa a pressionar e segurar. Assistência não entrega a solução automaticamente; distinguir futuro trabalho (TTS completo, etc.) do que foi testado. |
| Idioma | Português (Brasil) / English, mudar a qualquer momento, sinopse e textos localizados, confirmar | Chaves de tradução para menus, HUD, itens, dicas, documentos; não traduzir placa física inglesa no mundo; testar acentos, tamanho e fallback. |

Sugestão técnica em Godot 4.8: preferências independentes dos saves de missão em `user://settings.cfg` via ConfigFile versionado, migrando preferências existentes de `hud.cfg` sem apagar. Defaults, validação de faixas, aplicar/restaurar antes da cena; persistir após mudanças confirmadas; falha de arquivo não bloqueia início. Para brilho, [Environment](https://docs.godotengine.org/en/4.8/classes/class_environment.html) e renderer GL Compatibility: testar exposição/ajuste visual de uma cena antes de confirmar efeito; não mudar a luz funcional do puzzle nem alterar a arte para compensar. Preferir Theme e Control containers, anchors, focus neighbors, `grab_focus` e `ui_*`; não consumir input do gameplay em modal e não permitir ações do personagem enquanto menu está aberto. Usar [localização CSV](https://docs.godotengine.org/en/4.8/tutorials/i18n/localization_using_spreadsheets.html); [SVG importado](https://docs.godotengine.org/en/4.8/tutorials/assets_pipeline/importing_images.html) é rasterizado na importação, dimensionar corretamente. Não reconstruir UI inteira em _process; sinais e cache para atualizar somente dados alterados.

## 6. HUD e tutorial ambiental como parte da fase, não caixa de texto infinita

| Evento | Exibição/ícone | Saída e persistência |
|---|---|---|
| Entrada e primeira movimentação | Marco visual/luz da recepção, parceiro indica entrada; dica curta só quando necessário | Após ação real, ocultar; consultar “Controles” depois. |
| Porta, gaveta, conversa | Glyph da ação real, verbo "Abrir", "Examinar", "Conversar" junto ao alvo; não revelar conteúdo inacessível | Some ao sair do alcance/obstrução; feedback se bloqueado. |
| Primeira evidência | Som leve e pequeno selo de documento; diário tem aba ativa | Some em segundos, permanece no diário, sem solução pré-exibida. |
| Primeira pista/mecânica de puzzle | Informação no local, ficha/objeto e contraste de luz; prompt apenas ao aproximar; dica alternativa voluntária | Dossiê registra fontes, tentativa falha não pune permanentemente; não resolver pelo jogador. |
| Mira/recarregar | Silhueta e munição em canto, retículo somente ao mirar, glyph conforme ação | Fade após sair da mira; munição baixa legível e disponível no inventário. |
| Dano/percepção | Vida/alerta e sinal de direção opcional, não só vermelho ou som | Persistir enquanto crítico; modo sem pulsação. |
| Fôlego/cura | Barra discreta durante esforço ou vida baixa, ícone coerente e quantidade de item | Ocultar ao normalizar; consultar inventário. |
| Mudanças de objetivo | Texto curto, ícone e objetivo novo; mapa físico/diário sob demanda | Some, registro persiste. Modo completo pode manter indicadores. |
| Extração | Sinalização física e prompt só quando interagir, relatório após escolha | Capturar exterior limpo sem relatório; relatório não encobre conclusão antes de interação. |

Evitar “mina de caixas”: apenas informações úteis em cada contexto, hierarquia com prioridades perigo > prompt > estado > objetivo > mensagem informativa; legendas mantêm região própria, não colidem com armas ou interação. Ensino inteiramente por ações, ambiente, feedback e conversa, com ajuda opcional.

## 7. Ordem executável e validação

- **Primeiro lote P6a:** construir Theme/estilos e 12–20 SVGs de maior impacto (HUD, menus, item, input), integrados nas telas existentes; antes/depois 720p. Tratar a duplicação do ícone medkit/bandagem e foco do inventário. Preservar contratos da UI e testes de save.
- **P6b:** fluxo Novo/Continuar/Carregar/Pausa/Morte/Créditos, configurações em abas, persistência/migração, foco e preview. Continuar a tarefa A/B antes de desviar para refazer tudo. P1/P2 não param.
- **P6c:** tutorial ambiental, mapa/diário/inventário e relatório com identidade consistente; legendas e localização; completar atlas, miniaturas de todos os itens reais, acessibilidade e refinamento.
- **Aceite visual:** 720p e 1080p real, zoom 100/125/150%, PT/EN, vista escura/clara, normal/alto contraste; galeria real menu inicial, novo jogo, carregar sem/com save, brilho, HUD, controles, pausa, combate e diário, morte e relatório. Sem texto cortado, placeholders, quadrado genérico, foco perdido, conteúdo revelado antes de pistas. Comparação por prints no mesmo enquadramento.
- **Aceite funcional:** inicialização limpa, idioma/brilho persistidos, salvar, carregar v1 e novo, save corrompido, cancelar perda, iniciar nova operação sem apagar checkpoint, abrir/fechar modal sem ação do personagem, teclado e controle/joystick onde implementado, remapeamento e respawn, atraso e cancel de paginação, configuração inválida, retorno ao menu e completar quatro rotas. Testar primeiro usuário sem orientação externa. Graves P0 corrigidos antes de propagar nova UI.
- **Aceite desempenho:** registrar resolução interna, FPS/frame mediana/p95, memória e draw calls em menu, abertura de inventário e jogo no hardware disponível; sem cenário renderizado continuamente só para fundo; sem promessa de FPS de console. Validação física i3/HD630/4 GB permanece pendente. Registrar em matriz, histórico do agente e handoff com SHA, licenças e provas.

## 8. Referências primárias e o que aproveitar (sem copiar)

- [Capcom – menu de Resident Evil 4](https://game.capcom.com/manual/re4/en/ps5/page/1/1): separar continuar, carregar, novo jogo, opções; [manual de saves](https://game.capcom.com/manual/re4/en/steam/page/1/3): cards com área, objetivo e metadados, estados distintos; [acessibilidade](https://game.capcom.com/manual/re4/en/steam/page/12/1): opções agrupadas e assistência visual.
- [Naughty Dog/PlayStation – acessibilidade The Last of Us Part II](https://www.playstation.com/en-us/games/the-last-of-us-part-ii/accessibility/): HUD escalável, contraste, legendas, pistas alternativas, conforto visual e controle. Implementar subconjunto que nossa fase consegue realmente validar.
- [Xbox XAG 102 contraste](https://learn.microsoft.com/en-us/xbox/accessibility/xbox-accessibility-guidelines/102) e [112 navegação](https://learn.microsoft.com/en-us/xbox/accessibility/xbox-accessibility-guidelines/112): leitura, foco visível, retorno consistente e navegação por teclado/controle; usar como orientação e não anunciar certificação.
- [Godot navegação e foco 4.8](https://docs.godotengine.org/en/4.8/tutorials/ui/gui_navigation.html), [Theme](https://docs.godotengine.org/en/4.8/tutorials/ui/gui_skinning.html), [localização](https://docs.godotengine.org/en/4.8/tutorials/i18n/internationalizing_games.html), [imagens importadas](https://docs.godotengine.org/en/4.8/tutorials/assets_pipeline/importing_images.html): documentação de implementação.
- [Lucide](https://lucide.dev/license), [Kenney](https://kenney-assets.itch.io/input-prompts), [Game-icons](https://game-icons.net/about.html), [Barlow](https://github.com/jpt/barlow): fontes candidatas pesquisadas; selecionar subset e registrar versão, licença e autoria; não afirmar download/integração realizados.

**Estado da entrega:** auditoria estática e pesquisa de fontes primárias; proposta detalhada ligada ao agente. Sem modificação de menus/código, downloads, geração de imagem, runtime ou aprovação visual. A produção deve validar cada etapa.


## 9. Revisão visual solicitada por Pablo (28/12, 22h28–22h30 BRT)

Pablo gostou da direção inicial, mas apontou **dois problemas ao mesmo tempo**: a apresentação do menu de começo de jogo precisa de acabamento e alternância de telas comparáveis aos jogos Resident Evil, e os símbolos devem ser imediatamente legíveis. Saúde parecia uma fumaça, alerta de infectado era estranho e a pistola não era reconhecível o suficiente. A segunda versão foi apresentada como seis protótipos visuais não funcionais, baseada em capturas reais do mapa da Cabana 07 (checkpoint c920302), não em arte ilustrada substituindo a cena. Não houve aprovação final da V2 nem alteração de código.

**Direção de interface V2 (prioridade de refinamento P6):**

- Abertura cinematográfica separada do menu principal: logotipo próprio e convite para iniciar; fundo 3D Pinewood visto de uma câmera fixa, com névoa, iluminação e gradação da própria fase. Permitir uma captura 3D estática/otimizada como fallback para o i3/4 GB.
- Menu principal: Continuar, Novo jogo, Carregar jogo, Configurações, Créditos, Sair. Tipografia limpa em branco/cinza, indicação de foco com faixa translúcida discreta, transição entre telas, descrição pequena embaixo, input correto de teclado/controle. Não transformar o menu em painel ou cartaz.
- Novo jogo: página distinta de seleção de dificuldade com descrição curta de cada experiência; exemplos Assistido, Padrão, Sobrevivência são propostas, não modos implementados. Confirmar somente opções que realmente alteram o jogo. Separar o resumo de história e tutorial contextual. Não sobrescrever save existente sem confirmação.
- Carregar jogo: menu lateral e lista de slots com miniatura da área real, localização/objetivo, data, duração, automático/manual, slot vazio/indisponível. Dados das maquetes eram fictícios; usar metadados reais e preservar migração v1. Foco navega entre lista e menu sem controlar o personagem.
- HUD: cruz simples e barra de vida legível; sinal vermelho de exclamação circular para detecção, olho para percepção/suspeita, triângulo para perigo. Distinguir percepção de detecção por forma e texto, não só cor. Retículo apenas em mira, evitar ícones gigantes ou alerta permanente fora de contexto.
- Pistola: silhueta reconhecível em perfil (não usar o desenho improvisado anterior). Candidate [Pistol gun de John Colburn, Game-icons.net](https://game-icons.net/1x1/john-colburn/pistol-gun.html), CC BY 3.0; original pesquisado para maquete, atribuir se integrado, ou gerar silhueta ortográfica do próprio modelo 3D aprovado, solução preferencial. Ícones de kit/bandagem/fusível são distintos; bandagem representa rolo, não comprimido. Miniaturas de inventário provenientes dos modelos reais, não ícones genéricos.
- Testar todos os símbolos no tamanho final (24–32 px), em fundo claro/escuro e contraste ampliado; jogador novo deve identificar saúde, arma, munição, detecção e interações sem depender de rótulo. Gerar screenshots de validação durante jogo, não apenas mockups. Mostrar versão para aprovação visual antes de substituir o conjunto completo.
- Referência visual e fluxo: [manual oficial RE4](https://game.capcom.com/manual/re4/en/ps5/page/1/1), [manual oficial Village em PT-BR](https://game.capcom.com/manual/village/pt-br/ps5/page/1/1), ambos com menus que deixam o cenário criar atmosfera. Não copiar logos, marca, texturas ou imagens do jogo comercial.

A revisão detalha os requisitos já existentes de P6; não interrompe o checkpoint de produção A/B, prioridade P0, nem a remodelagem P1/P2. 
