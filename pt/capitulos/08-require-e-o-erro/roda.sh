# Solidity One, 08-require-e-o-erro
piloto --timestamp 1793793600
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
R2=0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
R3=0x9fE46736679d2D9a65F0992F2272dE9f3c7fa6e0
cp src/Recibos.sol /tmp/final.sol
# 1. mensagens em texto
cp $cap/outros/com-string.sol src/Recibos.sol
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
c cast send $R "gravar(uint32,uint32,string)" 452 0 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "gravar(uint32,uint32,string)" 452 0 "tipo 2" --unlocked --from $EZEQUIEL --gas-limit 200000
c cast call $R "existe(uint32)(bool)" 452
TX=$(cast block latest --json | jq -r ".data.transactions[0]")
c cast receipt $TX status
c cast receipt $TX gasUsed
c cast run $TX
# 2. o require depois das escritas
cp $cap/outros/pela-metade.sol src/Recibos.sol
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
c cast send $R2 "gravar(uint32,uint32,string)" 452 320 "" --unlocked --from $EZEQUIEL --gas-limit 200000
c cast call $R2 "existe(uint32)(bool)" 452
c cast call $R2 "recibo(uint32)((uint32,string,address,uint64))" 452
# 3. erros personalizados
cp /tmp/final.sol src/Recibos.sol
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
c cast send $R3 "gravar(uint32,uint32,string)" 452 0 "tipo 2" --unlocked --from $EZEQUIEL
c cast sig "SacasZero()"
c cast decode-error 0x18efb899 --sig "SacasZero()"
c cast decode-error 0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a7361636173207a65726f00000000000000000000000000000000000000000000
c forge inspect Recibos errors
c forge test
variante test/Recibos.t.sol erros/teste-sem-revert.t.sol c forge test
c forge test --match-test test_RevertClassificacaoVazia -vvvv
