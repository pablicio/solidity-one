# Solidity One, 10-o-caso-do-jonas
piloto --timestamp 1794225600
c ls -l ../piloto
c sha256sum ../piloto/ReciboLote.sol
c solc-0.7.6 --version
c solc-0.7.6 --bin --abi -o /tmp/caso ../piloto/ReciboLote.sol
c ls /tmp/caso
c wc -c /tmp/caso/ReciboLote.bin
c cast send --unlocked --from $COOPERATIVA --create 0x$(cat /tmp/caso/ReciboLote.bin)
V=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast call $V "dono()(address)"
c cast send $V "confirmar(uint256,uint256,string)" 441 320 "tipo 2" --unlocked --from $COOPERATIVA
c cast send $V "confirmar(uint256,uint256,string)" 441 320 "tipo 2" --unlocked --from $COOPERATIVA
c cast call $V "total()(uint256)"
c cast call $V "recibos(uint256)(uint256,uint256,string,address,uint256)" 0
c cast call $V "recibos(uint256)(uint256,uint256,string,address,uint256)" 1
c cast call $V "ultimoIndice(uint256)(uint256)" 441
c cast call $V "ultimoIndice(uint256)(uint256)" 452
c cat scripts/pagamentos.sh
c sh scripts/pagamentos.sh $V "Confirmado(uint256 indexed,uint256,uint256)"
# o arquivo novo, como está
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
N=0xCf7Ed3AccA5a467e9e704C703E8D87F634fB0Fc9
c cast send $N "gravar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $N "gravar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c sh scripts/pagamentos.sh $N "ReciboGravado(uint32 indexed,uint32,string,address indexed)"
c sha256sum ../piloto/ReciboLote.sol
