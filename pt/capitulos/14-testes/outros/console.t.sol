// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test, console} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract ConsoleTest is Test {
    Recibos recibos;
    address ezequiel = makeAddr("ezequiel");

    function setUp() public {
        recibos = new Recibos(ezequiel);
    }

    function test_Olha() public {
        vm.prank(ezequiel);
        Recibos.Recibo memory r =
            recibos.confirmar(441, 320, "tipo 2");
        console.log("sacas", r.sacas);
        console.log("armazem", r.armazem);
        console.log("total", recibos.totalGravados());
    }
}
