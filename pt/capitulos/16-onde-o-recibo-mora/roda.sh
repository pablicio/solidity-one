# Solidity One, 16-onde-o-recibo-mora
piloto --timestamp 1795435200
c forge inspect Recibos storageLayout
cp src/Recibos.sol /tmp/novo.sol
cp $cap/outros/tres-slots.sol src/Recibos.sol
c sh -c "forge inspect Recibos storageLayout --json | jq -c '.types[] | select(.label == \"struct Recibos.Recibo\") | .members[] | [.label, .slot, .offset, .type]'"
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
V=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast send $V "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast index uint32 441 1
B=$(cast index uint32 441 1)
c cast storage $V $B
c cast storage $V 0x3b3d8fdc0e457f18c52a763b37644ee3f861d55f940b66841014bc5abfc0ac29
c cast storage $V 0x3b3d8fdc0e457f18c52a763b37644ee3f861d55f940b66841014bc5abfc0ac2a
c cast storage $V 0x3b3d8fdc0e457f18c52a763b37644ee3f861d55f940b66841014bc5abfc0ac2b
cp /tmp/novo.sol src/Recibos.sol
c sh -c "forge inspect Recibos storageLayout --json | jq -c '.types[] | select(.label == \"struct Recibos.Recibo\") | .members[] | [.label, .slot, .offset, .type]'"
c forge test
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
N=0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
c cast send $N "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast storage $N $B
c cast storage $N 0x3b3d8fdc0e457f18c52a763b37644ee3f861d55f940b66841014bc5abfc0ac29
c cast storage $N 0x3b3d8fdc0e457f18c52a763b37644ee3f861d55f940b66841014bc5abfc0ac2a
c cast keccak $(cast abi-encode "f(uint32,uint256)" 441 1)
c cast abi-encode "f(uint32,uint256)" 441 1
c cast to-ascii 0x7469706f2032
c cast storage $N 2
c cast call $N "recibo(uint32)((uint8,uint32,uint48,address,string))" 441
c cast to-dec 0x6b042ac2
