var registrosModel = require("../models/registrosModel");

function buscarRegistros(req, res) {
     var fkEmpresa = req.query.id;

    if (fkEmpresa == undefined) {
        res.status(400).send("Sua fkEmpresa está undefined!");
    }else {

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
