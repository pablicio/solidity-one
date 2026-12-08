// SPDX-License-Identifier: MIT
pragma solidity 0.8.39;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";
import {IRecibos} from "../src/IRecibos.sol";

/// Um leitor do lado da Ribeira: só conhece a interface.
contract LeitorRibeira {
    IRecibos immutable recibos;

    constructor(IRecibos r) {
        recibos = r;
    }

    function sacasAPagar(uint32 lote)
        external
        view
        returns (uint32)
    {
        IRecibos.Recibo memory r = recibos.recibo(lote);
        if (r.estado == IRecibos.Estado.Inexistente) return 0;
        return r.sacas;
    }
}

contract LeitorTest is Test {
    function test_LeitorSoConheceAInterface() public {
        address ezequiel = makeAddr("ezequiel");
        Recibos recibos = new Recibos(ezequiel);
        LeitorRibeira leitor = new LeitorRibeira(recibos);

        assertEq(leitor.sacasAPagar(441), 0);
        vm.prank(ezequiel);
        recibos.confirmar(441, 320, "tipo 2");
        assertEq(leitor.sacasAPagar(441), 320);
    }
}
