# P1 • Ensaio de proporção e flexão

[Origem Microsoft Rocketbox](https://github.com/microsoft/Microsoft-Rocketbox/tree/0943055db6ec570bcef9f2c8b41c9e5467c808f9/Assets/Avatars/Professions/Security_Female_01), [MIT](LICENSE.md). FBX sem facial e oito mapas de cor e normal conferidos contra os objetos Git da revisão. O modelo derivado está nesta pasta ignorada pelo importador, fora do elenco. A cena Main continua com o mesmo controlador.

| Vista | Produção | Piloto parado | Flexão |
|---|---|---|---|
| Frontal | [base](base-frente.jpg) | [parado](repouso-frente.jpg) | [braços](flexao-frente.jpg) |
| Lateral | [base](base-perfil.jpg) | [parado](repouso-perfil.jpg) | [braços](flexao-perfil.jpg) |
| Próxima | [base](base-rosto.jpg) | [parado](repouso-rosto.jpg) | [braços](flexao-rosto.jpg) |
| Ombro | [base](base-tps.jpg) | [parado](repouso-tps.jpg) | [braços](flexao-tps.jpg) |

O rosto tem olhos menores e maxilar mais definido. O contraluz esconde a jaqueta, o boné cobre a testa e SECURITY identifica outra função. [Primeiro ensaio](maos.jpg) com mãos sobrepostas. O segundo separa os punhos, mas a extensão dos dedos e o alinhamento com equipamento continuam pendentes. Ensaio estático no início da missão com duas amostras da animação de 1,37 s, 80 ossos importados. Sem validação de marcha, IK, interação, colisão ou desempenho. Não aprovado.

## Reprodução

Copiar piloto.glb a uma pasta temporária, por exemplo /tmp/ensaio. O teste grava JPEGs nessa pasta. Para reconstruir, colocar o FBX de Export e os TGAs de Textures listados em SHA256SUMS juntos na pasta e executar primeiro a linha Blender.

```
blender -b -t 2 -P tools/personagem/piloto_rocketbox.py -- /tmp/ensaio
godot --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/piloto_rocketbox.gd -- /tmp/ensaio
```

## Segundo ensaio • uniforme e movimento
[Comparação de poses](ual/poses.jpg) com a base à esquerda e o piloto à direita, em repouso, marcha, corrida e agachamento. [Sequência TPS](ual/trajeto.jpg) em Main, com entradas reais simuladas a cada passo físico. São capturas espaçadas, sem áudio. [Log gráfico](ual/grafico.txt) e [headless](ual/headless.txt).

O piloto usa a UV da jaqueta para tecido marinho e identificações policiais. Os movimentos UAL de Quaternius foram transferidos por rotação global e alinhamento de segmentos, com altura ajustada pelo vértice mais baixo a cada quadro no Blender. A corrida preserva fase aérea. A menor altura de marcador de pé/dedo durante a marcha passou de −10,5 mm a +1,2 mm nas 24 amostras. O marcador é uma articulação. A sola ainda exige avaliação em declives. Houve transição de 140 ms, mãos abertas e breves poses intermediárias, inclusive caminhada durante a parada. A pausa de captura reduz a distância percorrida na execução gráfica. Sem validação de deslizamento horizontal, IK, mira ou de equipamento. O piloto continua separado da produção.

Usar a mesma pasta de fontes do primeiro teste. Para apenas executar o teste, copiar ual/patrulha.glb para /tmp/ensaio. Executar da raiz.

```
blender -b -t 2 -P tools/personagem/ual_rocketbox.py -- /tmp/ensaio
godot --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/locomocao.gd -- /tmp/ensaio
```
