# Solidity One, 04-tipos-e-estado
for s in 1 2 3 4 5 5b; do
  echo "$ chisel   # sessao$s"
  cat $cap/outros/sessao$s.txt
  echo "---"
  chisel < $cap/outros/sessao$s.txt 2>&1
  echo "[saída $?]"
done
c forge build
variante src/Recibos.sol erros/negativo.sol c forge build
echo "$ chisel   # sessao6"; cat $cap/outros/sessao6.txt; echo ---
chisel < $cap/outros/sessao6.txt 2>&1
variante src/Recibos.sol erros/acento.sol c forge build
variante src/Recibos.sol erros/endereco.sol c forge build
c cast to-check-sum-address 0x70997970c51812dc3a010c7d01b50e0d17dc79c8
