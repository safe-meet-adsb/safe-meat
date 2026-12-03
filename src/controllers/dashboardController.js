var dashboardModel = require("../models/dashboardModel");

function buscarDadosOverview(req, res) {

    var fkEmpresa = req.query.id;

    if (fkEmpresa == undefined) {
        res.status(400).send("Sua fkEmpresa está undefined!");
    } else {

        Promise.all([
            dashboardModel.buscarKpi(fkEmpresa),
            dashboardModel.buscarAlertaAmbiente(fkEmpresa),
            dashboardModel.buscarAlertaHorario(fkEmpresa)
        ])

            .then(
                function (resultados) {
                    res.status(200).json({
                        kpis: resultados[0][0],
                        ambientes: resultados[1],
                        horarios: resultados[2]
                    });
                }
            ).catch(
                function (erro) {
                    console.log(erro);
                    console.log(
                        "\nHouve um erro ao obter os dados! Erro: ",
                        erro.sqlMessage
                    );
                    res.status(500).json(erro.sqlMessage);
                }
            );
    }
}

function buscarDadosAmbientes(req, res) {
    var fkAmbiente = req.query.id_ambiente
    var fkEmpresa = req.query.id;

    if (fkEmpresa == undefined) {
        res.status(400).send('Sua FkEmpresa está undefined')
    } else if(fkAmbiente == undefined){
        res.statuslote(400).send('Sua FkAmbiente está undefined')
    }else {
        Promise.all([
            dashboardModel.buscarKpiAmbientes(fkEmpresa, fkAmbiente),
            dashboardModel.buscarQtdAlertasPorAmbiente(fkAmbiente, fkEmpresa),
            dashboardModel.buscarMedidasPorHoraDuranteDia(fkAmbiente, fkEmpresa)
        ])

            .then(function (resultados) {
                res.status(200).send({
                    kpis: resultados[0],
                    ambientes: resultados[1],
                    medidas: resultados[2]
                })
            }).catch(function (erro) {
                console.log(erro);
                console.log(
                    "\nHouve um erro ao obter os dados! Erro: ",
                    erro.sqlMessage
                );
                res.status(500).json(erro.sqlMessage);
            })
    }
}


module.exports = {
    buscarDadosOverview,
    buscarDadosAmbientes
}