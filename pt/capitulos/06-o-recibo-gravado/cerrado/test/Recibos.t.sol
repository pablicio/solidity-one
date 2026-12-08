// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract RecibosTest is Test {
    Recibos recibos;

    function setUp() public {
        recibos = new Recibos();
    }

    function test_GravaOLote() public {
        recibos.gravar(441, 320, "tipo 2");
        Recibos.Recibo memory r = recibos.recibo(441);
        assertEq(r.sacas, 320);
        assertEq(r.classificacao, "tipo 2");
        assertEq(r.armazem, address(this));
    }

    function test_LoteQueNaoVeio() public view {
        Recibos.Recibo memory r = recibos.recibo(999);
        assertEq(r.sacas, 0);
        assertEq(r.armazem, address(0));
        assertFalse(recibos.existe(999));
    }

    function test_ZeroSacasNaoEAusencia() public {
        recibos.gravar(452, 0, "tipo 2");
        assertEq(recibos.recibo(452).sacas, 0);
        assertTrue(recibos.existe(452));
    }
}
