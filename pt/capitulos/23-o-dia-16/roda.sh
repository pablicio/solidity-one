# Solidity One, 23-o-dia-16
piloto --timestamp 1797422400
forge snapshot -q --match-contract RecibosTest >/dev/null 2>&1
git init -q && git add -A 2>/dev/null && git commit -q -m "recibos: pronto para o embarque"
c sha256sum ../piloto/ReciboLote.sol
c git status --short
c forge build --force
c forge test
c forge snapshot --match-contract RecibosTest --check
c forge build --sizes
export ARMAZEM=$EZEQUIEL
c forge script script/Implanta.s.sol --rpc-url piloto --unlocked --sender $COOPERATIVA
c forge script script/Implanta.s.sol --rpc-url piloto --broadcast --unlocked --sender $COOPERATIVA
R=$(jq -r '.transactions[0].contractAddress' broadcast/Implanta.s.sol/31337/run-latest.json)
echo "R=$R"
c test "$(cast code $R)" != "0x"
cast code $R | cut -c3- > /tmp/cadeia.hex
forge inspect Recibos deployedBytecode | cut -c3- > /tmp/local.hex
c sh -c "cmp -l /tmp/cadeia.hex /tmp/local.hex | wc -l"
c sh -c "tail -c 12 /tmp/cadeia.hex"
c cast call $R "cooperativa()(address)"
c cast call $R "armazens(address)(bool)" $EZEQUIEL
c cast call $R "confirmar(uint32,uint32,string)((uint8,uint32,uint48,address,string))" 452 320 "tipo 2" --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 458 290 "tipo 3" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 458 290 "tipo 3" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 463 280 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $JONAS
c sh scripts/relatorio.sh $R
c sh scripts/pagamentos.sh $R "ReciboGravado(uint32 indexed,uint32,string,address indexed)"
c git status --short
c git tag -a embarque-2026-12-16 -m "Recibos publicado no piloto; solc 0.8.39"
c git log --oneline --decorate
c sha256sum ../piloto/ReciboLote.sol
