var chamadoController = require('../controllers/chamadoController');
var express = require('express');
var router = express.Router();

router.post('/', function (req, res) {
    chamadoController.criarTask(req, res);
})

module.exports = router;