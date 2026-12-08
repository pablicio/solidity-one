// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

import {IRecibos} from "./IRecibos.sol";

/// @title Recibos de lote da Cooperativa Cerrado Alto
/// @notice Um lote tem um recibo. A segunda confirmação
/// devolve o recibo gravado e não grava outro.
contract Recibos is IRecibos {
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
        if (r.estado != Estado.Inexistente) {
            _confere(lote, r, sacas, classificacao);
            emit ConfirmacaoRepetida(lote, msg.sender);
            return r;
        }

        r.estado = Estado.Gravado;
        r.sacas = sacas;
        r.classificacao = classificacao;
        r.armazem = msg.sender;
        // segundos cabem em uint48 por milhões de anos
        // forge-lint: disable-next-line(unsafe-typecast)
        r.gravadoEm = uint48(block.timestamp);
        totalGravados += 1;

        emit ReciboConfirmado(
            lote, sacas, classificacao, msg.sender
        );
        return r;
    }

    function retificar(
        uint32 lote,
        uint32 sacas,
        string calldata motivo
    ) external soCooperativa {
        Recibo storage r = recibos[lote];
        if (r.estado != Estado.Gravado) {
            revert NaoRetificavel(lote, r.estado);
        }
        require(sacas != 0, SacasZero());
        require(bytes(motivo).length != 0, MotivoVazio());

        uint32 antes = r.sacas;
        r.sacas = sacas;
        r.estado = Estado.Retificado;

        emit ReciboRetificado(lote, antes, sacas, motivo);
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
        return recibos[lote].estado != Estado.Inexistente;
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
