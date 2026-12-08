piloto --timestamp 1793880000
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast >/dev/null 2>&1
cast send $R "gravar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL >/dev/null
cast send $R "gravar(uint32,uint32,string)" 458 290 "tipo 3" --unlocked --from $JONAS >/dev/null
c cast logs --from-block 0 --address $R "ReciboGravado(uint32 indexed lote, uint32 sacas, string classificacao, address indexed armazem)" "" $EZEQUIEL
