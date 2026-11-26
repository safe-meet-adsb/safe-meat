var database = require("../database/config")

// Coloque os mesmos parâmetros aqui. Vá para a var instrucaoSql
function cadastrar(placa, origem, destino) {

    var instrucaoSql = `

        INSERT INTO viagem (origem, destino, fk_veiculo)
        SELECT '${origem}', '${destino}', id
        FROM veiculo
        WHERE placa_veiculo = '${placa}';
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);

    return database.executar(instrucaoSql);
}

function listar() {
    var instrucaoSql = `SELECT id, placa_veiculo FROM veiculo`;

    return database.executar(instrucaoSql);
}


module.exports = {
    cadastrar,
    listar
};