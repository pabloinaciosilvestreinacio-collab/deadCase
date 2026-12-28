# Depósito · gavetas

O primeiro E abre a gaveta e o segundo recolhe. A gaveta permanece aberta durante a partida. O item só desaparece quando o inventário confirma a coleta. O reinício normal recarrega a cena. Não há persistência em disco.

| Fechada | Aberta | Após coleta |
| --- | --- | --- |
| ![Fechada](evidencias/deposito/fechada.png) | ![Aberta](evidencias/deposito/pistol.png) | ![Vazia](evidencias/deposito/vazia.png) |

| Kit | Atadura | Fusível | Munição |
| --- | --- | --- | --- |
| ![Kit](evidencias/deposito/medkit.png) | ![Gaze](evidencias/deposito/bandage.png) | ![Fusível](evidencias/deposito/fuse.png) | ![Caixa](evidencias/deposito/ammo_9mm.png) |

Em Main, tests/gavetas.gd posiciona a policial diante de cada compartimento, usa a ação de interação real e verifica seleção, curso de abertura, visibilidade, animação, permanência após coleta e recusa com inventário cheio. Zero falhas no modo headless e gráfico. A câmera de inspeção mostra o conteúdo. Falta revisar contato exato da mão, acesso em ângulo e aparência da arma provisória.

`godot --audio-driver Dummy --fixed-fps 30 --resolution 960x540 --script tests/gavetas.gd -- /tmp/deposito-`
