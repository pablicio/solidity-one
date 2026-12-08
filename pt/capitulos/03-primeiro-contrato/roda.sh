# Solidity One, 03-primeiro-contrato
cd /home/clara
c ls -A cerrado
cd cerrado
c forge init
c ls
c cat foundry.toml
c cat src/Counter.sol
c rm src/Counter.sol test/Counter.t.sol script/Counter.s.sol
cp $cap/outros/Recibos.sol src/Recibos.sol
c cat src/Recibos.sol
c forge build
c ls out
c ls out/Recibos.sol
c jq 'keys' out/Recibos.sol/Recibos.json
c forge inspect Recibos abi
c forge inspect Recibos bytecode
c forge inspect Recibos deployedBytecode
c forge build
# falha: a chave que fecha o contrato
variante src/Recibos.sol erros/sem-chave.sol c forge build
# falha: o compilador do piloto preso no foundry.toml
variante foundry.toml erros/foundry-076.toml c forge build
cp $cap/outros/foundry.toml foundry.toml
c forge build
c git status --short
c git add -A
c git commit -q -m "recibos: contrato vazio, solc 0.8.38"
c git log --oneline
