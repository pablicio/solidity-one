# Solidity One, 14-testes
variante test/Recibos.t.sol erros/caso441-ruim.t.sol c forge test --match-test test_Caso441 -vvvv
c forge test
c forge test --match-test test_Caso441 -vvvv
variante test/Recibos.t.sol outros/antes-da-cobertura.t.sol c forge coverage
variante test/Recibos.t.sol outros/antes-da-cobertura.t.sol c sh -c "forge coverage --report debug 2>/dev/null | grep -v IC | grep hits..0"
variante src/Recibos.sol erros/sem-confere.sol c forge test
variante src/Recibos.sol erros/sem-repetida.sol c forge test
mv test/Recibos.t.sol /tmp/t.sol
cp $cap/outros/fraco.t.sol test/Fraco.t.sol
c forge test
variante src/Recibos.sol erros/sem-confere.sol c forge test
c forge coverage --report summary
rm test/Fraco.t.sol
cp $cap/outros/console.t.sol test/Console.t.sol
c forge test --match-contract ConsoleTest -vv
rm test/Console.t.sol
mv /tmp/t.sol test/Recibos.t.sol
c forge test --list
c forge coverage --report summary
