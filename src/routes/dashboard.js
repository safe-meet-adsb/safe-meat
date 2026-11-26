var express = require("express");
var router = express.Router();

var dashboardController = require("../controllers/dashboardController");

router.get("/buscarDadosOverview", function (req, res) {
  dashboardController.buscarDadosOverview(req, res);
})

router.get('/buscarDadosAmbiente', function(req, res){
  dashboardController.buscarDadosKpiAmbientes(req, res)
})

module.exports = router;