// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

contract Recibos {
    uint32 public sacas;
    string public classificacao;

    function gravar(
        uint32 novas,
        string calldata classe
    ) external view {
        sacas = novas;
        classificacao = classe;
    }

    function pesoKg() external view returns (uint64) {
        return emKg(sacas);
    }

    function emKg(uint32 s) public pure returns (uint64) {
        return uint64(s) * 60;
    }
}
