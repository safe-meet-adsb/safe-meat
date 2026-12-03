var express = require("express");
var router = express.Router();

var loteController = require("../controllers/loteController");

//Recebendo os dados do html e direcionando para a função cadastrar de loteController.js
router.post("/cadastrar", function (req, res) {
    loteController.cadastrar(req, res);
})

router.get("/listar/:fkEmpresa", function (req, res) {
    loteController.listar(req, res);
});

router.get("/listarLotes/:fkEmpresa", function (req, res) {
    loteController.listarLotes(req, res);
});

router.get("/carregarLotes/:idAmbiente", function (req, res) {
    loteController.carregarLotes(req, res);
});

router.get("/carregarAmbientesDisponiveis/:fkEmpresa", function (req, res) {
    loteController.carregarAmbientesDisponiveis(req, res);
});

router.get("/exibirAmbientes/:fkEmpresa", function (req, res) {
    loteController.exibirAmbientes(req, res);
});

router.get("/buscarViagens/:fkEmpresa", function (req, res) {
    loteController.buscarViagens(req, res);
});

//Para registrar e exibir os lotes
router.post("/registrar", function (req, res) {
    loteController.registrar(req, res);
});

router.post("/transferirLote", function (req, res) {
    loteController.transferirLote(req, res);
});

router.get("/exibir", function (req, res) {
    loteController.exibir(req, res);
});

router.put("/excluir", function (req, res) {
    loteController.excluir(req, res);
});

router.get("/listarMovimentacaoLote/:fkEmpresa", function (req, res) {
    loteController.listarMovimentacaoLote(req, res);
});

module.exports = router;