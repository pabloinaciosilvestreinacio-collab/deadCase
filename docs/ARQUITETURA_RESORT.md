# Pinewood · primeira passagem de arquitetura

A Bíblia e as descrições do usuário guiaram a silhueta e o contraste. As imagens da Library não ficaram disponíveis. Câmeras de inspeção em Main com luz e névoa da fase. O teste de captura reposiciona apenas a câmera.

| Setor | Exterior | Interior |
| --- | --- | --- |
| Recepção | ![Recepção](evidencias/arquitetura/recepcao-exterior.png) | ![Balcão](evidencias/arquitetura/recepcao-interior.png) |
| Cabana 07 | ![Cabana](evidencias/arquitetura/cabana-exterior.png) | ![Quarto](evidencias/arquitetura/cabana-interior.png) |
| Enfermaria | ![Enfermaria](evidencias/arquitetura/enfermaria-exterior.png) | ![Leitos](evidencias/arquitetura/enfermaria-interior.png) |
| Gerador | ![Casa de máquinas](evidencias/arquitetura/gerador-exterior.png) | ![Painel](evidencias/arquitetura/gerador-interior.png) |

A recepção passou a ter cobertura triangular, frente de vidro, sacada, vigas e varanda com escada. A sacada é visual e o pavimento superior não é acessível. A entrada possui colisão inclinada para atravessar os degraus. O térreo manteve porta, balcão, itens e funcionário. Os outros três edifícios têm troncos, tesouras, coberturas de alturas distintas e sinais funcionais. As janelas laterais continuam decorativas. A revisão dos caixilhos, do mobiliário provisório, da orientação do funcionário e da densidade de objetos segue aberta.

O teste de entrada saiu de z=29 por movimento normal, chegou à altura de 0,226 m na escada, acionou a porta e terminou em z=18,94 no interior. Integração gráfica com 31 verificações sem falhas em GL Compatibility e Mesa por software. Não houve percurso manual completo. A execução headless com taxa fixa também completou as verificações e indicou duas instâncias ObjectDB remanescentes ao encerrar.

```sh
python tools/ambiente/gerar_fachadas.py
godot --headless --import
godot --headless --fixed-fps 60 --script tests/entrada.gd
godot --audio-driver Dummy --resolution 960x540 --script tests/arquitetura.gd -- /tmp/resort-
```

## Retorno da energia

| Reserva | Rede após o painel |
| --- | --- |
| ![Reserva](evidencias/arquitetura/reserva.png) | ![Rede](evidencias/arquitetura/rede.png) |

O sinal existente do gerador controla nove luzes locais e a emissão das luminárias. O teste verifica sequência incorreta, sequência correta, transição e reinício. O painel passou de 0,74 a 3,20 de energia. A névoa convencional de Main foi preservada conforme a [matriz de renderizadores Godot](https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html).

`godot --audio-driver Dummy --fixed-fps 30 --resolution 960x540 --script tests/energia.gd -- /tmp/energia-` na nuvem, GL Compatibility e llvmpipe. Após três quadros de aquecimento por condição, oito intervalos de quadro deram médias de 185,625 ms em reserva e 200,875 ms em rede. Foram 205 chamadas de desenho em ambos. A amostra curta em software não isola o custo da luz nem mede o PC alvo. As oito imagens anteriores registram a fase de construção antes da transição.

## Orientação e margem

![Chegada e minimapa](evidencias/arquitetura/chegada.png)
![Placas suspensas](evidencias/arquitetura/placas.png)
![Cais na margem](evidencias/arquitetura/cais.png)

Sete postes originais com escora, travessa e pranchas suspensas. Placas em inglês, interface em português. A posição de chegada permite ler as duas indicações da recepção. O minimapa usa o centro real do lago e a posição do ponto de extração, mostra documentos coletados e destaca setores visitados. O teste de cais começa na margem leste, percorre o acesso com movimento do jogador, verifica altura e descoberta e reinicia o estado. As coordenadas alcançadas foram x −34,03, y 0,205 e z 14 em ambos os modos. Não valida a rota desde a recepção. O teste está em tests/trilhas.gd.

Pendências incluem validar todas as bifurcações pelo percurso, modelar corredor e cabanas secundárias, integrar curvas reais de terreno e validar bloqueios quando existirem portas trancadas. A indicação do mapa é esquemática.
