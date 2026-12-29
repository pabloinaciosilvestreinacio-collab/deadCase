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
