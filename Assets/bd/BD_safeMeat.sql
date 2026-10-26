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
	fk_veiculo INT NOT NULL,
	CONSTRAINT fk_viagem_veiculo FOREIGN KEY (fk_veiculo) REFERENCES veiculo(id)
);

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

-- Inserção das leituras 
INSERT INTO leitura_sensor
    (data_hora, temperatura, umidade, fk_sensor)
VALUES
    -- Leituras dentro do padrão
    ('2026-10-22 09:15:00',  2.00, 87.00, 3),
    ('2026-10-22 09:15:00',  3.20, 89.00, 3),
    ('2026-10-22 09:15:00',  1.50, 86.00, 4),
    ('2026-10-22 09:15:00',  3.80, 90.00, 4),
    ('2026-10-22 09:15:00',  2.50, 88.00, 3),
    ('2026-10-22 09:15:00',  0.50, 85.00, 4),

    -- Temperatura acima do padrão
    ('2026-10-22 09:30:00',  5.50, 87.00, 3),
    ('2026-10-22 09:30:00',  8.00, 89.00, 4),
    ('2026-10-22 09:30:00', 12.00, 86.00, 3),

    -- Temperatura abaixo do padrão
    ('2026-10-22 09:45:00', -2.00, 88.00, 4),
    ('2026-10-22 09:45:00', -5.00, 87.00, 3),

    -- Umidade abaixo do padrão
    ('2026-10-22 10:00:00',  2.50, 75.00, 3),
    ('2026-10-22 10:00:00',  3.00, 60.00, 4),

    -- Umidade acima do padrão
    ('2026-10-22 10:15:00',  2.00, 93.00, 3),
    ('2026-10-22 10:15:00',  3.50, 97.00, 4),

    -- Temperatura e umidade fora do padrão
    ('2026-10-22 10:30:00', 10.00, 95.00, 3),
    ('2026-10-22 10:30:00', -3.00, 70.00, 4);

-- 10. HISTÓRICO DE ALERTAS (QUEBRA DA CADEIA DO FRIO) : dados capturados pelo sensor

CREATE TABLE alerta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nivel_severidade VARCHAR(30) NOT NULL,
    CONSTRAINT chk_severidade CHECK (nivel_severidade IN ('Alerta Amarelo', 'Crítico - Quebra de Frio')),
    fk_leitura_sensor INT NOT NULL,
    CONSTRAINT fk_alerta_leitura FOREIGN KEY (fk_leitura_sensor) REFERENCES leitura_sensor(id)
);

-- inserção dos alertas

INSERT INTO alerta (nivel_severidade, fk_leitura_sensor) VALUES
    ('Alerta Amarelo', 1),
	('Alerta Amarelo', 2),
    ('Alerta Amarelo', 7),
    ('Crítico - Quebra de Frio', 8),
    ('Alerta Amarelo', 11),
    ('Alerta Amarelo', 13),
    ('Crítico - Quebra de Frio', 15),
    ('Crítico - Quebra de Frio', 16),
    ('Alerta Amarelo', 9),
    ('Crítico - Quebra de Frio', 3),
    ('Crítico - Quebra de Frio', 5),
    ('Alerta Amarelo', 6),
    ('Alerta Amarelo', 17);

/* CASE PARA PRATICA
1. Sensores por ambiente e quantidade de alertas
Mostre o nome de cada ambiente, a quantidade de sensores instalados nele e a quantidade de alertas registrados para esses sensores. Ordene pela quantidade de sensores, do maior para o menor.

Tabelas: ambiente, sensor, leitura_sensor, alerta.

Desafio: ambientes sem sensores também devem aparecer.




2. Empresas com mais sensores cadastrados
Mostre o nome fantasia de cada empresa e a quantidade total de sensores associados aos seus ambientes. Exiba primeiro as empresas com mais sensores.

Tabelas: empresa, ambiente, sensor.

Desafio: mostre somente empresas que possuem pelo menos 2 sensores.




3. Média de temperatura por ambiente
Mostre o nome do ambiente e a média das temperaturas registradas pelos sensores instalados nele. Ordene da maior média para a menor.

Tabelas: ambiente, sensor, leitura_sensor.

Desafio: exiba apenas ambientes cuja média de temperatura seja superior a 4 °C.




4. Ranking de ambientes com mais alertas críticos
Mostre o nome do ambiente e a quantidade de alertas do tipo Crítico - Quebra de Frio associados às suas leituras. Ordene do maior para o menor número de alertas.

Tabelas: ambiente, sensor, leitura_sensor, alerta.

Desafio: exiba apenas ambientes com pelo menos 1 alerta crítico.




5. Quantidade de viagens por veículo
Mostre a placa de cada veículo e quantas viagens ele realizou. Ordene pela quantidade de viagens, da maior para a menor.

Tabelas: veiculo, viagem.

Desafio: mostre também quantos destinos diferentes cada veículo atendeu.




6. Sensores com leituras fora do padrão
Mostre o número de série de cada sensor e a quantidade de leituras que estão fora dos intervalos definidos para o teste: temperatura entre 0 °C e 4 °C e umidade entre 85% e 90%.

Tabelas: sensor, leitura_sensor.

Desafio: exiba somente sensores com pelo menos 2 leituras fora desses intervalos, ordenados pela maior quantidade.


Dicas: 
Faz a soma - SUM() 
COUNT()
Calcular a média de temperatura - AVG()
Agrupar os resultados por ambiente ou empresa - GROUP BY
Filtrar grupos pela quantidade ou média	- HAVING
Ordenar do maior para o menor - ORDER BY ... DESC
Manter ambientes sem sensores ou leituras - LEFT JOIN
*/