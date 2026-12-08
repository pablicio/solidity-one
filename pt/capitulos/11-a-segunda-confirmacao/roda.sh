# Solidity One, 11-a-segunda-confirmacao
piloto --timestamp 1794312000
c forge test
variante src/Recibos.sol erros/avisa-antes.sol c forge test
# a primeira ideia: recusar a segunda
cp src/Recibos.sol /tmp/final.sol
mv test/Recibos.t.sol /tmp/teste.sol
cp $cap/outros/recusa.sol src/Recibos.sol
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast send $R "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast sig "JaGravado(uint32)"
c cast decode-error --sig "JaGravado(uint32)" 0x3d0a3e6f00000000000000000000000000000000000000000000000000000000000001b9
# a versão que devolve
cp /tmp/final.sol src/Recibos.sol
mv /tmp/teste.sol test/Recibos.t.sol
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
N=0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
c cast send $N "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast call $N "confirmar(uint32,uint32,string)((uint32,string,address,uint64))" 441 320 "tipo 2" --from $EZEQUIEL
c cast send $N "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c sh scripts/pagamentos.sh $N "ReciboGravado(uint32 indexed,uint32,string,address indexed)"
c cast logs --from-block 0 --address $N "ConfirmacaoRepetida(uint32 indexed lote, address indexed armazem)"
c cast call $N "totalGravados()(uint32)"
c cast send $N "confirmar(uint32,uint32,string)" 441 302 "tipo 2" --unlocked --from $EZEQUIEL
c forge inspect Recibos errors
c cast decode-error --sig "ReciboDivergente(uint32,uint32,uint32)" 0x23525d3000000000000000000000000000000000000000000000000000000000000001b90000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000012e
