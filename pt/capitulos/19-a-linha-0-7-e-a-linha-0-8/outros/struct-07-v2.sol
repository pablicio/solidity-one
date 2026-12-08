// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.7.6;
pragma abicoder v2;

contract Teste {
    struct Recibo {
        uint lote;
        string classificacao;
    }

    Recibo[] recibos;

    function recibo(uint i)
        public view returns (Recibo memory)
    {
        return recibos[i];
    }
}
