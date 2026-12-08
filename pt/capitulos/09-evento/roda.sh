# Solidity One, 09-evento
piloto --timestamp 1793880000
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c forge test
variante test/Recibos.t.sol erros/aviso-errado.t.sol c forge test
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast
c cast send $R "gravar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast send $R "gravar(uint32,uint32,string)" 458 290 "tipo 3" --unlocked --from $EZEQUIEL
c cast logs --from-block 0 --address $R
c cast keccak "ReciboGravado(uint32,uint32,string,address)"
c cast sig-event "ReciboGravado(uint32 indexed lote, uint32 sacas, string classificacao, address indexed armazem)"
c cast logs --from-block 0 --address $R "ReciboGravado(uint32 indexed lote, uint32 sacas, string classificacao, address indexed armazem)" 458
c cast to-dec 0x00000000000000000000000000000000000000000000000000000000000001ca
c cast decode-event --sig "ReciboGravado(uint32 indexed lote, uint32 sacas, string classificacao, address indexed armazem)" 0x0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000067469706f20320000000000000000000000000000000000000000000000000000
c forge inspect Recibos events
c cast send $R "gravar(uint32,uint32,string)" 452 302 "tipo 2" --unlocked --from $EZEQUIEL
c cast logs --from-block 0 --address $R "ReciboGravado(uint32 indexed lote, uint32 sacas, string classificacao, address indexed armazem)" 452
c cast call $R "recibo(uint32)((uint32,string,address,uint64))" 452
