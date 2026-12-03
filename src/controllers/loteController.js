var loteModel = require("../models/loteModel");

function cadastrar(req, res) {
    var fk_veiculo = req.body.idVeiculoVincular;
    var origem = req.body.origemServer;
    var destino = req.body.destinoServer;
    var lote = req.body.loteServer;

    // Faça as validações dos valores
    if (fk_veiculo == undefined) {
        res.status(400).send("placa está undefined!");
    } else if (origem == undefined) {
        res.status(400).send("origem está undefined!");
    } else if (destino == undefined) {
        res.status(400).send("destino está undefined!");
    } else if (lote == undefined) {
        res.status(400).send("lote está undefined!");
    } else {

        loteModel.cadastrar(fk_veiculo, origem, destino, lote)
            .then(
                function (resultado) {
                    res.json(resultado);
                }
            ).catch(
                function (erro) {
                    console.log(erro);
                    console.log(
                        "\nHouve um erro ao realizar o cadastro! Erro: ",
                        erro.sqlMessage
                    );
                    res.status(500).json(erro.sqlMessage);
                }
            );
    }
}

function listar(req, res) {

    var fkEmpresa = req.params.fkEmpresa;

    loteModel.listar(fkEmpresa).then((resultado) => {
        res.status(200).json(resultado);
    });
}

function listarLotes(req, res) {

    var fkEmpresa = req.params.fkEmpresa;

    loteModel.listarLotes(fkEmpresa).then((resultado) => {
        res.status(200).json(resultado);
    });
}

function buscarViagens(req, res) {

    var fkEmpresa = req.params.fkEmpresa;

    loteModel.buscarViagens(fkEmpresa).then((resultado) => {
        res.status(200).json(resultado);
    });
}



//Para registrar e exibir os lotes

function registrar(req, res) {
    var codigo = req.body.codigoServer;
    var ambienteAtual = req.body.ambienteAtualServer;
    var peso = req.body.pesoServer;
    var loteOrigem = req.body.loteOrigemServer;
    var ambienteOrigem = null;

    if (codigo == undefined) {
        res.status(400).send("codigo está undefined!");
    } else if (ambienteAtual == undefined) {
        res.status(400).send("ambienteAtual está undefined!");
    } else if (peso == undefined) {
        res.status(400).send("peso está undefined!");
    } else if (loteOrigem === undefined) {
        res.status(400).send("loteOrigem está undefined!");
    } else {

        loteModel.registrar(codigo, ambienteAtual, peso, loteOrigem)
            .then(
                function (resultado) {
                    var idLote = resultado.insertId;
                    loteModel.registrarMovimentacao(idLote, ambienteOrigem, ambienteAtual)
                    res.json(resultado);
                }
            ).catch(
                function (erro) {
                    console.log(erro);
                    console.log(
                        "\nHouve um erro ao realizar o registro! Erro: ",
                        erro.sqlMessage
                    );
                    res.status(500).json(erro.sqlMessage);
                }
            );
    }
}

function transferirLote(req, res) {
    var destino = req.body.idDestino;
    var origem = req.body.idOrigem;
    var idLote = req.body.idLote;

    if (destino == undefined) {
        res.status(400).send("destino está undefined!");
    } else if (origem == undefined) {
        res.status(400).send("origem está undefined!");
    } else if (idLote == undefined) {
        res.status(400).send("peso está undefined!");
    } else {

        loteModel.transferirLote(origem, destino, idLote)
            .then(
                function (resultado) {
                    return loteModel.atualizarAmbienteLote(destino, idLote);
                }
            ).then(function (resultado) {

                res.json(resultado);

            }).catch(
                function (erro) {
                    console.log(erro);
                    console.log(
                        "\nHouve um erro ao realizar a transferência! Erro: ",
                        erro.sqlMessage
                    );
                    res.status(500).json(erro.sqlMessage);
                }
            );
    }
}

function exibir(req, res) {
    loteModel.exibir().then((resultado) => {
        res.status(200).json(resultado);
    });
}

function excluir(req, res) {

    var idLote = req.body.idLoteExcluir;

    loteModel.excluirLote(idLote).then((resultado) => {
        res.status(200).json(resultado);
    });
}

function listarMovimentacaoLote(req, res) {
    var fkEmpresa = req.params.fkEmpresa;
    loteModel.listarMovimentacaoLote(fkEmpresa).then((resultado) => {
        res.status(200).json(resultado);
    });
}

function exibirAmbientes(req, res) {

    var fkEmpresa = req.params.fkEmpresa;

    loteModel.exibirAmbientes(fkEmpresa).then((resultado) => {
        res.status(200).json(resultado);
    });
}

function carregarLotes(req, res) {
    var idAmbiente = req.params.idAmbiente;

    loteModel.carregarLotes(idAmbiente).then((resultado) => {
        res.status(200).json(resultado);
    });
}

function carregarAmbientesDisponiveis(req, res) {
    var fkEmpresa = req.params.fkEmpresa;

    loteModel.carregarAmbientesDisponiveis(fkEmpresa).then((resultado) => {
        res.status(200).json(resultado);
    });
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
    carregarLotes,
    carregarAmbientesDisponiveis,
    transferirLote,
    excluir
}
