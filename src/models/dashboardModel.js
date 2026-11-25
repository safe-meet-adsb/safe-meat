var database = require("../database/config")

function buscarKpi(fkEmpresa) {
    var instrucaoSql = `
        SELECT
            COUNT(*) AS total,
            SUM(l.temperatura BETWEEN 0.5 AND 3.5 AND l.umidade BETWEEN 87 AND 93) AS ideais,
            SUM(l.temperatura < 0 OR l.temperatura > 4
                OR l.umidade < 85 OR l.umidade > 95) AS criticos,
            COUNT(*)
            - SUM(l.temperatura BETWEEN 0.5 AND 3.5 AND l.umidade BETWEEN 87 AND 93)
            - SUM(l.temperatura < 0 OR l.temperatura > 4
                    OR l.umidade < 85 OR l.umidade > 95) AS atencao
        FROM ambiente a
        JOIN sensor s ON s.fk_ambiente = a.id
        JOIN leitura_sensor l ON l.fk_sensor = s.id
        WHERE a.fk_empresa = ${fkEmpresa}
        AND l.data_hora = (SELECT MAX(data_hora)
                            FROM leitura_sensor
                            WHERE fk_sensor = s.id);
    `;
    return database.executar(instrucaoSql);
}

function buscarAlertaAmbiente(fkEmpresa) {
    var instrucaoSql = `
        SELECT
            am.nome AS ambiente,
            COUNT(*) AS total_alertas
            FROM alerta a 
            JOIN leitura_sensor l
            ON a.fk_leitura_sensor = l.id
            JOIN sensor s
            ON s.id = l.fk_sensor 
            JOIN ambiente am
            ON am.id = s.fk_ambiente
            WHERE am.fk_empresa = ${fkEmpresa}
            AND DATEDIFF(NOW(), l.data_hora) < 7
            AND a.nivel_severidade = 'Crítico - Quebra de Frio'
        GROUP BY am.nome, am.id
        ORDER BY total_alertas DESC
        LIMIT 5;
    `;
    return database.executar(instrucaoSql);
}

function buscarAlertaHorario(fkEmpresa) {
    var instrucaoSql = `
        SELECT
            HOUR(l.data_hora)AS horario,
            COUNT(*) AS total_alertas
            FROM alerta a 
            JOIN leitura_sensor l
            ON a.fk_leitura_sensor = l.id
            JOIN sensor s
            ON s.id = l.fk_sensor 
            JOIN ambiente am
            ON am.id = s.fk_ambiente
            WHERE am.fk_empresa = ${fkEmpresa}
            AND DATEDIFF(NOW(), l.data_hora) < 7
            AND a.nivel_severidade = 'Crítico - Quebra de Frio'
        GROUP BY HOUR(l.data_hora)
        ORDER BY total_alertas DESC, horario
        LIMIT 5;
    `;
    return database.executar(instrucaoSql);
}



module.exports = {
    buscarKpi,
    buscarAlertaAmbiente,
    buscarAlertaHorario
};