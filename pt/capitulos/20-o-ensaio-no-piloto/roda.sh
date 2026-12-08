# Solidity One, 20-o-ensaio-no-piloto
piloto --timestamp 1796040000
git init -q && git add -A && git commit -q -m base
# o jeito manual, e o endereço perdido
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
c cast send 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512 "confirmar(uint32,uint32,string)" 452 290 "tipo 3" --unlocked --from $EZEQUIEL
c cast code 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
c cast compute-address $COOPERATIVA --nonce 0
c cast compute-address $COOPERATIVA --nonce 1
# o roteiro
c cat script/Implanta.s.sol
export ARMAZEM=$EZEQUIEL
c forge script script/Implanta.s.sol --rpc-url piloto --unlocked --sender $COOPERATIVA
c cast block-number
c forge script script/Implanta.s.sol --rpc-url piloto --broadcast --unlocked --sender $COOPERATIVA
c ls broadcast/Implanta.s.sol/31337
c sh -c "jq -r '.transactions[0] | .transactionType, .contractName, .contractAddress, .arguments[0]' broadcast/Implanta.s.sol/31337/run-latest.json"
c sh -c "jq -r '.receipts[0] | .status, .blockNumber, .gasUsed' broadcast/Implanta.s.sol/31337/run-latest.json"
c git status --short
c grep -n broadcast .gitignore
R=$(jq -r '.transactions[0].contractAddress' broadcast/Implanta.s.sol/31337/run-latest.json)
echo "R=$R"
c cast call $R "cooperativa()(address)"
c cast call $R "armazens(address)(bool)" $EZEQUIEL
# o código na cadeia é o compilado?
cast code $R | cut -c3- > /tmp/cadeia.hex
forge inspect Recibos deployedBytecode | cut -c3- > /tmp/local.hex
c wc -c /tmp/cadeia.hex /tmp/local.hex
c sh -c "cmp -l /tmp/cadeia.hex /tmp/local.hex | wc -l"
c sh -c "cmp /tmp/cadeia.hex /tmp/local.hex"
c sh -c "tail -c 107 /tmp/cadeia.hex; tail -c 107 /tmp/local.hex"
c sh -c "jq -c '.deployedBytecode.immutableReferences' out/Recibos.sol/Recibos.json"
# sem ARMAZEM
unset ARMAZEM
c forge script script/Implanta.s.sol --rpc-url piloto --unlocked --sender $COOPERATIVA
