> Atualização em 1f5d2ea. O piloto agora conserva o rig nas ações. Ver ../acoes para a prova posterior.

# Piloto jogável • P1

Na raiz, executar Godot 4.8 com perfil de teste separado para proteger o save pessoal. No Linux:

```
XDG_DATA_HOME=/tmp/deadcase-piloto godot --script tests/patrulha_jogavel.gd
```

Selecionar nova operação. Movimento, câmera, inventário, disparo e colisões permanecem no Player da Main. O piloto acompanha as animações de locomoção e a mira por modificador no esqueleto. Para esquiva, interação, reação, corpo a corpo e morte, a versão de ensaio volta temporariamente à malha original. O jogo padrão não carrega o piloto. [Modelo e licença](../README.md).

[Comparação](comparacao.jpg) da base acima e piloto abaixo. Caminhada, corrida, agachamento, mira TPS, mão de apoio, perfil oposto e repouso. [Antes da flexão](antes.jpg) e [segunda revisão](piloto114.jpg). Para repetir, criar uma pasta de saída e passar --fixed-fps 30 --resolution 1280x720 --script tests/patrulha_jogavel.gd -- /tmp/joga qa e depois acrescentar base. O ensaio automatizado atribui a arma para isolar a mira. Não mede sua aquisição.

[Godot gráfico](piloto.txt) com 32 pares de amostras consecutivas do dedo do pé a menos de 4 cm do piso durante o trecho inicial. Deslocamento horizontal médio por par de 102 para 91 mm aplicando a correção na mesma pose. Ainda há deslizamento relevante. A distância medida da origem do acessório à palma não garante contato de todos os dedos. A mão de apoio, a direção vertical da mira, o boné de segurança e o equipamento de cintura ainda precisam de revisão. Sem aprovação ou substituição.

P0 em 2b27562. Quatro [logs após correção do visor](posvisor) conferidos sem erros. GODOT=/caminho/godot bash tests/rotas.sh repete os percursos, checkpoint e regressões de energia em perfil temporário e falha também em erro de script com código de saída zero.
