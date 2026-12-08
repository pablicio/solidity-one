# Solidity One, 12-quem-pode-confirmar
piloto --timestamp 1794484800
c forge build --force
variante src/Recibos.sol erros/reatribui.sol c forge build
variante src/Recibos.sol erros/sem-underscore.sol c forge test --match-test test_PrimeiraConfirmacaoGrava
cp foundry.toml /tmp/ft; cp src/Recibos.sol /tmp/rs
cp $cap/outros/foundry-antes.toml foundry.toml
cp $cap/outros/sem-comentario.sol src/Recibos.sol
c forge build --force
cp $cap/outros/emit-antes.sol src/Recibos.sol
c forge build --force
cp /tmp/ft foundry.toml; cp /tmp/rs src/Recibos.sol
c forge build --force
c forge test
variante test/Recibos.t.sol erros/sem-prank.t.sol c forge test --match-test test_PrimeiraConfirmacaoGrava
c forge create src/Recibos.sol:Recibos --unlocked --from $COOPERATIVA --broadcast --constructor-args $EZEQUIEL
R=0x5FbDB2315678afecb367f032d93F642f64180aa3
c cast call $R "cooperativa()(address)"
c cast call $R "armazens(address)(bool)" $EZEQUIEL
c cast call $R "armazens(address)(bool)" $JONAS
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $JONAS
c cast sig "NaoAutorizado(address)"
c cast send $R "autorizar(address,bool)" $JONAS true --unlocked --from $EZEQUIEL
c cast send $R "confirmar(uint32,uint32,string)" 452 320 "tipo 2" --unlocked --from $EZEQUIEL
c cast logs --from-block 0 --address $R "ArmazemAutorizado(address indexed armazem, bool autorizado)"
c cast storage $R 0
c cast storage $R 1
c sh -c "cast code $R | grep -o -i f39fd6e51aad88f6f4ce6ab8827279cfffb92266 | wc -l"
c forge inspect Recibos storageLayout
