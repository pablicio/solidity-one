#!/bin/sh
# O relatório da Dona Nair: um lote por linha, tirado dos
# avisos e conferido no estado do contrato.
#   scripts/relatorio.sh <contrato>
set -eu
R=$1
GRAV="ReciboGravado(uint32 indexed,uint32,string,"
GRAV="${GRAV}address indexed)"
REP="ConfirmacaoRepetida(uint32 indexed,address indexed)"
RET="ReciboRetificado(uint32 indexed,uint32,uint32,string)"
SIG="recibo(uint32)((uint8,uint32,uint48,address,string))"

avisos() { # evento, lote: os avisos daquele lote, em JSON
  cast logs --from-block 0 --address "$R" "$1" "$2" --json
}

echo "RECIBOS DE LOTE - COOPERATIVA CERRADO ALTO"
echo "contrato $R, bloco $(cast block-number)"
echo
printf '%-5s %5s  %-7s %-17s %s\n' \
  lote sacas classe "gravado (Brasil)" situacao
n=0
for t in $(cast logs --from-block 0 --address "$R" "$GRAV" \
             --json | jq -r '.[].topics[1]'); do
  lote=$(cast to-dec "$t")
  rec=$(cast call "$R" "$SIG" "$lote" --json | jq -c '.[0]')
  estado=$(echo "$rec" | jq '.[0]')
  sacas=$(echo "$rec" | jq '.[1]')
  quando=$(echo "$rec" | jq '.[2]')
  classe=$(echo "$rec" | jq -r '.[4]')
  brasil=$((quando - 10800))
  data=$(date -u -d "@$brasil" "+%d/%m/%Y %H:%M")
  rep=$(avisos "$REP" "$lote" | jq length)
  sit="gravado"
  if [ "$estado" = 2 ]; then
    antes=$(avisos "$RET" "$lote" | jq -r '.[0].data' |
      xargs cast decode-event --sig "$RET" | head -1)
    sit="retificado, eram $antes"
  fi
  [ "$rep" -gt 0 ] && sit="$sit; ${rep}x repetido"
  printf '%-5s %5s  %-7s %-17s %s\n' \
    "$lote" "$sacas" "$classe" "$data" "$sit"
  n=$((n + 1))
done
echo
total=$(cast call "$R" "totalGravados()(uint32)")
echo "lotes no relatorio: $n; recibos no contrato: $total"
[ "$n" = "$total" ] && echo "confere" || echo "NAO CONFERE"
