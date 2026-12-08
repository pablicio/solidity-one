# Solidity One, 21-o-compilador-de-19-de-novembro
git init -q && git add -A && git commit -q -m "recibos em 0.8.38"
c ls ~/.svm
c jq -c '."0.8.38"' $cap/outros/bugs_by_version.json
c jq -c '."0.8.39"' $cap/outros/bugs_by_version.json
c jq -r '.[] | select(.name == "OverlappingRecursiveStorageStructCopyCorruption") | .uid, .summary, .introduced, .fixed, .severity' $cap/outros/bugs.json
c jq -r '.[] | select(.name == "ABIDecodeStaticArrayMemoryAliasing") | .uid, .summary, .fixed, .severity' $cap/outros/bugs.json
c jq '."0.7.6".bugs | length' $cap/outros/bugs_by_version.json
c grep -n "struct\|Recibo\[\]" src/IRecibos.sol src/Recibos.sol
c forge snapshot --match-contract RecibosTest
forge inspect Recibos deployedBytecode > /tmp/b38.hex
c forge test --use 0.8.39
c git switch -c compilador-0839
c grep -rln "0.8.38" src test script foundry.toml
sed -i "s/pragma solidity 0.8.38;/pragma solidity 0.8.39;/" src/*.sol test/*.sol script/*.sol
sed -i "s/solc_version = \"0.8.38\"/solc_version = \"0.8.39\"/" foundry.toml
c git diff --stat
c forge test
c forge snapshot --match-contract RecibosTest --check
forge inspect Recibos deployedBytecode > /tmp/b39.hex
c wc -c /tmp/b38.hex /tmp/b39.hex
c sh -c "tail -c 12 /tmp/b38.hex; tail -c 12 /tmp/b39.hex"
c sh -c "sed 's/a264697066735822.*//' /tmp/b38.hex | md5sum"
c sh -c "sed 's/a264697066735822.*//' /tmp/b39.hex | md5sum"
c sh -c "cmp -l /tmp/b38.hex /tmp/b39.hex | wc -l"
c git commit -q -am "recibos: solc 0.8.39 (SOL-2026-8 nao nos afeta)"
c git log --oneline
c forge build --use 0.9.0
