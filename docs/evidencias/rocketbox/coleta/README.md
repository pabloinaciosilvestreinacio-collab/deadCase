# Main • Entrada e depósito

Godot 4.8 GL Compatibility a 1280 × 720. Criar pasta /tmp/acao07 e repetir com piloto e base. Logs [piloto](piloto.txt) e [base](base.txt).

    godot --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/patrulha_jogavel.gd -- /tmp/acao07 qa piloto
    godot --audio-driver Dummy --resolution 1280x720 --fixed-fps 30 --script tests/patrulha_jogavel.gd -- /tmp/acao07 qa base

| Ação | Personagem padrão | Piloto |
|---|---|---|
| Mira TPS | [108](base108.jpg) | [108](piloto108.jpg) |
| Recarga | [150](base150.jpg) | [150](piloto150.jpg) |
| Abertura | [216](base216.jpg) | [216](piloto216.jpg) |
| Coleta | [272](base272.jpg) | [272](piloto272.jpg) |

Teste automatizado. A arma e a munição são concedidas pelo ensaio. A recarga usa um InputEventAction. Depois do trecho de locomoção a posição é transferida para o depósito. Duas entradas de interação abrem a gaveta e recolhem o fusível. O teste verifica o inventário antes e depois. A cena padrão repete o gesto genérico e mantém a arma na mão. O piloto oculta a arma durante a interação e só troca para pickup quando a contagem de gavetas esvaziadas aumenta.

A mão fica acima do puxador. A 1,31 m da frente fechada, o deslocamento da gaveta começa além do alcance do braço. Falta coreografar aproximação, retirada e recuo com colisão. A arma desaparece sem animação de coldre. O pivô na palma mede apenas a fixação da arma. Os 85 mm residuais médios em 23 pares de amostras próximas ao solo ainda indicam escorregamento. A versão de produção permanece inalterada.
