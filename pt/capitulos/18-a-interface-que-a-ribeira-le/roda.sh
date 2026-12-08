# Solidity One, 18-a-interface-que-a-ribeira-le
piloto --timestamp 1795608000
c forge test
c forge inspect Recibos methodIdentifiers
c sh -c "forge inspect Recibos abi --json | jq -c '.[] | select(.name == \"confirmar\") | .inputs[] | [.name, .type]'"
c sh -c "forge inspect Recibos abi --json | jq -c '.[] | select(.name == \"recibo\") | .outputs[0].components[] | [.name, .type]'"
c cast sig "confirmar(uint32,uint32,string)"
c cast decode-calldata "confirmar(uint32,uint32,string)" $(cast calldata "confirmar(uint32,uint32,string)" 441 320 "tipo 2")
c forge inspect IRecibos events
c sh -c "forge inspect Recibos userdoc | jq ."
c sh -c "forge inspect Recibos abi --json > recibos.abi.json && wc -c recibos.abi.json && jq length recibos.abi.json"
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast send $R "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast call $R "recibo(uint32)((uint8,uint32,uint48,address,string))" 441
c cast call $R "recibo(uint32)((uint32,string,address,uint64,uint8))" 441
# o evento renomeado
cp src/IRecibos.sol /tmp/i.sol; cp src/Recibos.sol /tmp/r.sol
cp $cap/erros/IRecibos-renomeado.sol src/IRecibos.sol
cp $cap/erros/Recibos-renomeado.sol src/Recibos.sol
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
N=0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
c cast send $N "confirmar(uint32,uint32,string)" 441 320 "tipo 2" --unlocked --from $EZEQUIEL
c sh scripts/pagamentos.sh $N "ReciboGravado(uint32 indexed,uint32,string,address indexed)"
c sh -c "cast logs --from-block 0 --address $N --json | jq -r '.[].topics[0]'"
c cast sig-event "ReciboConfirmado(uint32 indexed,uint32,string,address indexed)"
cp /tmp/i.sol src/IRecibos.sol; cp /tmp/r.sol src/Recibos.sol
