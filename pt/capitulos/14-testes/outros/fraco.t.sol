// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract RecibosTest is Test {
    Recibos recibos;
    address ezequiel = makeAddr("ezequiel");

    function setUp() public {
        recibos = new Recibos(ezequiel);
    }

    function test_SegundaConfirmacao() public {
        vm.startPrank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
        recibos.confirmar(441, 320, "tipo 2");
        vm.stopPrank();
    }
}
