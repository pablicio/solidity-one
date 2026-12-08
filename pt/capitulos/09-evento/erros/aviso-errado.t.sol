// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract RecibosTest is Test {
    Recibos recibos;

    function setUp() public {
        recibos = new Recibos();
    }

    function test_AvisaAoGravar() public {
        vm.expectEmit(address(recibos));
        emit Recibos.ReciboGravado(
            452, 302, "tipo 2", address(this)
        );
        recibos.gravar(452, 320, "tipo 2");
    }
}
