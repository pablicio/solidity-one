# Solidity One, 22-o-lote-que-a-nair-le
piloto --timestamp 1796644800
export ARMAZEM=$EZEQUIEL
c forge script script/Implanta.s.sol --rpc-url piloto --broadcast --unlocked --sender $COOPERATIVA
R=$(jq -r '.transactions[0].contractAddress' broadcast/Implanta.s.sol/31337/run-latest.json)
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 458 310 "tipo 3" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 463 280 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "retificar(uint32,uint32,string)" 458 290 "balanca aferida" --unlocked --from $COOPERATIVA
c cast send $R "confirmar(uint32,uint32,string)" 463 300 "tipo 2" --unlocked --from $EZEQUIEL
c cast call $R "recibo(uint32)((uint8,uint32,uint48,address,string))" 452 --json
c cat scripts/relatorio.sh
c sh scripts/relatorio.sh $R
c sh scripts/pagamentos.sh $R "ReciboGravado(uint32 indexed,uint32,string,address indexed)"
c sh -c "cast logs --from-block 0 --address $R --json | jq length"
c sh -c "cast logs --from-block 0 --address $R --json | jq -r '.[].topics[0]' | sort | uniq -c"
