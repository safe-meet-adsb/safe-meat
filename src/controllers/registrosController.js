var registrosModel = require("../models/registrosModel");

function buscarRegistros(req, res) {
    var fkEmpresa = Number(req.query.id);

    if (!Number.isInteger(fkEmpresa) || fkEmpresa <= 0) {
        res.status(400).send("Empresa inválida!");
        
    } else {

        registrosModel.buscarRegistros(fkEmpresa)
            .then(function (resultado) {

                res.status(200).json(resultado);

            }).catch(function (erro) {

                console.log(erro);
                res.status(500).json(erro.sqlMessage);

            });

    }
}

module.exports = { buscarRegistros };
