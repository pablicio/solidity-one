# Capítulos — Solidity One

Uma pasta por capítulo, com a pasta `cerrado` no estado do fim daquele
capítulo, as variantes que o texto mostra (`erros/` para o que o
compilador ou o contrato recusa, `outros/` para versões que rodam e
mostram um defeito ou um passo intermediário), um `roda.sh` com os
comandos na ordem do texto e a `saida.txt` que eles produziram.

Tudo roda no contêiner `solidity-one-lab` (`tools/Dockerfile`: Foundry
1.8.6, solc 0.7.6, 0.8.38 e 0.8.39, usuária `clara`):

```bash
cd books/solidity-one/tools
docker build -t solidity-one-lab .
docker run --rm --add-host piloto:127.0.0.1 -v "$PWD:/livro" \
    solidity-one-lab sh /livro/roda_capitulo.sh 11-a-segunda-confirmacao
```

O `roda_capitulo.sh` copia a `cerrado` do capítulo para
`/home/clara/cerrado` (e o `tools/piloto` para `/home/clara/piloto`),
instala a forge-std v1.17.0 guardada na imagem, define as quatro contas
do ensaio (`$COOPERATIVA`, `$EZEQUIEL`, `$RIBEIRA`, `$JONAS`) e oferece:

- `c comando` — mostra o comando, roda e anota o código de saída;
- `variante arquivo erros/x.sol comando` — troca o arquivo durante o
  comando e devolve o original;
- `piloto --timestamp N` — sobe o `anvil` como a cadeia do piloto, com o
  relógio na manhã da cena (9h de Brasília).

O `--add-host piloto:127.0.0.1` faz o endereço `http://piloto:8545`
funcionar dentro do contêiner, como no compose da bancada do livro.

O capítulo 02 é diferente: `02-o-que-vamos-construir/sala` tem a
bancada do leitor (Dockerfile, compose.yaml, contas.env) e foi testado
com `docker compose` no próprio host. O Dockerfile com o 0.8.39 está em
`21-o-compilador-de-19-de-novembro/outros/Dockerfile`.

O que muda de uma execução para outra, e foi conferido contra a
`saida.txt` de cada capítulo: tempos de compilação, horários dos blocos
(alguns segundos depois do `--timestamp`), hashes de bloco e de
transação, a semente do fuzz. Endereços de contrato, gás, seletores e
mensagens de erro não mudam.

Os capítulos 00 e 01 não têm programa. `09-evento/extra.sh` confere o
filtro vazio de tópico do `cast logs` usado num exercício.
