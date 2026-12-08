# Solidity One, 19-a-linha-0-7-e-a-linha-0-8
piloto --timestamp 1795694400
c sha256sum ../piloto/ReciboLote.sol
c mkdir -p /tmp/ensaio
c cp ../piloto/ReciboLote.sol /tmp/ensaio/Copia.sol
c sed -i "s/pragma solidity 0.7.6;/pragma solidity 0.8.38;/" /tmp/ensaio/Copia.sol
c head -3 /tmp/ensaio/Copia.sol
c solc-0.8.38 /tmp/ensaio/Copia.sol --bin -o /tmp/ensaio/out
c sed -i "s/uint(-1)/type(uint).max/" /tmp/ensaio/Copia.sol
c solc-0.8.38 /tmp/ensaio/Copia.sol --bin -o /tmp/ensaio/out
c ls /tmp/ensaio/out
echo "$ chisel --use 0.7.6"; cat $cap/outros/conta.txt; echo ---
(cd /tmp && chisel --use 0.7.6 < $cap/outros/conta.txt 2>&1)
echo "$ chisel --use 0.8.38"; cat $cap/outros/conta.txt; echo ---
(cd /tmp && chisel --use 0.8.38 < $cap/outros/conta.txt 2>&1)
c solc-0.7.6 $cap/erros/struct-07.sol
c solc-0.7.6 $cap/outros/struct-07-v2.sol --bin -o /tmp/v2
# o pesoKg do arquivo velho, numa cópia de ensaio
c solc-0.7.6 --bin --abi -o /tmp/caso ../piloto/ReciboLote.sol
c cast send --unlocked --from $COOPERATIVA --create 0x$(cat /tmp/caso/ReciboLote.bin)
V=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast send $V "confirmar(uint256,uint256,string)" 441 320 "tipo 2" --unlocked --from $COOPERATIVA
c cast call $V "pesoKg(uint256)(uint256)" 0
GRANDE=1929868153955269923726183083478131797554499744427342733990959733465218827333
c cast send $V "confirmar(uint256,uint256,string)" 999 $GRANDE "tipo 2" --unlocked --from $COOPERATIVA
c cast call $V "pesoKg(uint256)(uint256)" 1
c cast call $V "recibos(uint256)(uint256,uint256,string,address,uint256)" 1
c sha256sum ../piloto/ReciboLote.sol
