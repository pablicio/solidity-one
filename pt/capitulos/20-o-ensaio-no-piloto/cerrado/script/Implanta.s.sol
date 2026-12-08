// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Script} from "forge-std/Script.sol";
import {Recibos} from "../src/Recibos.sol";

/// Publica o Recibos na cadeia do piloto. Quem assina a
/// transação é a cooperativa; o armazém vem do ambiente.
contract Implanta is Script {
    function run() external returns (Recibos r) {
        address armazem = vm.envAddress("ARMAZEM");
        vm.startBroadcast();
        r = new Recibos(armazem);
        vm.stopBroadcast();
    }
}
