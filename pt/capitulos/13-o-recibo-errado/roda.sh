# Solidity One, 13-o-recibo-errado
piloto --timestamp 1794830400
echo "$ chisel"; cat $cap/outros/sessao.txt; echo ---
(cd /tmp && chisel < $cap/outros/sessao.txt 2>&1)
c forge test
variante src/Recibos.sol erros/retifica-sempre.sol c forge test --match-test test_RetificarUmaVez
variante src/Recibos.sol erros/sem-estado.sol c forge test --match-test test_RetificarUmaVez
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast call $R "recibo(uint32)((uint32,string,address,uint64,uint8))" 452
c cast send $R "retificar(uint32,uint32,string)" 452 302 "balanca refeita" --unlocked --from $EZEQUIEL
c cast send $R "retificar(uint32,uint32,string)" 452 302 "balanca refeita" --unlocked --from $COOPERATIVA
c cast call $R "recibo(uint32)((uint32,string,address,uint64,uint8))" 452
c cast logs --from-block 0 --address $R "ReciboRetificado(uint32 indexed lote, uint32 sacasAntes, uint32 sacasDepois, string motivo)"
c sh scripts/pagamentos.sh $R "ReciboGravado(uint32 indexed,uint32,string,address indexed)"
c cast send $R "retificar(uint32,uint32,string)" 452 300 "outra vez" --unlocked --from $COOPERATIVA
c cast decode-error --sig "NaoRetificavel(uint32,uint8)" 0x$(cast sig "NaoRetificavel(uint32,uint8)" | cut -c3-)00000000000000000000000000000000000000000000000000000000000001c40000000000000000000000000000000000000000000000000000000000000002
c cast sig "NaoRetificavel(uint32,uint8)"
c forge inspect Recibos errors
