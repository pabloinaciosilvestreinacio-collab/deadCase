# Planos

Um plano é um Markdown curto: objetivo, passos, critério de conclusão e dono. O modelo está em [`_modelo.md`](_modelo.md).

## Ciclo de vida

1. **Em desenvolvimento — `docs/em-desenvolvimento/`**: ideia, rascunho de plano, pesquisa ou artefato em elaboração. Ainda não é compromisso de execução.
2. **Em execução — `em-execucao/`**: plano aprovado, com dono e critério de conclusão, sendo executado agora.
3. **Executado — `executados/`**: plano concluído ou cancelado. A seção **Resultado** é preenchida com data, entrega, links/commits e, se for o caso, o motivo do cancelamento.

Ao promover um plano, **mova o arquivo** entre as pastas e atualize o campo `Status`. Não mantenha cópias em duas pastas.

## Convenções

- Nome do arquivo: `AAAA-MM-DD-titulo-curto.md` (a data é a de criação do plano).
- Um plano por arquivo; se ficar grande, divida em planos menores.
- Dono: agente de longo prazo, orquestrador ou humano responsável por manter o plano atualizado.
- Artefatos de apoio em elaboração ficam em `docs/em-desenvolvimento/` e são linkados no plano.
- Se uma ideia arquivada voltar, crie um novo plano e linke o antigo em vez de reabri-lo.
- Aprendizados duráveis vão para o `MEMORIAS.md` do agente responsável, não só para o plano.
