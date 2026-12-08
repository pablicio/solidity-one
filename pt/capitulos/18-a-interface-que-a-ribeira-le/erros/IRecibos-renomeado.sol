// SPDX-License-Identifier: MIT
pragma solidity 0.8.38;

/// @title O que a Ribeira e a cooperativa leem do recibo
/// @notice Um lote tem um recibo. A Ribeira paga cada
/// ReciboGravado uma vez; nenhum outro aviso é pagamento.
interface IRecibos {
    enum Estado {
        Inexistente,
        Gravado,
        Retificado
    }

    struct Recibo {
        Estado estado;
        uint32 sacas;
        uint48 gravadoEm;
        address armazem;
        string classificacao;
    }

    /// @notice A primeira confirmação de um lote.
    event ReciboConfirmado(
        uint32 indexed lote,
        uint32 sacas,
        string classificacao,
        address indexed armazem
    );

    /// @notice A mesma confirmação, de novo. Não é pagamento.
    event ConfirmacaoRepetida(
        uint32 indexed lote,
        address indexed armazem
    );

    /// @notice Correção feita pela cooperativa, uma vez.
    /// Gera ajuste pela diferença, não pagamento.
    event ReciboRetificado(
        uint32 indexed lote,
        uint32 sacasAntes,
        uint32 sacasDepois,
        string motivo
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
    error MotivoVazio();
    error NaoRetificavel(uint32 lote, Estado estado);

    /// @notice Confirma um lote. Na segunda vez, devolve o
    /// recibo gravado e emite ConfirmacaoRepetida.
    /// @param lote Número do lote, diferente de zero.
    /// @param sacas Sacas liberadas, diferente de zero.
    /// @param classificacao Código do laboratório, sem acento.
    /// @return O recibo gravado.
    function confirmar(
        uint32 lote,
        uint32 sacas,
        string calldata classificacao
    ) external returns (Recibo memory);

    /// @notice O recibo do lote; Inexistente se não houver.
    function recibo(uint32 lote)
        external
        view
        returns (Recibo memory);
}
