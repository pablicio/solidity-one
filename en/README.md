# Solidity One

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-6b7280?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="README.md"><img src="https://img.shields.io/badge/EN-English-1D4ED8?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/solidity-one"><img src="../docs/covers/solidity-one.png" alt="Capa Solidity One" width="280"></a>
</p>


At Cooperativa Cerrado Alto in Patos de Minas, a coffee-lot receipt. A second confirmation returns what was already stored. Foundry on the bench: forge, cast, anvil. No token.

<p align="center">
  <a href="https://www.pensarbem.com.br/solidity-one"><img src="https://img.shields.io/badge/Preview-Pensar_Bem-009739?style=for-the-badge" alt="Preview"></a>
</p>


## Architecture


```mermaid
flowchart LR
  LOTE[Lote] --> REC[Recibo]
  REC --> CONF[Confirmação]
  CONF --> CHAIN[Cadeia]
```


## Run this

The book is at pensarbem.com.br. This folder is the lab: code from each page, in chapter order. Open `../pt`, build the image, start a shell.

```bash
cd ../pt
docker build -t book .
docker run --rm -it -v "${PWD}:/projeto" book bash
```

In PowerShell the volume is `"${PWD}:/projeto"`. If `projeto-final/` (or `projeto/`) is there, that is the system at the last chapter.


Portuguese sources are in [`pt/`](../pt/). `capitulos/` follows the book. `projeto-final/`, if it's there, is the system at the last chapter.


## How this book connects

- **[JavaScript One](../javascript-one/)** — the client that reads the receipt on the staging chain
- **[Docker One](../docker-one/)** — the Foundry 1.8.6 image for this bench


## License

Companion code is MIT (Thiago Nogueira / Editora Pensar Bem). Book text, covers and art belong to the publisher.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [technology catalog](https://www.pensarbem.com.br/tecnologia)
