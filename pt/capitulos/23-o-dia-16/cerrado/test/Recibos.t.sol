// SPDX-License-Identifier: MIT
pragma solidity 0.8.39;

import {Test, Vm} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";
import {IRecibos} from "../src/IRecibos.sol";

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
        IRecibos.Recibo memory r = recibos.recibo(441);
        assertEq(r.sacas, 320);
        assertEq(r.armazem, ezequiel);
        assertEq(recibos.totalGravados(), 1);
    }

    function test_SegundaConfirmacaoDevolveOMesmo()
        public
    {
        vm.startPrank(ezequiel);
        IRecibos.Recibo memory a =
            recibos.confirmar(441, 320, "tipo 2");
        vm.warp(block.timestamp + 1 hours);
        IRecibos.Recibo memory b =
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
        emit IRecibos.ConfirmacaoRepetida(441, ezequiel);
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
                IRecibos.ReciboDivergente.selector,
                441,
                320,
                302
            )
        );
        recibos.confirmar(441, 302, "tipo 2");
        vm.stopPrank();
    }

    function test_RevertSacasZero() public {
        vm.expectRevert(IRecibos.SacasZero.selector);
        vm.prank(ezequiel);
        recibos.confirmar(441, 0, "tipo 2");
    }

    function test_RevertQuemNaoEArmazem() public {
        vm.expectRevert(
            abi.encodeWithSelector(
                IRecibos.NaoAutorizado.selector, jonas
            )
        );
        vm.prank(jonas);
        recibos.confirmar(441, 320, "tipo 2");
    }

    function test_RevertSoCooperativaAutoriza() public {
        vm.expectRevert(
            abi.encodeWithSelector(
                IRecibos.NaoAutorizado.selector, ezequiel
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
                IRecibos.NaoAutorizado.selector, ezequiel
            )
        );
        vm.prank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
    }

    function test_AutorizarAvisa() public {
        vm.expectEmit(address(recibos));
        emit IRecibos.ArmazemAutorizado(jonas, true);
        vm.prank(cooperativa);
        recibos.autorizar(jonas, true);
        assertTrue(recibos.armazens(jonas));
    }
    function test_RetificarUmaVez() public {
        vm.prank(ezequiel);
        recibos.confirmar(452, 320, "tipo 2");

        vm.prank(cooperativa);
        recibos.retificar(452, 302, "balanca refeita");
        IRecibos.Recibo memory r = recibos.recibo(452);
        assertEq(r.sacas, 302);
        assertEq(
            uint8(r.estado),
            uint8(IRecibos.Estado.Retificado)
        );

        vm.expectRevert(
            abi.encodeWithSelector(
                IRecibos.NaoRetificavel.selector,
                452,
                IRecibos.Estado.Retificado
            )
        );
        vm.prank(cooperativa);
        recibos.retificar(452, 300, "de novo");
    }

    function test_RetificarAvisaAntesEDepois() public {
        vm.prank(ezequiel);
        recibos.confirmar(452, 320, "tipo 2");

        vm.expectEmit(address(recibos));
        emit IRecibos.ReciboRetificado(
            452, 320, 302, "balanca refeita"
        );
        vm.prank(cooperativa);
        recibos.retificar(452, 302, "balanca refeita");
    }

    function test_RevertRetificarInexistente() public {
        vm.expectRevert(
            abi.encodeWithSelector(
                IRecibos.NaoRetificavel.selector,
                999,
                IRecibos.Estado.Inexistente
            )
        );
        vm.prank(cooperativa);
        recibos.retificar(999, 300, "nao existe");
    }

    function test_DepoisDaRetificacaoVale302() public {
        vm.prank(ezequiel);
        recibos.confirmar(452, 320, "tipo 2");
        vm.prank(cooperativa);
        recibos.retificar(452, 302, "balanca refeita");

        vm.startPrank(ezequiel);
        recibos.confirmar(452, 302, "tipo 2");
        vm.expectRevert(
            abi.encodeWithSelector(
                IRecibos.ReciboDivergente.selector,
                452,
                302,
                320
            )
        );
        recibos.confirmar(452, 320, "tipo 2");
        vm.stopPrank();
    }
    function test_Caso441() public {
        vm.recordLogs();
        vm.startPrank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
        recibos.confirmar(441, 320, "tipo 2");
        vm.stopPrank();

        Vm.Log[] memory logs = vm.getRecordedLogs();
        bytes32 gravado = IRecibos.ReciboGravado.selector;
        bytes32 repetida =
            IRecibos.ConfirmacaoRepetida.selector;
        assertEq(_conta(logs, gravado), 1);
        assertEq(_conta(logs, repetida), 1);
    }

    function test_RevertLoteZero() public {
        vm.expectRevert(IRecibos.LoteZero.selector);
        vm.prank(ezequiel);
        recibos.confirmar(0, 320, "tipo 2");
    }

    function test_RevertClassificacaoVazia() public {
        vm.expectRevert(
            IRecibos.ClassificacaoVazia.selector
        );
        vm.prank(ezequiel);
        recibos.confirmar(441, 320, "");
    }

    function test_RevertRetificarSemMotivoOuSacas()
        public
    {
        vm.prank(ezequiel);
        recibos.confirmar(452, 320, "tipo 2");

        vm.startPrank(cooperativa);
        vm.expectRevert(IRecibos.MotivoVazio.selector);
        recibos.retificar(452, 302, "");
        vm.expectRevert(IRecibos.SacasZero.selector);
        recibos.retificar(452, 0, "balanca refeita");
        vm.stopPrank();
    }

    function test_Existe() public {
        assertFalse(recibos.existe(441));
        vm.prank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
        assertTrue(recibos.existe(441));
    }

    function _conta(Vm.Log[] memory logs, bytes32 topico)
        internal
        pure
        returns (uint256 n)
    {
        for (uint256 i = 0; i < logs.length; i++) {
            if (logs[i].topics[0] == topico) n++;
        }
    }
}
