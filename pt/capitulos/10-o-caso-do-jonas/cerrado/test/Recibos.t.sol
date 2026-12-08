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
        assertFalse(recibos.existe(999));
    }

    function test_RevertSacasZero() public {
        vm.expectRevert(Recibos.SacasZero.selector);
        recibos.gravar(452, 0, "tipo 2");
    }

    function test_RevertClassificacaoVazia() public {
        vm.expectRevert(Recibos.ClassificacaoVazia.selector);
        recibos.gravar(452, 320, "");
        assertFalse(recibos.existe(452));
    }

    function test_AvisaAoGravar() public {
        vm.expectEmit(address(recibos));
        emit Recibos.ReciboGravado(
            452, 320, "tipo 2", address(this)
        );
        recibos.gravar(452, 320, "tipo 2");
    }
}
