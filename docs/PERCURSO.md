# Da chegada à extração

Godot 4.8, Main, física a 30 quadros fixos. O roteiro move a policial com ações de entrada e orienta o pivô por coordenadas, sem teleporte, invulnerabilidade ou remoção de IA. Chama interações diretamente a até 3,2 m no plano e seleciona respostas por código. Não comprova seleção por cursor, linha de visão, furtividade integral ou duração humana.

Execute com `godot --headless --fixed-fps 30 --script tests/percurso.gd` e repita com `-- alternativo`. Ambas as rotas chegaram ao relatório com seis documentos e 48 de vida. A primeira gastou o kit no resgate. A segunda acionou o rádio, deixou o paciente, conservou o kit e errou a ordem do gerador antes de corrigir. Ambas consumiram o fusível.

Também executei a primeira em GL Compatibility via Mesa llvmpipe com `godot --audio-driver Dummy --fixed-fps 30 --resolution 960x540 --script tests/percurso.gd -- docs/evidencias/percurso/`. Renderização suspensa entre capturas. A parede cobre parte da visão na Cabana 07 e há texto grande sobre o cenário. Revisar câmera e sinalização de perto.

| Recepção | Cabana 07 | Depósito |
|---|---|---|
| ![](evidencias/percurso/entrada.png) | ![](evidencias/percurso/cabana.png) | ![](evidencias/percurso/deposito.png) |
| Enfermaria | Gerador | Extração |
| ![](evidencias/percurso/enfermaria.png) | ![](evidencias/percurso/gerador.png) | ![](evidencias/percurso/extracao.png) |

## Revisão do D-02
A folha aberta ficava fora da máscara física da câmera. Agora uma forma na camada 5 acompanha a dobradiça sem travar a passagem. A câmera limita o deslocamento lateral da lente quando há um obstáculo. O seletor também verifica o segmento entre a policial e o alvo nas camadas 1 e 5. O indicador do mundo ficou menor.

![Depois, mesma aproximação](evidencias/percurso/cabana-livre.png)

Em tests/percurso.gd o D-02 é a exceção à chamada direta. Um anteparo temporário bloqueia a seleção e, após sua retirada, a ação de E abre o leitor. O teste também verifica se a folha cruza a linha entre lente e documento. As duas rotas chegaram ao fim com seis documentos. Outros ângulos e a seleção de cada item da fase continuam em revisão.
