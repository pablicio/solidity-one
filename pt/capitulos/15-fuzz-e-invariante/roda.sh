# Solidity One, 15-fuzz-e-invariante
c forge test --match-contract FuzzTest
variante src/Recibos.sol erros/so-sacas.sol c forge test --match-contract FuzzTest
c forge test --match-contract InvarianteTest
variante src/Recibos.sol erros/conta-repetida.sol c forge test --match-contract InvarianteTest
c forge test --match-test testFuzz_SegundaNuncaGrava -vvv --fuzz-runs 10
c forge test
