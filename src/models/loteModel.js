// const { registrar, exibir } = require("../controllers/loteController");
var database = require("../database/config")

// Coloque os mesmos parâmetros aqui. Vá para a var instrucaoSql
function cadastrar(fk_veiculo, origem, destino, lote) {

    var instrucaoSql = `

        INSERT INTO viagem (origem, destino, fk_veiculo, lote) VALUES
    ('${origem}', '${destino}', ${fk_veiculo}, '${lote}');
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);

    return database.executar(instrucaoSql);
}

// fazendo listagem dos IDs e placas dos veiculos ja cadastrados
function listar(fkEmpresa) {
    var instrucaoSql = `SELECT v.id, v.placa_veiculo FROM veiculo v
                        JOIN ambiente a 
                        ON a.fk_veiculo = v.id
                        WHERE a.fk_empresa = ${fkEmpresa};`;

    return database.executar(instrucaoSql);
}

function listarLotes(fkEmpresa) {
    var instrucaoSql = `SELECT l.id, l.codigo FROM lote l
                        JOIN ambiente a
                        ON a.id = l.fk_ambiente_atual
                        WHERE a.fk_empresa = ${fkEmpresa}
                        AND status = 1;`;

    return database.executar(instrucaoSql);
}


function buscarViagens(fkEmpresa) {
    var instrucaoSql = `SELECT v.placa_veiculo, 
                        vi.origem, 
                        vi.destino,  
                        vi.lote, 
                        DATE_FORMAT(vi.data_hora, '%d/%m/%Y') AS data_hora 
                        FROM viagem vi
                        JOIN veiculo v
                        ON v.id = vi.fk_veiculo
                        JOIN ambiente a
                        ON a.fk_veiculo = v.id
                        WHERE a.fk_empresa = ${fkEmpresa}
                        ORDER BY data_hora DESC;`;

    return database.executar(instrucaoSql);
}

// LOTES 

// Listando todas asa movimentações de lotes de uma empresa
function listarMovimentacaoLote(fkEmpresa){
    var instrucaoSql= `SELECT 
        l.codigo AS lote,
        IFNULL(ao.nome, 'Ambiente de Origem -->' ) AS origem,
        ad.nome AS destino,
        DATE_FORMAT(m.data_hora, '%d/%m/%Y') AS data_movimentacao
        FROM movimentacao_lote m 
        JOIN lote l 
        ON l.id = m.fk_lote
        LEFT JOIN ambiente ao 
        ON ao.id = m.fk_ambiente_origem
        JOIN ambiente ad
        ON ad.id = m.fk_ambiente_destino
        WHERE ad.fk_empresa = ${fkEmpresa}
        ORDER BY m.data_hora DESC;
    `;

    return database.executar(instrucaoSql);
}

// function registrar(codigo, ambienteAtual, peso, loteOrigem) {

//     var instrucaoSql = `

//         INSERT INTO lote (codigo, fk_ambiente_atual, peso, fk_lote_origem)
//         SELECT '${codigo}', ambiente.id, ${peso}, origem.id
//         FROM ambiente
//         LEFT JOIN lote AS origem
//             ON origem.codigo = '${loteOrigem}'
//         WHERE ambiente.nome = '${ambienteAtual}';
//     `;

//     console.log("Executando a instrução SQL: \n" + instrucaoSql);

//     return database.executar(instrucaoSql);
// }

function registrar(codigo, ambienteAtual, peso, loteOrigem) {

    var instrucaoSql = `

        INSERT INTO lote (codigo, fk_ambiente_atual, peso, fk_lote_origem) VALUES
        ('${codigo}', ${ambienteAtual}, ${peso}, ${loteOrigem});
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);

    return database.executar(instrucaoSql);
}

function registrarMovimentacao(idLote, ambienteOrigem, ambienteAtual) {

    var instrucaoSql = `

        INSERT INTO movimentacao_lote (fk_lote, fk_ambiente_origem, fk_ambiente_destino) VALUES
        (${idLote}, ${ambienteOrigem}, ${ambienteAtual});
    `;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);

    return database.executar(instrucaoSql);
}

function exibir() {
    var instrucaoSql = `SELECT id, codigo FROM lote;`;
    //ADICIONAR QUERY CORRETA

    return database.executar(instrucaoSql);
}

function exibirAmbientes(fkEmpresa) {
    var instrucaoSql = `SELECT a.id, a.nome, a.tipo_ambiente
                        FROM ambiente a 
                        JOIN empresa e
                        ON a.fk_empresa = e.id
                        WHERE e.id = ${fkEmpresa}
                        AND a.tipo_ambiente NOT LIKE 'G%' AND a.tipo_ambiente NOT LIKE 'T%';`;

    return database.executar(instrucaoSql);
}

function carregarLotes(idAmbiente){
    var instrucaoSql = `SELECT id, codigo, DATE_FORMAT(data_cadastro, '%d/%m/%Y') AS data
                        FROM lote
                        WHERE fk_ambiente_atual = ${idAmbiente}
                        AND status = 1;`;
    return database.executar(instrucaoSql);
}

function excluirLote(idLote){
    var instrucaoSql = `UPDATE lote SET status = 0 WHERE id = ${idLote}`;
    return database.executar(instrucaoSql);
}

function carregarAmbientesDisponiveis(fkEmpresa){
    var instrucaoSql = `SELECT id, nome 
                        FROM ambiente
                        WHERE fk_empresa = ${fkEmpresa};`;
    return database.executar(instrucaoSql);
}

function transferirLote(origem, destino, idLote){
    var instrucaoSql = `INSERT INTO movimentacao_lote (fk_ambiente_origem, fk_ambiente_destino, fk_lote) VALUES
                        (${origem}, ${destino}, ${idLote});
                        `;
    return database.executar(instrucaoSql);
}

function atualizarAmbienteLote(destino, idLote){
    var instrucaoSql = `UPDATE lote SET fk_ambiente_atual = ${destino}
                        WHERE id = ${idLote};
                        `;
    return database.executar(instrucaoSql);
}


module.exports = {
    cadastrar,
    listar,
    registrar,
    exibir,
    listarMovimentacaoLote,
    listarLotes,
    buscarViagens,
    exibirAmbientes,
    registrarMovimentacao,
    carregarLotes,
    carregarAmbientesDisponiveis,
    transferirLote,
    atualizarAmbienteLote,
    excluirLote
};