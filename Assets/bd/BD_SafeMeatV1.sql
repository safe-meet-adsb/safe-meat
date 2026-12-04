CREATE DATABASE SafeMeat;

USE SafeMeat;

-- ATENÇÃO!!!!! Os dados cadastrados não são verdadeiros, apenas para testes e estudos

-- 1. CADASTRO DA EMPRESA / MARCA : receber dados da empresa /  marca que vai comprar nosso produto

CREATE TABLE empresa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo_ativacao CHAR(8) NOT NULL UNIQUE,
    razao_social VARCHAR(100) NOT NULL,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj CHAR(18) NOT NULL UNIQUE,
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Inserção das empresas
INSERT INTO empresa (codigo_ativacao, razao_social, nome_fantasia, cnpj) VALUES
    ('SAFE0001', 'SafeMeat Tecnologia Ltda', 'SafeMeat', '12.345.678/0001-90'),
    ('SAFE0002', 'Frigorifico Boi Forte Ltda', 'Boi Forte', '23.456.789/0001-01'),
    ('SAFE0003', 'Carnes Premium Ltda', 'Carnes Premium', '34.567.890/0001-12');


-- 2. CADASTRO DE USUÁRIOS E ACESSOS : cadastro de usuários da dashboard

CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(64) NOT NULL,
    fk_empresa INT NOT NULL,
    CONSTRAINT fk_usuario_empresa FOREIGN KEY (fk_empresa) REFERENCES empresa(id)
);

-- inserção usuarios
INSERT INTO usuario (nome, email, senha, fk_empresa)VALUES
    ('Lucas Santos', 'lucas@exemplo.com', 'hash_teste_001', 1),
    ('Gustavo Souza', 'gustavo@exemplo.com', 'hash_teste_002', 1),
    ('Davi Santos', 'davi@exemplo.com', 'hash_teste_003', 2),
    ('Raquel Oliveira', 'raquel@exemplo.com', 'hash_teste_004', 3);

-- 3. CADASTRO DE MERCADO : (Onde a mercadoria será entregue)

CREATE TABLE mercado (
    id INT PRIMARY KEY AUTO_INCREMENT,
    razao_social VARCHAR(100) NOT NULL,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj CHAR(18) NOT NULL UNIQUE,
	fk_matriz INT NULL,
    CONSTRAINT fk_matriz_filial FOREIGN KEY (fk_matriz) REFERENCES mercado(id)
);

-- inserção dos mercados
INSERT INTO mercado (razao_social, nome_fantasia, cnpj, fk_matriz) VALUES
    ('Mercado Central Ltda', 'Mercado Central', '45.678.901/0001-23', NULL),
    ('Supermercado Boa Compra Ltda', 'Boa Compra', '56.789.012/0001-34', NULL),
    ('Mercado Central Filial Ltda', 'Mercado Central - Filial 02', '45.678.901/0002-04', 1);


-- 4. CADASTRO DE ENDEREÇOS : cadastro de endereço do usuário final

CREATE TABLE endereco (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cep CHAR(8) NOT NULL,
    logradouro VARCHAR(100) NOT NULL,
    numero INT NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado CHAR(2) NOT NULL,
    fk_empresa INT NULL UNIQUE,
    fk_mercado INT NULL,
    CONSTRAINT fk_empresa_endereco FOREIGN KEY (fk_empresa) REFERENCES empresa(id),
    CONSTRAINT fk_mercado_endereco FOREIGN KEY (fk_mercado) REFERENCES mercado(id)
);

-- inserção endereços
INSERT INTO endereco (cep, logradouro, numero, bairro, cidade, estado, fk_empresa, fk_mercado) VALUES
    ('09400000', 'Rua das Carnes', 100, 'Centro', 'Ribeirão Pires', 'SP', 1, NULL),
    ('09010000', 'Avenida Industrial', 250, 'Centro', 'Santo André', 'SP', 2, NULL),
    ('09510000', 'Rua do Frigorífico', 350, 'Centro', 'São Caetano do Sul', 'SP', 3, NULL),
    ('09400010', 'Rua Principal', 500, 'Centro', 'Ribeirão Pires', 'SP', NULL, 1),
    ('09020000', 'Avenida Brasil', 700, 'Centro', 'Santo André', 'SP', NULL, 2),
    ('09400020', 'Rua das Flores', 80, 'Centro', 'Ribeirão Pires', 'SP', NULL, 3);

-- 5. REGISTRO DE OPERAÇÕES DE TRANSPORTE : Informações do transporte

CREATE TABLE veiculo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    placa_veiculo CHAR(7) NOT NULL
);

-- inserção veiculos 
INSERT INTO veiculo (placa_veiculo) VALUES
    ('ABC1D23'),
    ('DEF4G56'),
    ('GHI7J89'),
    ('JKL2M34');

-- 6. VIAGEM DOS VEICULOS 

CREATE TABLE viagem (
	id INT PRIMARY KEY AUTO_INCREMENT,
	origem VARCHAR(45) 	NOT NULL,
	destino VARCHAR(45) NOT NULL,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
	fk_veiculo INT NOT NULL,
	CONSTRAINT fk_viagem_veiculo FOREIGN KEY (fk_veiculo) REFERENCES veiculo(id)
);

-- SELECTS -> REGISTROS DE VIAGENS

CREATE VIEW registro_viagem AS
SELECT placa_veiculo, origem, destino, data_hora
FROM veiculo JOIN viagem
ON fk_veiculo = veiculo.id;

SELECT * FROM registro_viagem
WHERE data_hora >= NOW() - INTERVAL 24 HOUR; -- Últimas 24h

SELECT * FROM registro_viagem
WHERE data_hora >= NOW() - INTERVAL 7 DAY; -- Útimos 7 dias

SELECT * FROM registro_viagem
WHERE data_hora >= NOW() - INTERVAL 30 DAY; -- Útimos 30 dias



-- inserção das viagens
INSERT INTO viagem (origem, destino, fk_veiculo) VALUES
    ('Frigorífico Boi Forte', 'Mercado Central', 1),
    ('Frigorífico Boi Forte', 'Boa Compra', 2),
    ('Carnes Premium', 'Mercado Central - Filial 02', 3),
    ('Frigorífico Boi Forte', 'Centro de Distribuição', 4);

-- 7. AMBIENTES DE MONITORAMENTO (DO ARMAZÉM À GELADEIRA)

CREATE TABLE ambiente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL, -- EX : 'CAM-01', 'GELADEIRA-MERCADO-02', 'CAMARA-03'
    tipo_ambiente VARCHAR(30) NOT NULL,
    fk_empresa INT NOT NULL,
    fk_mercado INT NULL,
    fk_veiculo INT NULL,
    CONSTRAINT fk_ambiente_empresa FOREIGN KEY (fk_empresa) REFERENCES empresa(id),
    CONSTRAINT fk_ambiente_mercado FOREIGN KEY (fk_mercado) REFERENCES mercado(id),
    CONSTRAINT fk_ambiente_veiculo FOREIGN KEY (fk_veiculo) REFERENCES veiculo(id)
);

-- inserção dos ambientes 
INSERT INTO ambiente (nome, tipo_ambiente, fk_empresa, fk_mercado, fk_veiculo) VALUES
    ('CAM-01', 'Câmara fria', 1, NULL, NULL),
    ('CAM-02', 'Câmara fria', 2, NULL, NULL),
    ('GEL-01', 'Geladeira', 1, 1, NULL),
    ('GEL-02', 'Geladeira', 1, 2, NULL),
    ('TRANS-01', 'Transporte refrigerado', 1, NULL, 1),
    ('TRANS-02', 'Transporte refrigerado', 2, NULL, 2),
    ('GEL-03', 'Geladeira', 2, 3, NULL);

-- 8. DISPOSITIVO SENSOR (HARDWARE) : informações do nosso sensor

CREATE TABLE sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero_serie CHAR(12) NOT NULL UNIQUE, -- UUID ou número de série do sensor
    data_instalacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    ativo TINYINT DEFAULT 1,
    fk_ambiente INT,
    CONSTRAINT fk_ambiente_sensor FOREIGN KEY (fk_ambiente) REFERENCES ambiente(id)
);

CREATE TABLE lote (
	id INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(20) NOT NULL,
    peso DECIMAL (6,2),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    fk_lote_origem INT,
    fk_ambiente_atual INT,
    FOREIGN KEY (fk_lote_origem) REFERENCES lote (id),
    FOREIGN KEY (fk_ambiente_atual) REFERENCES ambiente (id)
);

INSERT INTO lote (codigo, peso, data_cadastro, fk_lote_origem, fk_ambiente_atual) VALUES
('LOTE-0001', 1200.50, NOW() - INTERVAL 3 DAY,  NULL, 1),
('LOTE-0002',  850.00, NOW() - INTERVAL 2 DAY,  NULL, 1),
('LOTE-0003',  640.75, NOW() - INTERVAL 5 DAY,  NULL, 3),
('LOTE-0004', 2000.00, NOW() - INTERVAL 3 DAY,  NULL, 5),
('LOTE-0005',  980.00, NOW() - INTERVAL 4 DAY,  NULL, 2),
('LOTE-0006',  500.00, NOW() - INTERVAL 2 DAY,  1,    4),  -- dividido do LOTE-0001
('LOTE-0007', 1500.00, NOW() - INTERVAL 3 DAY,  NULL, 6),
('LOTE-0008',  300.00, NOW() - INTERVAL 4 DAY,  NULL, 3);

CREATE TABLE movimentacao_lote (
	id INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    fk_lote INT NOT NULL,
    fk_ambiente_origem INT,
    fk_ambiente_destino INT,
    FOREIGN KEY (fk_lote) REFERENCES lote (id),
    FOREIGN KEY (fk_ambiente_origem) REFERENCES ambiente (id),
    FOREIGN KEY (fk_ambiente_destino) REFERENCES ambiente (id)
);

INSERT INTO movimentacao_lote (data_hora, fk_lote, fk_ambiente_origem, fk_ambiente_destino) VALUES
-- LOTE-0001
(NOW() - INTERVAL 3 DAY,  1, NULL, 1),
-- LOTE-0002
(NOW() - INTERVAL 2 DAY,  2, NULL, 1),
-- LOTE-0003: CAM-01 -> TRANS-01 -> GEL-01
(NOW() - INTERVAL 5 DAY,  3, NULL, 1),
(NOW() - INTERVAL 4 DAY,  3, 1,    5),
(NOW() - INTERVAL 3 DAY,  3, 5,    3),
-- LOTE-0004: CAM-01 -> TRANS-01
(NOW() - INTERVAL 3 DAY,  4, NULL, 1),
(NOW() - INTERVAL 8 HOUR, 4, 1,    5),
-- LOTE-0005
(NOW() - INTERVAL 4 DAY,  5, NULL, 2),
-- LOTE-0006: CAM-01 -> TRANS-01 -> GEL-02
(NOW() - INTERVAL 2 DAY,  6, NULL, 1),
(NOW() - INTERVAL 1 DAY,  6, 1,    5),
(NOW() - INTERVAL 20 HOUR, 6, 5,   4),
-- LOTE-0007: CAM-02 -> TRANS-02
(NOW() - INTERVAL 3 DAY,  7, NULL, 2),
(NOW() - INTERVAL 10 HOUR, 7, 2,   6),
-- LOTE-0008: CAM-01 -> TRANS-01 -> GEL-01
(NOW() - INTERVAL 4 DAY,  8, NULL, 1),
(NOW() - INTERVAL 70 HOUR, 8, 1,   5),
(NOW() - INTERVAL 50 HOUR, 8, 5,   3);

-- inserção dos sensores 
INSERT INTO sensor (numero_serie, ativo, fk_ambiente) VALUES
    ('SM0000000001', 1, 1),
    ('SM0000000002', 1, 2),
    ('SM0000000003', 1, 3),
    ('SM0000000004', 1, 4),
    ('SM0000000005', 1, 5),
    ('SM0000000006', 1, 6),
    ('SM0000000007', 0, 7);

-- 9. DADOS E LEITURA COLETADOS PELOS SENSORES : dados recebidos pelo sensor

CREATE TABLE leitura_sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    temperatura DECIMAL(4,2) NOT NULL, -- EM °C
    umidade DECIMAL(4,2) NOT NULL, -- EM %
    fk_sensor INT NOT NULL,
    CONSTRAINT fk_leitura_sensor FOREIGN KEY (fk_sensor) REFERENCES sensor(id)
);

-- Sensor 7 (GEL-03) está inativo e fica sem leituras de propósito

INSERT INTO leitura_sensor (data_hora, temperatura, umidade, fk_sensor) VALUES
-- Sensor 1 (CAM-01): quase tudo ideal
(NOW() - INTERVAL 5 HOUR, 2.10, 90.50, 1),
(NOW() - INTERVAL 4 HOUR, 2.50, 91.00, 1),
(NOW() - INTERVAL 3 HOUR, 3.00, 90.20, 1),
(NOW() - INTERVAL 2 HOUR, 3.40, 89.80, 1),
(NOW() - INTERVAL 1 HOUR, 4.50, 88.00, 1),
(NOW() - INTERVAL 0 HOUR, 3.20, 90.00, 1),
-- Sensor 2 (CAM-02): vários críticos
(NOW() - INTERVAL 5 HOUR, 3.50, 88.00, 2),
(NOW() - INTERVAL 4 HOUR, 5.20, 87.00, 2),
(NOW() - INTERVAL 3 HOUR, 6.80, 85.00, 2),
(NOW() - INTERVAL 2 HOUR, 7.40, 89.00, 2),
(NOW() - INTERVAL 1 HOUR, 6.50, 86.00, 2),
(NOW() - INTERVAL 0 HOUR, 4.80, 88.00, 2),
-- Sensor 3 (GEL-01): um crítico de umidade
(NOW() - INTERVAL 5 HOUR, 2.00, 92.00, 3),
(NOW() - INTERVAL 4 HOUR, 2.40, 93.00, 3),
(NOW() - INTERVAL 3 HOUR, 2.80, 94.00, 3),
(NOW() - INTERVAL 2 HOUR, 1.80, 95.50, 3),
(NOW() - INTERVAL 1 HOUR, 2.50, 98.00, 3),
(NOW() - INTERVAL 0 HOUR, 2.60, 94.00, 3),
-- Sensor 4 (GEL-02): atenção por umidade baixa
(NOW() - INTERVAL 5 HOUR, 1.50, 82.00, 4),
(NOW() - INTERVAL 4 HOUR, 2.00, 83.50, 4),
(NOW() - INTERVAL 3 HOUR, 3.80, 86.00, 4),
(NOW() - INTERVAL 2 HOUR, 4.40, 88.00, 4),
(NOW() - INTERVAL 1 HOUR, 3.00, 90.00, 4),
(NOW() - INTERVAL 0 HOUR, 2.00, 91.00, 4),
-- Sensor 5 (TRANS-01): esquenta até ficar crítico
(NOW() - INTERVAL 5 HOUR, 0.50, 91.00, 5),
(NOW() - INTERVAL 4 HOUR, 1.80, 92.00, 5),
(NOW() - INTERVAL 3 HOUR, 3.50, 90.00, 5),
(NOW() - INTERVAL 2 HOUR, 5.50, 89.00, 5),
(NOW() - INTERVAL 1 HOUR, 6.20, 88.00, 5),
(NOW() - INTERVAL 0 HOUR, 5.00, 89.00, 5),
-- Sensor 6 (TRANS-02): praticamente ideal
(NOW() - INTERVAL 5 HOUR, -0.50, 90.00, 6),
(NOW() - INTERVAL 4 HOUR, 0.80, 89.00, 6),
(NOW() - INTERVAL 3 HOUR, 1.50, 91.00, 6),
(NOW() - INTERVAL 2 HOUR, 2.20, 92.00, 6),
(NOW() - INTERVAL 1 HOUR, 2.90, 90.00, 6),
(NOW() - INTERVAL 0 HOUR, 3.10, 89.00, 6),
-- Leituras mais antigas (para os gráficos da semana)
(NOW() - INTERVAL 2 DAY, 7.10, 78.00, 2),
(NOW() - INTERVAL 2 DAY, -3.00, 90.00, 4),
(NOW() - INTERVAL 3 DAY, 6.90, 76.00, 5),
(NOW() - INTERVAL 4 DAY, 4.90, 96.00, 3),
(NOW() - INTERVAL 5 DAY, -1.00, 88.00, 1),
(NOW() - INTERVAL 6 DAY, 2.00, 98.50, 6);

-- 10. HISTÓRICO DE ALERTAS (QUEBRA DA CADEIA DO FRIO) : dados capturados pelo sensor

CREATE TABLE alerta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nivel_severidade VARCHAR(30) NOT NULL,
    CONSTRAINT chk_severidade CHECK (nivel_severidade IN ('Alerta Amarelo', 'Crítico - Quebra de Frio')),
    fk_leitura_sensor INT NOT NULL,
    CONSTRAINT fk_alerta_leitura FOREIGN KEY (fk_leitura_sensor) REFERENCES leitura_sensor(id)
);

INSERT INTO alerta (nivel_severidade, fk_leitura_sensor)
SELECT
    CASE
        WHEN temperatura < 0 OR temperatura > 4
          OR umidade < 85 OR umidade > 95
        THEN 'Crítico - Quebra de Frio'
        ELSE 'Alerta Amarelo'
    END,
    id
FROM leitura_sensor
WHERE NOT (temperatura BETWEEN 0.5 AND 3.5 AND umidade BETWEEN 87 AND 93);
    
SELECT * FROM movimentacao_lote;

-- SELECTS DA TELA OVERVIEW

-- KPIs
SELECT
    COUNT(*) AS total,
    SUM(l.temperatura BETWEEN 0 AND 4 AND l.umidade BETWEEN 85 AND 95) AS ideais,
    SUM(l.temperatura < -2 OR l.temperatura > 6
        OR l.umidade < 80 OR l.umidade > 97) AS criticos,
	COUNT(*)
      - SUM(l.temperatura BETWEEN 0 AND 4 AND l.umidade BETWEEN 85 AND 95)
      - SUM(l.temperatura < -2 OR l.temperatura > 6
            OR l.umidade < 80 OR l.umidade > 97) AS atencao
FROM ambiente a
JOIN sensor s ON s.fk_ambiente = a.id
JOIN leitura_sensor l ON l.fk_sensor = s.id
WHERE a.fk_empresa = 1
  AND l.data_hora = (SELECT MAX(data_hora)
                     FROM leitura_sensor
                     WHERE fk_sensor = s.id);
                     
-- GRÁFICO AMBIENTES COM MAIS ALERTAS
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
    WHERE am.fk_empresa = 1
    AND DATEDIFF(NOW(), l.data_hora) < 7
    AND a.nivel_severidade = 'Crítico - Quebra de Frio'
GROUP BY am.nome, am.id
ORDER BY total_alertas DESC
LIMIT 5;


-- AMBIENTES COM ALERTAS SEM USAR TABELA ALERTAS
SELECT 
	a.nome AS ambiente,
	COUNT(*) AS total_alertas 
    FROM leitura_sensor l 
    JOIN sensor s 
    ON s.id = l.fk_sensor
    JOIN ambiente a 
    ON a.id = s.fk_ambiente
    WHERE (l.temperatura > 4 OR l.temperatura < 0 OR l.umidade > 95 OR l.umidade < 85) 
    AND a.fk_empresa = 1
    AND DATEDIFF(NOW(), l.data_hora) < 7
    GROUP BY a.nome, a.id
    ORDER BY total_alertas DESC
    LIMIT 5;
    
-- AMBIENTES COM MAIS MINUTOS EM ESTADO CRÍTICO
SELECT
    am.nome AS ambiente,
    COUNT(DISTINCT DATE_FORMAT(l.data_hora, '%Y-%m-%d %H:%i')) AS total_alertas
FROM leitura_sensor l
JOIN sensor s ON s.id = l.fk_sensor
JOIN ambiente am ON am.id = s.fk_ambiente
WHERE am.fk_empresa = 1
  AND DATEDIFF(NOW(), l.data_hora) < 7
  AND (l.temperatura < 0 OR l.temperatura > 4
       OR l.umidade < 85 OR l.umidade > 95)
GROUP BY am.id, am.nome
ORDER BY total_alertas DESC
LIMIT 5;

-- GRÁFICO HORÁRIOS COM MAIS ALERTAS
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
		WHERE am.fk_empresa = 1
		AND DATEDIFF(NOW(), l.data_hora) < 7
		AND a.nivel_severidade = 'Crítico - Quebra de Frio'
	GROUP BY HOUR(l.data_hora)
	ORDER BY total_alertas DESC, horario DESC
	LIMIT 5;

	-- HORARIOS COM MAIS ALERTA SEM USAR TABELA ALERTA
	SELECT 
		HOUR(l.data_hora) AS horario,
		COUNT(*) AS total_alertas 
		FROM leitura_sensor l 
		JOIN sensor s 
		ON s.id = l.fk_sensor
		JOIN ambiente a 
		ON a.id = s.fk_ambiente
		WHERE (l.temperatura > 4 OR l.temperatura < 0 OR l.umidade > 95 OR l.umidade < 85) 
		AND a.fk_empresa = 1
		AND DATEDIFF(NOW(), l.data_hora) < 7
		GROUP BY HOUR(l.data_hora)
		ORDER BY total_alertas DESC, horario DESC
		LIMIT 5;

-- HORÁRIOS COM MAIS MINUTOS EM ESTADO CRÍTICO
SELECT
    HOUR(l.data_hora) AS horario,
    COUNT(DISTINCT DATE_FORMAT(l.data_hora, '%Y-%m-%d %H:%i')) AS total_alertas
FROM leitura_sensor l
JOIN sensor s ON s.id = l.fk_sensor
JOIN ambiente am ON am.id = s.fk_ambiente
WHERE am.fk_empresa = 1
  AND DATEDIFF(NOW(), l.data_hora) < 7
  AND (l.temperatura < 0 OR l.temperatura > 4
       OR l.umidade < 85 OR l.umidade > 95)
GROUP BY HOUR(l.data_hora)
ORDER BY total_alertas DESC, horario
LIMIT 5;


-- LOTES QUE ESTÃO EM UM AMBIENTE
SELECT
	l.codigo AS lote,
    l.peso AS peso_lote,
    DATE_FORMAT(l.data_cadastro, '%d/%m/%Y') AS data_cadastro
FROM lote l
WHERE l.fk_ambiente_atual = 1;

-- MOVIMENTAÇÕES DE TODOS OS LOTES
SELECT 
	l.codigo AS lote,
    ao.nome AS origem,
    ad.nome AS destino,
    DATE_FORMAT(m.data_hora, '%d/%m/%Y') AS data_movimentacao
FROM movimentacao_lote m 
JOIN lote l 
ON l.id = m.fk_lote
LEFT JOIN ambiente ao 
ON ao.id = m.fk_ambiente_origem
JOIN ambiente ad
ON ad.id = m.fk_ambiente_destino
WHERE ad.fk_empresa = 1
ORDER BY m.data_hora DESC;

-- MOVIMENTAÇÕES DE UM LOTE ESPECÍFICO
SELECT 
	l.codigo AS lote,
    ao.nome AS origem,
    ad.nome AS destino,
    DATE_FORMAT(m.data_hora, '%d/%m/%Y') AS data_movimentacao
FROM movimentacao_lote m 
JOIN lote l 
ON l.id = m.fk_lote
LEFT JOIN ambiente ao 
ON ao.id = m.fk_ambiente_origem
JOIN ambiente ad
ON ad.id = m.fk_ambiente_destino
WHERE ad.fk_empresa = 1
AND l.codigo = 'LOTE-0003'
ORDER BY m.data_hora DESC;

-- LISTA SELECT DEMONSTRATIVO

-- 1. Quantidade de sensores por ambiente
SELECT ambiente.nome AS 'Ambiente',
COUNT(*) AS 'Quantidade de sensores'
FROM sensor JOIN ambiente
ON fk_ambiente = ambiente.id
GROUP BY fk_ambiente;

-- 2. Temperatura e umidade média por ambiente
SELECT ambiente.nome AS 'Ambiente',
AVG(temperatura) AS 'Temperatura média',
AVG(umidade) AS 'Umidade média'	
FROM ambiente JOIN sensor
ON fk_ambiente = ambiente.id
JOIN leitura_sensor ON fk_sensor = sensor.id
GROUP BY fk_ambiente, fk_sensor;

-- <<<<<<< HEAD
SELECT
    a.nome,
    a.tipo_ambiente AS tipo,
    l.data_hora,
    l.temperatura,
    l.umidade,
    CASE
        WHEN l.id IS NULL THEN 'Sem leitura'
        WHEN l.temperatura < 0 OR l.temperatura > 4
          OR l.umidade < 85 OR l.umidade > 95 THEN 'Crítico'
        WHEN l.temperatura BETWEEN 0.5 AND 3.5
         AND l.umidade BETWEEN 87 AND 93 THEN 'Ideal'
        ELSE 'Atenção'
    END AS status
FROM ambiente a
LEFT JOIN sensor s ON s.fk_ambiente = a.id AND s.ativo = 1
LEFT JOIN leitura_sensor l ON l.fk_sensor = s.id
    AND l.data_hora = (SELECT MAX(data_hora)
                       FROM leitura_sensor
                       WHERE fk_sensor = s.id)
WHERE a.fk_empresa = 1
ORDER BY FIELD(status, 'Crítico', 'Atenção', 'Sem leitura', 'Ideal'), a.nome;
-- >>>>>>>>> Temporary merge branch 2

-- NOVOS VEÍCULOS
INSERT INTO veiculo (placa_veiculo) VALUES
('MNO3P45'),
('QRS6T78');

-- NOVAS VIAGENS
INSERT INTO viagem (origem, destino, data_hora, fk_veiculo) VALUES
('Frigorífico Boi Forte', 'Mercado Central - Filial 02',
 NOW() - INTERVAL 6 HOUR, 5),

('Carnes Premium', 'Supermercado Boa Compra',
 NOW() - INTERVAL 4 HOUR, 6),

('Frigorífico Boi Forte', 'Centro de Distribuição',
 NOW() - INTERVAL 2 DAY, 1),

('Carnes Premium', 'Mercado Central',
 NOW() - INTERVAL 1 DAY, 3);
 
 INSERT INTO lote
(codigo, peso, data_cadastro, fk_lote_origem, fk_ambiente_atual) VALUES

('LOTE-0009', 1350.00, NOW() - INTERVAL 2 DAY, NULL, 10),
('LOTE-0010', 1750.50, NOW() - INTERVAL 1 DAY, NULL, 13),

('LOTE-0011', 450.00, NOW() - INTERVAL 2 DAY, 1, 10),
('LOTE-0012', 380.00, NOW() - INTERVAL 1 DAY, 2, 9),

('LOTE-0013', 920.75, NOW() - INTERVAL 3 DAY, NULL, 11),
('LOTE-0014', 1100.00, NOW() - INTERVAL 2 DAY, NULL, 8);

INSERT INTO movimentacao_lote
(data_hora, fk_lote, fk_ambiente_origem, fk_ambiente_destino) VALUES

-- LOTE 0009: CAM-03 -> TRANS-03 -> GEL-04
(NOW() - INTERVAL 2 DAY, 9, NULL, 8),
(NOW() - INTERVAL 1 DAY, 9, 8, 12),
(NOW() - INTERVAL 6 HOUR, 9, 12, 10),

-- LOTE 0010: CAM-04 -> TRANS-04
(NOW() - INTERVAL 1 DAY, 10, NULL, 9),
(NOW() - INTERVAL 4 HOUR, 10, 9, 13),

-- LOTE 0011: CAM-01 -> GEL-04
(NOW() - INTERVAL 2 DAY, 11, NULL, 1),
(NOW() - INTERVAL 1 DAY, 11, 1, 10),

-- LOTE 0012: CAM-02
(NOW() - INTERVAL 1 DAY, 12, NULL, 9),

-- LOTE 0013: GEL-05
(NOW() - INTERVAL 3 DAY, 13, NULL, 11),

-- LOTE 0014: CAM-03
(NOW() - INTERVAL 2 DAY, 14, NULL, 8);

INSERT INTO sensor (numero_serie, ativo, fk_ambiente) VALUES

('SM0000000008', 1, 8),
('SM0000000009', 1, 9),
('SM0000000010', 1, 10),
('SM0000000011', 1, 11),
('SM0000000012', 1, 12),
('SM0000000013', 1, 13);

INSERT INTO leitura_sensor
(data_hora, temperatura, umidade, fk_sensor) VALUES

-- SENSOR 8: CAM-03 | Condições ideais
(NOW() - INTERVAL 5 HOUR, 2.00, 89.00, 8),
(NOW() - INTERVAL 4 HOUR, 2.50, 90.00, 8),
(NOW() - INTERVAL 3 HOUR, 3.00, 88.00, 8),
(NOW() - INTERVAL 2 HOUR, 3.20, 91.00, 8),
(NOW() - INTERVAL 1 HOUR, 3.50, 90.00, 8),
(NOW(), 3.00, 89.50, 8),

-- SENSOR 9: CAM-04 | Temperatura crítica
(NOW() - INTERVAL 5 HOUR, 2.00, 88.00, 9),
(NOW() - INTERVAL 4 HOUR, 3.50, 89.00, 9),
(NOW() - INTERVAL 3 HOUR, 5.20, 90.00, 9),
(NOW() - INTERVAL 2 HOUR, 6.50, 88.00, 9),
(NOW() - INTERVAL 1 HOUR, 7.00, 87.00, 9),
(NOW(), 6.20, 89.00, 9),

-- SENSOR 10: GEL-04 | Umidade elevada
(NOW() - INTERVAL 5 HOUR, 2.00, 88.00, 10),
(NOW() - INTERVAL 4 HOUR, 2.50, 94.00, 10),
(NOW() - INTERVAL 3 HOUR, 2.80, 96.00, 10),
(NOW() - INTERVAL 2 HOUR, 3.00, 97.00, 10),
(NOW() - INTERVAL 1 HOUR, 2.50, 98.00, 10),
(NOW(), 2.80, 96.00, 10),

-- SENSOR 11: GEL-05 | Umidade baixa
(NOW() - INTERVAL 5 HOUR, 2.00, 90.00, 11),
(NOW() - INTERVAL 4 HOUR, 2.50, 87.00, 11),
(NOW() - INTERVAL 3 HOUR, 3.00, 84.00, 11),
(NOW() - INTERVAL 2 HOUR, 3.20, 82.00, 11),
(NOW() - INTERVAL 1 HOUR, 3.00, 80.00, 11),
(NOW(), 2.50, 83.00, 11),

-- SENSOR 12: TRANS-03 | Variação de temperatura
(NOW() - INTERVAL 5 HOUR, 1.00, 90.00, 12),
(NOW() - INTERVAL 4 HOUR, 2.00, 91.00, 12),
(NOW() - INTERVAL 3 HOUR, 3.50, 89.00, 12),
(NOW() - INTERVAL 2 HOUR, 4.50, 88.00, 12),
(NOW() - INTERVAL 1 HOUR, 5.50, 87.00, 12),
(NOW(), 4.80, 89.00, 12),

-- SENSOR 13: TRANS-04 | Condições estáveis
(NOW() - INTERVAL 5 HOUR, 0.50, 88.00, 13),
(NOW() - INTERVAL 4 HOUR, 1.00, 89.00, 13),
(NOW() - INTERVAL 3 HOUR, 1.50, 90.00, 13),
(NOW() - INTERVAL 2 HOUR, 2.00, 91.00, 13),
(NOW() - INTERVAL 1 HOUR, 2.50, 90.00, 13),
(NOW(), 3.00, 89.00, 13);

INSERT INTO alerta (nivel_severidade, fk_leitura_sensor)
SELECT
    CASE
        WHEN temperatura < 0 OR temperatura > 4
          OR umidade < 85 OR umidade > 95
        THEN 'Crítico - Quebra de Frio'
        ELSE 'Alerta Amarelo'
    END,
    id
FROM leitura_sensor
WHERE NOT (
    temperatura BETWEEN 0.5 AND 3.5
    AND umidade BETWEEN 87 AND 93
);

INSERT INTO alerta (nivel_severidade, fk_leitura_sensor)
SELECT
    CASE
        WHEN l.temperatura < 0 OR l.temperatura > 4
          OR l.umidade < 85 OR l.umidade > 95
        THEN 'Crítico - Quebra de Frio'
        ELSE 'Alerta Amarelo'
    END,
    l.id
FROM leitura_sensor l
WHERE NOT (
    l.temperatura BETWEEN 0.5 AND 3.5
    AND l.umidade BETWEEN 87 AND 93
)
AND NOT EXISTS (
    SELECT 1
    FROM alerta a
    WHERE a.fk_leitura_sensor = l.id
);