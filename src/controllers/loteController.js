var loteModel = require("../models/loteModel");

function cadastrar(req, res) {
    var placa = req.body.placaServer;
    var origem = req.body.origemServer;
    var destino = req.body.destinoServer;

    // Faça as validações dos valores
    if (placa == undefined) {
        res.status(400).send("Seu placa está undefined!");
    } else if (origem == undefined) {
        res.status(400).send("Seu origem está undefined!");
    } else if (destino == undefined) {
        res.status(400).send("Sua destino está undefined!");
    } else {

        loteModel.cadastrar(placa, origem, destino)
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
    loteModel.listar().then((resultado) => {
        res.status(200).json(resultado);
    });
}

module.exports = {
    cadastrar,
    listar
}