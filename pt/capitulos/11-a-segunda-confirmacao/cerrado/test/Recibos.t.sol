// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract RecibosTest is Test {
    Recibos recibos;

    function setUp() public {
        recibos = new Recibos();
    }

    function test_PrimeiraConfirmacaoGrava() public {
        recibos.confirmar(441, 320, "tipo 2");
        Recibos.Recibo memory r = recibos.recibo(441);
        assertEq(r.sacas, 320);
        assertEq(r.armazem, address(this));
        assertEq(recibos.totalGravados(), 1);
    }

    function test_SegundaConfirmacaoDevolveOMesmo()
        public
    {
        Recibos.Recibo memory a =
            recibos.confirmar(441, 320, "tipo 2");
        vm.warp(block.timestamp + 1 hours);
        Recibos.Recibo memory b =
            recibos.confirmar(441, 320, "tipo 2");

        assertEq(b.gravadoEm, a.gravadoEm);
        assertEq(recibos.totalGravados(), 1);
    }

    function test_SegundaConfirmacaoNaoAvisaDeNovo()
        public
    {
        recibos.confirmar(441, 320, "tipo 2");

        vm.expectEmit(address(recibos));
        emit Recibos.ConfirmacaoRepetida(441, address(this));
        vm.recordLogs();
        recibos.confirmar(441, 320, "tipo 2");

        assertEq(vm.getRecordedLogs().length, 1);
    }

    function test_RevertQuandoDiverge() public {
        recibos.confirmar(441, 320, "tipo 2");
        vm.expectRevert(
            abi.encodeWithSelector(
                Recibos.ReciboDivergente.selector,
                441,
                320,
                302
            )
        );
        recibos.confirmar(441, 302, "tipo 2");
    }

    function test_RevertSacasZero() public {
        vm.expectRevert(Recibos.SacasZero.selector);
        recibos.confirmar(441, 0, "tipo 2");
    }
}
