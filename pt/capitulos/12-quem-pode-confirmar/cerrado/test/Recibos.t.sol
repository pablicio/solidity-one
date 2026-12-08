// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";

contract RecibosTest is Test {
    Recibos recibos;
    address cooperativa = makeAddr("cooperativa");
    address ezequiel = makeAddr("ezequiel");
    address jonas = makeAddr("jonas");

    function setUp() public {
        vm.prank(cooperativa);
        recibos = new Recibos(ezequiel);
    }

    function test_QuemPublicouEACooperativa() public view {
        assertEq(recibos.cooperativa(), cooperativa);
        assertTrue(recibos.armazens(ezequiel));
    }

    function test_PrimeiraConfirmacaoGrava() public {
        vm.prank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
        Recibos.Recibo memory r = recibos.recibo(441);
        assertEq(r.sacas, 320);
        assertEq(r.armazem, ezequiel);
        assertEq(recibos.totalGravados(), 1);
    }

    function test_SegundaConfirmacaoDevolveOMesmo()
        public
    {
        vm.startPrank(ezequiel);
        Recibos.Recibo memory a =
            recibos.confirmar(441, 320, "tipo 2");
        vm.warp(block.timestamp + 1 hours);
        Recibos.Recibo memory b =
            recibos.confirmar(441, 320, "tipo 2");
        vm.stopPrank();

        assertEq(b.gravadoEm, a.gravadoEm);
        assertEq(recibos.totalGravados(), 1);
    }

    function test_SegundaConfirmacaoNaoAvisaDeNovo()
        public
    {
        vm.startPrank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");

        vm.expectEmit(address(recibos));
        emit Recibos.ConfirmacaoRepetida(441, ezequiel);
        vm.recordLogs();
        recibos.confirmar(441, 320, "tipo 2");
        vm.stopPrank();

        assertEq(vm.getRecordedLogs().length, 1);
    }

    function test_RevertQuandoDiverge() public {
        vm.startPrank(ezequiel);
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
        vm.stopPrank();
    }

    function test_RevertSacasZero() public {
        vm.expectRevert(Recibos.SacasZero.selector);
        vm.prank(ezequiel);
        recibos.confirmar(441, 0, "tipo 2");
    }

    function test_RevertQuemNaoEArmazem() public {
        vm.expectRevert(
            abi.encodeWithSelector(
                Recibos.NaoAutorizado.selector, jonas
            )
        );
        vm.prank(jonas);
        recibos.confirmar(441, 320, "tipo 2");
    }

    function test_RevertSoCooperativaAutoriza() public {
        vm.expectRevert(
            abi.encodeWithSelector(
                Recibos.NaoAutorizado.selector, ezequiel
            )
        );
        vm.prank(ezequiel);
        recibos.autorizar(jonas, true);
    }

    function test_DesautorizarFechaAPorta() public {
        vm.prank(cooperativa);
        recibos.autorizar(ezequiel, false);

        vm.expectRevert(
            abi.encodeWithSelector(
                Recibos.NaoAutorizado.selector, ezequiel
            )
        );
        vm.prank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
    }

    function test_AutorizarAvisa() public {
        vm.expectEmit(address(recibos));
        emit Recibos.ArmazemAutorizado(jonas, true);
        vm.prank(cooperativa);
        recibos.autorizar(jonas, true);
        assertTrue(recibos.armazens(jonas));
    }
}
