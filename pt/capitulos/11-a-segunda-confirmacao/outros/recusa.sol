// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

contract Recibos {
    struct Recibo {
        uint32 sacas;
        string classificacao;
        address armazem;
        uint64 gravadoEm;
    }

    event ReciboGravado(
        uint32 indexed lote,
        uint32 sacas,
        string classificacao,
        address indexed armazem
    );

    error LoteZero();
    error SacasZero();
    error ClassificacaoVazia();
    error JaGravado(uint32 lote);

    mapping(uint32 => Recibo) recibos;

    function confirmar(
        uint32 lote,
        uint32 sacas,
        string calldata classificacao
    ) external {
        require(lote != 0, LoteZero());
        require(sacas != 0, SacasZero());
        require(
            bytes(classificacao).length != 0,
            ClassificacaoVazia()
        );

        Recibo storage r = recibos[lote];
        if (r.gravadoEm != 0) revert JaGravado(lote);

        r.sacas = sacas;
        r.classificacao = classificacao;
        r.armazem = msg.sender;
        r.gravadoEm = uint64(block.timestamp);

        emit ReciboGravado(
            lote, sacas, classificacao, msg.sender
        );
    }

    function recibo(uint32 lote)
        external
        view
        returns (Recibo memory)
    {
        return recibos[lote];
    }

    function existe(uint32 lote)
        external
        view
        returns (bool)
    {
        return recibos[lote].gravadoEm != 0;
    }
}
