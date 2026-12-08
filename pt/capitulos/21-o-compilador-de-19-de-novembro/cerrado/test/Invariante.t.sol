// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {Test} from "forge-std/Test.sol";
import {Recibos} from "../src/Recibos.sol";
import {IRecibos} from "../src/IRecibos.sol";

/// O armazém de mentira: confirma lotes ao acaso,
/// às vezes o mesmo lote de novo.
contract Armazem is Test {
    Recibos public recibos;
    uint32[] public vistos;
    mapping(uint32 => bool) public jaVisto;

    constructor(Recibos r) {
        recibos = r;
    }

    function confirma(uint32 lote, uint32 sacas) public {
        lote = uint32(bound(lote, 1, 20));
        sacas = uint32(bound(sacas, 1, 400));
        uint32 gravadas = recibos.recibo(lote).sacas;
        if (gravadas != 0) sacas = gravadas;

        recibos.confirmar(lote, sacas, "tipo 2");
        if (!jaVisto[lote]) {
            jaVisto[lote] = true;
            vistos.push(lote);
        }
    }

    function quantos() public view returns (uint256) {
        return vistos.length;
    }
}

contract InvarianteTest is Test {
    Recibos recibos;
    Armazem armazem;

    function setUp() public {
        recibos = new Recibos(address(this));
        armazem = new Armazem(recibos);
        recibos.autorizar(address(armazem), true);
        targetContract(address(armazem));
    }

    function invariant_UmReciboPorLote() public view {
        assertEq(
            recibos.totalGravados(), armazem.quantos()
        );
    }
}
