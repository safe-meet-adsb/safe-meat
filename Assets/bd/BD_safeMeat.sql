CREATE DATABASE SafeMeat;

USE SafeMeat;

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
    lote VARCHAR(20),
	fk_veiculo INT NOT NULL,
	CONSTRAINT fk_viagem_veiculo FOREIGN KEY (fk_veiculo) REFERENCES veiculo(id)
);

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
    ('CAM-03', 'Câmara fria', 3, NULL, NULL),
    ('GEL-01', 'Geladeira', 1, 1, NULL),
    ('GEL-02', 'Geladeira', 2, 2, NULL),
    ('GEL-03', 'Geladeira', 3, 3, NULL),
    ('TRANS-01', 'Transporte refrigerado', 1, NULL, 1),
    ('TRANS-02', 'Transporte refrigerado', 2, NULL, 2),
    ('TRANS-03', 'Transporte refrigerado', 3, NULL, 3);
    

-- 8. DISPOSITIVO SENSOR (HARDWARE) : informações do nosso sensor

CREATE TABLE sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero_serie CHAR(12) NOT NULL UNIQUE, -- UUID ou número de série do sensor
    data_instalacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    ativo TINYINT DEFAULT 1,
    fk_ambiente INT,
    CONSTRAINT fk_ambiente_sensor FOREIGN KEY (fk_ambiente) REFERENCES ambiente(id)
);

-- inserção dos sensores 
INSERT INTO sensor (numero_serie, ativo, fk_ambiente) VALUES
    ('SM0000000001', 1, 1),
    ('SM0000000002', 1, 2),
    ('SM0000000003', 1, 3),
    ('SM0000000004', 1, 4),
    ('SM0000000005', 1, 5),
    ('SM0000000006', 1, 6),
    ('SM0000000007', 0, 7),
    ('SM0000000008', 0, 8),
    ('SM0000000009', 0, 9);

CREATE TABLE lote (
	id INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(20) NOT NULL,
    peso DECIMAL (6,2),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    status TINYINT(1) DEFAULT 1,
    fk_lote_origem INT,
    fk_ambiente_atual INT,
    FOREIGN KEY (fk_lote_origem) REFERENCES lote (id),
    FOREIGN KEY (fk_ambiente_atual) REFERENCES ambiente (id)
);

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

-- 9. DADOS E LEITURA COLETADOS PELOS SENSORES : dados recebidos pelo sensor

CREATE TABLE leitura_sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    temperatura DECIMAL(4,2) NOT NULL, -- EM °C
    umidade DECIMAL(4,2) NOT NULL, -- EM %
    fk_sensor INT NOT NULL,
    CONSTRAINT fk_leitura_sensor FOREIGN KEY (fk_sensor) REFERENCES sensor(id)
);

-- SELECTS DA TELA OVERVIEW

-- KPIs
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
WHERE a.fk_empresa = 1
AND l.data_hora = (SELECT MAX(data_hora)
					FROM leitura_sensor
					WHERE fk_sensor = s.id);
                     
                     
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
