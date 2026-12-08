# Solidity One

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/solidity-one"><img src="docs/covers/solidity-one.png" alt="Capa Solidity One" width="280"></a>
</p>


Na Cooperativa Cerrado Alto, em Patos de Minas, um recibo de lote de café. A segunda confirmação devolve o que já foi gravado. Foundry na bancada: forge, cast, anvil. Sem token.

<p align="center">
  <a href="https://www.pensarbem.com.br/solidity-one"><img src="https://img.shields.io/badge/Prévia-Pensar_Bem-009739?style=for-the-badge" alt="Prévia e compra"></a>
</p>


## Arquitetura


```mermaid
flowchart LR
  LOTE[Lote] --> REC[Recibo]
  REC --> CONF[Confirmação]
  CONF --> CHAIN[Cadeia]
```


## Rodar

O livro está em pensarbem.com.br. Aqui é o laboratório: o código da página, na ordem dos capítulos. Entre em `pt`, monte a imagem e abra um terminal.

```bash
cd pt
docker build -t livro .
docker run --rm -it -v "${PWD}:/projeto" livro bash
```

No PowerShell o volume fica `"${PWD}:/projeto"`. Quando tem `projeto-final/` (ou `projeto/`), é o sistema no último capítulo.


O código em português está em [`pt/`](pt/). `capitulos/` acompanha o livro; `projeto-final/`, quando existe, é o sistema no último capítulo.


## Com quem este livro conversa

- **[JavaScript One](../javascript-one/)** — o cliente que lê o recibo no piloto
- **[Docker One](../docker-one/)** — a imagem Foundry 1.8.6 desta bancada


## Licença

O código é MIT (Thiago Nogueira / Editora Pensar Bem). O texto, as capas e as artes dos livros são da editora.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [catálogo de tecnologia](https://www.pensarbem.com.br/tecnologia)
