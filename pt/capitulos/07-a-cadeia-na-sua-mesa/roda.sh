# Solidity One, 07-a-cadeia-na-sua-mesa
piloto --timestamp 1793707200
c cast chain-id
c cast block-number
c cast rpc eth_accounts
c cast balance $EZEQUIEL --ether
c forge build -q
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast block-number
c cast code $R
c cast call $R "existe(uint32)(bool)" 452
c cast call $R "gravar(uint32,uint32,string)" 452 320 "tipo 2" --from $EZEQUIEL
c cast call $R "existe(uint32)(bool)" 452
c cast block-number
c cast send $R "gravar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast call $R "existe(uint32)(bool)" 452
c cast call $R "recibo(uint32)((uint32,string,address,uint64))" 452
c cast block latest
TX=$(cast block latest --json | jq -r ".data.transactions[0]")
c cast tx $TX
c cast nonce $EZEQUIEL
c cast nonce $COOPERATIVA
c cast calldata "gravar(uint32,uint32,string)" 452 320 "tipo 2"
c cast balance $EZEQUIEL --ether
