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

    event ConfirmacaoRepetida(
        uint32 indexed lote,
        address indexed armazem
    );

    error LoteZero();
    error SacasZero();
    error ClassificacaoVazia();
    error ReciboDivergente(
        uint32 lote,
        uint32 sacasGravadas,
        uint32 sacasNovas
    );

    mapping(uint32 => Recibo) recibos;
    uint32 public totalGravados;

    function confirmar(
        uint32 lote,
        uint32 sacas,
        string calldata classificacao
    ) external returns (Recibo memory) {
        require(lote != 0, LoteZero());
        require(sacas != 0, SacasZero());
        require(
            bytes(classificacao).length != 0,
            ClassificacaoVazia()
        );

        Recibo storage r = recibos[lote];
        if (r.gravadoEm != 0) {
            _confere(lote, r, sacas, classificacao);
            emit ConfirmacaoRepetida(lote, msg.sender);
            return r;
        }

        r.sacas = sacas;
        r.classificacao = classificacao;
        r.armazem = msg.sender;
        r.gravadoEm = uint64(block.timestamp);
        totalGravados += 1;

        emit ReciboGravado(
            lote, sacas, classificacao, msg.sender
        );
        return r;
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

    function _confere(
        uint32 lote,
        Recibo storage r,
        uint32 sacas,
        string calldata classificacao
    ) private view {
        bool mesmaClasse =
            keccak256(bytes(r.classificacao)) ==
            keccak256(bytes(classificacao));
        if (r.sacas != sacas || !mesmaClasse) {
            revert ReciboDivergente(lote, r.sacas, sacas);
        }
    }
}
