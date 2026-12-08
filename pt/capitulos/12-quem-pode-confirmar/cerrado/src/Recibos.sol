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

    event ArmazemAutorizado(
        address indexed armazem,
        bool autorizado
    );

    error NaoAutorizado(address quem);
    error LoteZero();
    error SacasZero();
    error ClassificacaoVazia();
    error ReciboDivergente(
        uint32 lote,
        uint32 sacasGravadas,
        uint32 sacasNovas
    );

    address public immutable cooperativa;
    mapping(address => bool) public armazens;
    mapping(uint32 => Recibo) recibos;
    uint32 public totalGravados;

    modifier soCooperativa() {
        if (msg.sender != cooperativa) {
            revert NaoAutorizado(msg.sender);
        }
        _;
    }

    modifier soArmazem() {
        if (!armazens[msg.sender]) {
            revert NaoAutorizado(msg.sender);
        }
        _;
    }

    constructor(address armazem) {
        cooperativa = msg.sender;
        armazens[armazem] = true;
        emit ArmazemAutorizado(armazem, true);
    }

    function autorizar(address armazem, bool sim)
        external
        soCooperativa
    {
        armazens[armazem] = sim;
        emit ArmazemAutorizado(armazem, sim);
    }

    function confirmar(
        uint32 lote,
        uint32 sacas,
        string calldata classificacao
    ) external soArmazem returns (Recibo memory) {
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
        // segundos cabem em uint64 por bilhões de anos
        // forge-lint: disable-next-line(unsafe-typecast)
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
