// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract RecibosTest is Test {
    Recibos recibos;

    function setUp() public {
        recibos = new Recibos();
    }

    function test_Grava() public {
        recibos.gravar(320, "tipo 2");
        assertEq(recibos.sacas(), 320);
        assertEq(recibos.classificacao(), "tipo 2");
    }

    function test_PesoKg() public {
        recibos.gravar(320, "tipo 2");
        assertEq(recibos.pesoKg(), 19200);
    }
}
