// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";
import {IRecibos} from "../src/IRecibos.sol";

contract FuzzTest is Test {
    Recibos recibos;
    address ezequiel = makeAddr("ezequiel");

    function setUp() public {
        recibos = new Recibos(ezequiel);
    }

    function testFuzz_SegundaNuncaGrava(
        uint32 lote,
        uint32 sacas
    ) public {
        vm.assume(lote != 0 && sacas != 0);
        vm.startPrank(ezequiel);
        recibos.confirmar(lote, sacas, "tipo 2");
        recibos.confirmar(lote, sacas, "tipo 2");
        vm.stopPrank();
        assertEq(recibos.totalGravados(), 1);
    }

    function testFuzz_DivergenteReverte(
        uint32 sacas,
        string calldata outra
    ) public {
        sacas = uint32(bound(sacas, 1, 1000));
        vm.assume(bytes(outra).length != 0);
        vm.assume(
            keccak256(bytes(outra)) != keccak256("tipo 2")
        );

        vm.startPrank(ezequiel);
        recibos.confirmar(441, sacas, "tipo 2");
        vm.expectRevert();
        recibos.confirmar(441, sacas, outra);
        vm.stopPrank();
    }
}
