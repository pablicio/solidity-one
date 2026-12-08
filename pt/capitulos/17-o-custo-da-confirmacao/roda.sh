# Solidity One, 17-o-custo-da-confirmacao
piloto --timestamp 1795521600
c forge test --match-contract RecibosTest --gas-report
cp src/Recibos.sol /tmp/novo.sol
cp $cap/outros/tres-slots.sol src/Recibos.sol
c forge snapshot --match-contract RecibosTest
c head -5 .gas-snapshot
cp /tmp/novo.sol src/Recibos.sol
c forge snapshot --match-contract RecibosTest --diff
c forge snapshot --match-contract RecibosTest
c forge snapshot --match-contract RecibosTest --check
c forge build --sizes
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast estimate $R "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 452 290 "tipo 3" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 458 310 "tipo 2 bebida dura e peneira 17" --unlocked --from $EZEQUIEL
c cast send $R "retificar(uint32,uint32,string)" 452 288 "umidade" --unlocked --from $COOPERATIVA
c cast gas-price
c cast to-unit 99706000000000 ether
