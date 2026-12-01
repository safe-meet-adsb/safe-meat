var database = require("../database/config");

function buscarRegistros(fkEmpresa) {
    var instrucaoSql = `
        SELECT 
        a.id,
        a.nome, a.tipo_ambiente, l.data_hora,
               l.temperatura, l.umidade,
               CASE
                   WHEN l.temperatura < 0 OR l.temperatura > 4
                   OR l.umidade < 85 OR l.umidade > 95
                   THEN 'Crítico'
                   WHEN l.temperatura BETWEEN 0.5 AND 3.5
                   AND l.umidade BETWEEN 87 AND 93
                   THEN 'Ideal'
                   ELSE 'Atenção'
               END status
        FROM ambiente a
        JOIN sensor s ON a.id = s.fk_ambiente
        JOIN leitura_sensor l ON s.id = l.fk_sensor
        WHERE a.fk_empresa = ${fkEmpresa}
        AND l.data_hora = (
            SELECT MAX(data_hora)
            FROM leitura_sensor
            WHERE fk_sensor = s.id
        )
        ORDER BY l.data_hora DESC;
    `;
    return database.executar(instrucaoSql);
}

module.exports = { buscarRegistros };
