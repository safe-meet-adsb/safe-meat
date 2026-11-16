const { resolve } = require('path');
var client = require('../config/jira');

async function criarTask(req, res) {
    // campos para requisição
    var titulo = req.body.titulo;
    var tipo = req.body.tipo;

    // este é o body que o jira espera receber
    var novaTask = {
        fields: {
            summary: titulo,
            issuetype: { name: tipo },
            project: { key: 'KAN' },
            description: {
                type: 'doc',
                version: 1,
                content: [{
                    type: 'paragraph',
                    content: [{
                        type: 'text',
                        text: "desc"
                    }]
                }]
            }
        }
    }

    // aqui eu crio o issue para o jira
    var result = await new Promise((resolve, reject) => {
        client.issues.createIssue(novaTask, (error, issue) => {
            if (error) {
                reject(error);
            } else {
                resolve(issue);
            }
        });
    });

    // envia a requisição para o jira
    res.status(201).json({
        success: true,
        data: result
    })
}

module.exports = { criarTask };