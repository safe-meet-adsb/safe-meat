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
            COUNT(DISTINCT DATE_FORMAT(l.data_hora, '%Y-%m-%d %H:%i')) AS total_alertas
        FROM leitura_sensor l
        JOIN sensor s ON s.id = l.fk_sensor
        JOIN ambiente am ON am.id = s.fk_ambiente
        WHERE am.fk_empresa = ${fkEmpresa}
        AND DATEDIFF(NOW(), l.data_hora) < 7
        AND (l.temperatura < 0 OR l.temperatura > 4
            OR l.umidade < 85 OR l.umidade > 95)
        GROUP BY am.id, am.nome
        ORDER BY total_alertas DESC
    LIMIT 5;
    `;
    return database.executar(instrucaoSql);
}

function buscarAlertaHorario(fkEmpresa) {
    var instrucaoSql = `
       SELECT
            HOUR(l.data_hora) AS horario,
            COUNT(DISTINCT DATE_FORMAT(l.data_hora, '%Y-%m-%d %H:%i')) AS total_alertas
        FROM leitura_sensor l
        JOIN sensor s ON s.id = l.fk_sensor
        JOIN ambiente am ON am.id = s.fk_ambiente
        WHERE am.fk_empresa = ${fkEmpresa}
        AND DATEDIFF(NOW(), l.data_hora) < 7
        AND (l.temperatura < 0 OR l.temperatura > 4
            OR l.umidade < 85 OR l.umidade > 95)
        GROUP BY HOUR(l.data_hora)
        ORDER BY total_alertas DESC, horario
        LIMIT 5;
    `;
    return database.executar(instrucaoSql);
}

function buscarKpiAmbientes(fkEmpresa, fkAmbiente) {
    var instrucaoSql = `
        SELECT
        ROUND(temperatura, 2) AS temperatura_media,
        ROUND(umidade, 2) AS umidade_media,
        a.fk_empresa -- deixei a fk_empresa para controle no bd, no back n precisa
        FROM leitura_sensor AS l
        JOIN sensor AS s
        ON l.fk_sensor = s.id
        JOIN ambiente AS a
        ON s.fk_ambiente = a.id
        AND fk_ambiente = ${fkAmbiente} AND a.fk_empresa = ${fkEmpresa}
        ORDER BY data_hora DESC
        LIMIT 1;`

    return database.executar(instrucaoSql)
}

function buscarQtdAlertasPorAmbiente(fkAmbiente, fkEmpresa) {
    var instrucaoSql = `
        SELECT
            am.nome AS ambiente,
            COUNT(DISTINCT DATE_FORMAT(l.data_hora, '%Y-%m-%d %H:%i')) AS minutos_criticos
        FROM leitura_sensor l
        JOIN sensor s ON s.id = l.fk_sensor
        JOIN ambiente am ON am.id = s.fk_ambiente
        WHERE am.fk_empresa = ${fkEmpresa}
        AND am.id = ${fkAmbiente}
        AND l.data_hora >= NOW() - INTERVAL 24 HOUR
        AND (
            l.temperatura < 0
            OR l.temperatura > 4
            OR l.umidade < 85
            OR l.umidade > 95
        )
        GROUP BY am.id, am.nome;
    `;

    return database.executar(instrucaoSql);
}

function buscarMedidasPorHoraDuranteDia(fkAmbiente, fkEmpresa) {
    var instrucaoSql = `
        SELECT
            ROUND(AVG(l.temperatura), 2) AS temperatura_media,
            ROUND(AVG(l.umidade), 2) AS umidade_media,
            DATE(l.data_hora) AS data,
            HOUR(l.data_hora) AS horario,
            a.fk_empresa
        FROM leitura_sensor AS l
        JOIN sensor AS s
            ON l.fk_sensor = s.id
        JOIN ambiente AS a
            ON s.fk_ambiente = a.id
        WHERE
            a.fk_empresa = ${fkEmpresa}
            AND a.id = ${fkAmbiente}
            AND l.data_hora >= NOW() - INTERVAL 24 HOUR
            AND l.data_hora <= NOW()
        GROUP BY
            DATE(l.data_hora),
            HOUR(l.data_hora),
            a.fk_empresa
        ORDER BY
            data,
            horario;
    `;

    return database.executar(instrucaoSql);
}

module.exports = {
    // dashboard principal
    buscarKpi,
    buscarAlertaAmbiente,
    buscarAlertaHorario,
    // tela ambientes
    buscarKpiAmbientes,
    buscarQtdAlertasPorAmbiente,
    buscarMedidasPorHoraDuranteDia
};