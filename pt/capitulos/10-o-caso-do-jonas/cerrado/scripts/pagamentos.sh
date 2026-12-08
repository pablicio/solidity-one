#!/bin/sh
# A regra da Ribeira, simulada: um pagamento por aviso.
#   scripts/pagamentos.sh <contrato> "<evento>"
set -eu
cast logs --from-block 0 --address "$1" "$2" --json |
  jq -r '.[] | .topics[1] + " " + .blockNumber' |
  while read -r lote bloco; do
    echo "pagar lote $(cast to-dec "$lote")" \
      "(bloco $(cast to-dec "$bloco"))"
  done
