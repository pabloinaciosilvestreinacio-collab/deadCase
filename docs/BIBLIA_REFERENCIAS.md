# Bíblia de referências visual — Dead Case

> **Leitura obrigatória para todo agente antes de criar, alterar ou avaliar qualquer coisa neste repositório.** A prancha visual é a fonte final para personagens, roupa, rig, UI, iconografia, itens, documentos, cenário, iluminação, props, texturas, logo e assets procedurais.

## Arquivo

- **Original versionado:** [`docs/referencias/biblia-de-referencias.png`](referencias/biblia-de-referencias.png) — 6229 × 4193 px, ~21,7 MB, cópia idêntica do arquivo fornecido pelo humano.
- **Preview leve:** [`docs/referencias/biblia-de-referencias-preview.jpg`](referencias/biblia-de-referencias-preview.jpg) — 2560 × 1723 px, ~0,5 MB, para consulta rápida.
- **Origem:** `F:\bibliaRferencias.png`, fornecida pelo humano em 27/12/2026.
- **SHA-256 do original:** `8C38BE9E4FE456632C357371FC0EAF7C1009C170B79FC93FABA22A0CFF1C297A`
- Cópia da prancha (original + preview) em `docs/referencias/`. O `docs/.gdignore` impede o Godot de importar esses arquivos como recurso do jogo.

## Regra de uso

- **Todo agente lê este documento e abre a imagem antes de agir**, mesmo em tarefas que pareçam só de código. Ao começar uma sessão, faça isso junto com a leitura do `AGENTS.md` e do seu `HANDOFF.md`.
- Toda entrega visual — personagem, roupa, rig, animação, UI, ícone, item, documento, mapa, cenário, iluminação, textura, logo ou asset procedural — deve conferir o resultado contra a prancha e registrar no histórico/handoff que a consultou.
- **Em conflito entre texto (docs, código, descrição) e imagem, vale a imagem.** Registre a divergência no `HISTORICO.md`/`HANDOFF.md` da frente.
- Se um pedido explícito do humano contrariar a bíblia, siga o pedido e registre a decisão e o desvio no histórico da frente.
- Não edite nem substitua os arquivos de `docs/referencias/` por conta própria. Mudanças na bíblia passam pela `coordenacao` e pelo humano, com nova versão registrada neste documento.

## O que a prancha define

A prancha tem quatro blocos: **iconografia e UI**, **mood cores**, **geometria** e **Ambiencia**.

### Época

- A prancha traz a nota **"OBS: a história se passa em 2003"**.
- Tecnologia, objetos, veículos, armas, roupas, documentos e UI devem ser coerentes com 2003: sem smartphones, telas ou linguagem visual moderna.

### Iconografia e UI

- Referências de interface: grades de inventário, conjuntos de ícones de itens por categoria, roda radial de armas, tela de roupas/inventário com o personagem e descrição do item, HUD minimalista com barras de status e ícones, painéis escuros translúcidos.
- Direção: UI tática de sobrevivência, legível e discreta, alto contraste, ícones claros, sem excesso de elementos; acentos quentes (âmbar, vermelho, laranja) sobre base escura, com apoio de cores frias para status/tecnologia.
- A UI deve conversar com o logo **DEAD CASE — OPERAÇÃO CABANA 07** e com o tom realista do restante da prancha.

### Mood cores

- Imagens de apoio: corredor subterrâneo em ciano/verde-azulado, parede grafitada em verde ácido, floresta de pinheiros enevoada em cinza/chumbo, porta e sala banhadas em azul frio, tiras de paleta em azuis.
- Direção: exterior frio, úmido, noturno ou enevoado, com bastante contraste e névoa; interiores alternam luz fria (azul/ciano) com luz quente pontual (âmbar, fogueira, lâmpadas, abajures).
- Evitar cenas planas e saturadas demais; o vermelho/laranja fica reservado para perigo, fogo e foco.

### Geometria (personagens)

- Referências de proporções e estilo: humano realista/semi-realista, proporções naturais, postura tática/sobrevivente, roupas gastas e funcionais, mochilas, cintos, coldres, coletes e botas.
- Arquétipos visíveis na prancha: sobrevivente feminina com mochila; homem mais velho barbudo; homem armado com rifle de caça; sobrevivente tático de gorro, colete e rifle; horda de infectados; infectado com colete/armadura tático marcado **POLICE**; policial infectado; infectado de roupa clara de paciente/enfermaria.
- Direção: abandonar o visual "blocky"/primitivo; silhueta, proporção e vestuário contam a história; infectados preservam roupas e equipamentos do papel anterior (policial, paciente, sobrevivente etc.).

### Ambiencia

- Imagens de apoio: campo dourado com celeiro ao entardecer, casa rural de madeira com árvore, acampamento noturno na floresta com fogueira, rua estreita à noite, vista aérea de complexo rural em floresta de outono.
- Interiores com luz quente: recepção com placa **PINEWOOD ECO RESORT**, cabana, enfermaria e sala do gerador.
- Mapas e câmera: visão aérea do mapa com setores nomeados (**Entrada, Recepção, Cabana 07, Depósito, Enfermaria, Gerador, Extração**); câmera em terceira pessoa sobre o ombro; HUD com objetivo, munição e dicas de interação.
- Direção: **Dead Case** se passa no Pinewood Eco Resort, no Canadá, em 2003, com floresta de outono, isolamento rural e contraste entre a beleza natural e o horror; dia/entardecer dourado e noite fria; interiores acolhedores à primeira vista, mas decadentes.

## Como cada frente aplica a bíblia

| Frente | Uso da bíblia |
| --- | --- |
| `personagem-rigging` | Proporções humanas realistas, silhueta, vestuário e arquétipos da seção **geometria**; roupa do jogador, NPCs e infectados coerentes com 2003. |
| `godot-prototipo` | **Ambiencia** e **mood cores**: composição do mapa, outono canadense, iluminação quente interna × fria externa, névoa e materiais; menos primitivos, mais detalhe realista. |
| `ui` | **Iconografia e UI** + **mood cores**: HUD, menus, ícones, painéis e paleta; época 2003 e identidade do logo. |
| `interfaces-jogador` | **Iconografia e UI**: grades de inventário, ícones de itens, tela de descrição, diário/documentos e leitor; legibilidade e coerência com a época. |
| `assets-procedurais` | **Geometria** e **Ambiencia**: props, armas, roupas, móveis, vegetação e texturas fiéis ao estilo e à paleta; nada de modelos deslocados da prancha. |
| `correcao-bugs` | Ao corrigir algo visível ou de comportamento, verificar se o resultado não contraria a bíblia (ex.: UI com estética moderna, personagem fora de proporção, paleta errada). |
| `coordenacao` | Guarda a bíblia, aprova inclusão de novas referências com o humano e cobra a consulta nas integrações. |

## Checklist rápido antes de entregar

- [ ] Li `docs/BIBLIA_REFERENCIAS.md` e olhei a prancha (ou o preview) nesta sessão.
- [ ] A entrega segue a época (2003), a paleta/mood e o nível de realismo da prancha.
- [ ] Personagens, UI, itens, cenário ou assets tocam algum bloco da bíblia? O resultado foi comparado com o bloco correspondente.
- [ ] Qualquer desvio consciente ou conflito com a prancha foi registrado no `HISTORICO.md`/`HANDOFF.md` e avisado à `coordenacao`.
- [ ] Nenhum arquivo de `docs/referencias/` foi editado ou substituído.

## Governança

- Novas referências visuais (pranchas, concept arts, capturas de estilo) só entram no repositório com aprovação do humano; ficam em `docs/referencias/` e são descritas aqui.
- Quando a bíblia for atualizada, registre a mudança no `HISTORICO.md` da `coordenacao` e atualize data, origem e hash neste documento.
