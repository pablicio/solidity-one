// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.7.6;

// Recibo de lote da Cooperativa Cerrado Alto.
// Fabio Dutra, marco de 2021.
contract ReciboLote {
    uint constant NENHUM = uint(-1);

    struct Recibo {
        uint lote;
        uint sacas;
        string classificacao;
        address armazem;
        uint quando;
    }

    address public dono;
    Recibo[] public recibos;

    event Confirmado(
        uint indexed lote,
        uint sacas,
        uint indice
    );

    constructor() {
        dono = msg.sender;
    }

    function confirmar(
        uint lote,
        uint sacas,
        string memory classificacao
    ) public {
        require(msg.sender == dono, "so o dono");
        recibos.push(Recibo(
            lote,
            sacas,
            classificacao,
            msg.sender,
            block.timestamp
        ));
        emit Confirmado(lote, sacas, recibos.length - 1);
    }

    // para o relatorio da Ribeira
    function ultimoIndice(uint lote)
        public view returns (uint)
    {
        for (uint i = recibos.length; i > 0; i--) {
            if (recibos[i - 1].lote == lote) return i - 1;
        }
        return NENHUM;
    }

    function pesoKg(uint i) public view returns (uint) {
        return recibos[i].sacas * 60;
    }

    function total() public view returns (uint) {
        return recibos.length;
    }
}
