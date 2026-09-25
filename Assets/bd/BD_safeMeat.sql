CREATE DATABASE SafeMeat;

USE SafeMeat;

-- 1. CADASTRO DA EMPRESA / MARCA : receber dados da empresa /  marca que vai comprar nosso produto

CREATE TABLE empresa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    razao_social VARCHAR(100) NOT NULL,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj CHAR(18) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(15) NOT NULL UNIQUE,
    data_contratacao DATETIME NOT NULL
);

-- 2. CADASTRO DE USUÁRIOS E ACESSOS : cadastro de usuários da dashboard

CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    senha VARCHAR(64) NOT NULL,
    tipo_usuario VARCHAR(20) DEFAULT 'Operador',
    CONSTRAINT chk_tipo_usuario CHECK (tipo_usuario IN ('Administrador', 'Operador')),
    fk_empresa INT,
    CONSTRAINT fk_usuario_empresa FOREIGN KEY (fk_empresa) REFERENCES empresa(id)
);




-- 3. CADASTRO DE ENDEREÇOS : cadastro de endereço do usuário final

CREATE TABLE endereco (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cep CHAR(8) NOT NULL,
    logradouro VARCHAR(100) NOT NULL,
    numero INT NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado CHAR(2) NOT NULL,
    fk_empresa INT,
    fk_mercado INT,
    CONSTRAINT fk_empresa_endereco FOREIGN KEY (fk_empresa) REFERENCES empresa (id),
    CONSTRAINT fk_mercado_endereco FOREIGN KEY (fk_mercado) REFERENCES mercado (id)
);

-- 4. CADASTRO DO DESTINO (MERCADO) : cadastro do mercado (destino da carga)

CREATE TABLE mercado (
    id INT PRIMARY KEY AUTO_INCREMENT,
    razao_social VARCHAR(100) NOT NULL,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj CHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(15)
);

    -- 5. AMBIENTES DE MONITORAMENTO (DO ARMAZÉM À GELADEIRA)

CREATE TABLE ambiente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL, -- EX : 'CAM-01', 'GELADEIRA-MERCADO-02', 'CAMARA-03'
    tipo_ambiente VARCHAR(30) NOT NULL,
    fk_empresa INT,
    fk_mercado INT,
    CONSTRAINT fk_ambiente_empresa FOREIGN KEY (fk_empresa) REFERENCES empresa(id),
    CONSTRAINT fk_ambiente_mercado FOREIGN KEY (fk_mercado) REFERENCES mercado(id),
    CONSTRAINT fk_ambiente_transporte FOREIGN KEY (fk_veiculo) REFERENCES veiculo(id)
);

-- 6. REGISTRO DE OPERAÇÕES DE TRANSPORTE : Informações do transporte / motorista

CREATE TABLE veiculo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    placa_veiculo CHAR(7) NOT NULL,
    fk_ambiente INT,
    CONSTRAINT fk_ambiente FOREIGN KEY (fk_ambiente) REFERENCES ambiente (id)
);

-- 7. DISPOSITIVO SENSOR (HARDWARE) : informações do nosso sensor

CREATE TABLE sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero_serie VARCHAR(50) NOT NULL UNIQUE, -- UUID ou número de série do sensor
    modelo VARCHAR(50),
    data_instalacao DATE,
    ativo TINYINT DEFAULT 0,
    fk_ambiente_monitorado INT NOT NULL,
    CONSTRAINT fk_sensor_ambiente FOREIGN KEY (fk_ambiente_monitorado) REFERENCES ambiente_monitorado(id)
);


-- 8. DADOS E LEITURA COLETADOS PELOS SENSORES : dados recebidos pelo sensor

CREATE TABLE leitura_sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME NOT NULL,
    temperatura DECIMAL(4,2) NOT NULL, -- EM °C
    umidade DECIMAL(4,2) NOT NULL, -- EM %
    fk_sensor INT NOT NULL,
    CONSTRAINT fk_leitura_sensor FOREIGN KEY (fk_sensor) REFERENCES sensor(id)
);

-- 9. HISTÓRICO DE ALERTAS (QUEBRA DA CADEIA DO FRIO) : dados capturados pelo sensor

CREATE TABLE alerta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    temperatura_registrada DECIMAL(4,2) NOT NULL,
	umidade_registrada DECIMAL(4,2) NOT NULL,  
    data_hora DATETIME NOT NULL,
    nivel_severidade VARCHAR(30) NOT NULL,
    CONSTRAINT chk_severidade CHECK (nivel_severidade IN ('Alerta Amarelo', 'Crítico - Quebra de Frio')),
    fk_leitura_sensor INT NOT NULL,
    CONSTRAINT fk_alerta_leitura FOREIGN KEY (fk_leitura_sensor) REFERENCES leitura_sensor(id)
);




-- INSERÇÃO DE DADOS NAS TABELAS DESENVOLVIDAS --

-- EMPRESA

INSERT INTO empresa (
	razao_social, 
    nome_fantasia, 
    cnpj, 
    email, 
    telefone, 
    data_contratacao
) VALUES
	('JBS S/A', 'Friboi', '02916265000108', 'friboi@friboi.com.br', '0800-771-2221', NOW()),
    ('Swift Armour S.A. Indústria e Comércio', 'Swift', '60.713.823/0001-96', 'swift@swift.com.br', '0800-400-2892', NOW());
    
-- USUÁRIO

INSERT INTO usuario (
	nome, 
    email, 
    senha, 
    tipo_usuario
) VALUES
	('Adrian', 'adrian@safemeat.com', '12345678', 'Administrador'),
	('Gabriel', 'gabriel@friboi.com', '12345678', 'Operador'),
	('Brian', 'brian@swift.com', '12345678', 'Motorista'),
	('Dayvid', 'dayvid@friboi.com', '12345678', DEFAULT); -- VALOR DEFAULT tipo_usuario = Operador

-- MERCADO

INSERT INTO mercado (
	razao_social, 
    nome_fantasia, 
    cnpj, 
    telefone
) VALUES
	('Carrefour Comercio e industria LTDA', 'Carrefour', '45.543.915/0001-81', '0800-718-2222'),
	('Sendas Distribuidora S/A', 'Assaí Atacadista', '06.057.223/0001-71', '0800-773-2322');
    
-- ENDEREÇO

INSERT INTO endereco (
	cep, 
    logradouro, 
    numero, 
    bairro, 
    cidade, 
    estado) 
VALUES
	('05001900', 'Rua George Eastman', '213', 'Vila Tramontano', 'São Paulo', 'SP'),
	('02442090', 'Avenida Aricanduva', '5555', 'Vila Aricanduva', 'São Paulo', 'SP');
    
-- PRODUTO

INSERT INTO produto (
	nome, 
    peso, 
    lote, 
    tipo_produto, 
    quantidade, 
    temperatura_minima, 
    temperatura_maxima
) VALUES
    ('Picanha Bovina Fatiada', 1.20, '1001', 'Carne bovina', 50, -2.00, 4.00),
    ('Costela Suína Resfriada', 2.50, '2045', 'Carne suína', 30, -1.00, 4.00),
    ('Peito de Frango Desossado', 1.00, '3310', 'Ave', 80, -2.00, 2.00),
    ('Filé de Salmão Fresco', 0.85, '4089', 'Peixe', 25, -2.00, 2.00),
    ('Alcatra Bovina Inteira', 3.40, '5123', 'Carne bovina', 40, -2.00, 4.00);

-- AMBIENTE MONITORADO

INSERT INTO ambiente_monitorado (
	identificador, 
    tipo_ambiente, 
    capacidade_kg, 
    status_monitoramento
) VALUES 
    ('CAM-01', 'Armazém/Câmara', 15000.00, 'Disponível'),
    ('CONT-202', 'Container', 8500.50, 'Disponível'),
    ('CAMINHAO-VOLVO-04', 'Caminhão Frigorífico', 4200.00, 'Em Transporte'),
    ('GELADEIRA-MERCADO-02', 'Geladeira Supermercado', 350.00, 'Disponível'),
    ('CAM-02', 'Armazém/Câmara', 20000.00, 'Em Manutenção');
    
-- TRANSPORTE

INSERT INTO transporte (
    placa_veiculo, 
    motorista, 
    cpf_motorista, 
    contato_motorista, 
    data_hora_saida, 
    data_hora_chegada, 
    status_viagem
) VALUES
    ('ABC1D23', 'Gustavo Cerqueira', '12345678901', '(11) 98765-4321', '2026-09-04 06:00:00', NULL, 'Em Trânsito'),
    ('XYZ9E87', 'Thiago Yashimura', '98765432100', '(11) 91234-5678', '2026-09-03 14:30:00', '2026-09-03 19:45:00', 'Concluído'),
    ('BRA2E19', 'João Pedro Sakamoto', '45678912300', '(19) 97654-3210', '2026-09-04 08:15:00', NULL, 'Em Trânsito');
    
-- SENSOR

INSERT INTO sensor (
    numero_serie,
    modelo,
    data_instalacao,
    ativo
) VALUES
    ('DHT11-SN-98234', 'DHT11', '2026-01-15', 1);
    
-- LEITURA SENSOR

INSERT INTO leitura_sensor (
    data_hora,
    temperatura,
    umidade,
    latitude,
    longitude
) VALUES
    ('2026-09-04 08:30:00', 2.50, 85, -23.55052000, -46.63330800),
    ('2026-09-04 08:45:00', 3.10, 86, -23.55210000, -46.63540000),
    ('2026-09-04 09:00:00', 2.80, 87.20, -23.55430000, -46.63820000),
    ('2026-09-04 09:15:00', 4.20, 91.30, -23.55780000, -46.64150000),
    ('2026-09-04 09:30:00', 3.00, 80.00, -23.56010000, -46.64500000);
    
-- ALERTA

INSERT INTO alerta (
    temperatura_registrada,
    data_hora,
    nivel_severidade,
    mensagem
) VALUES
    (4.20, '2026-09-04 09:15:00', 'Alerta Amarelo', 'Temperatura próxima ao limite máximo tolerado (4.00°C).'),
    (7.80, '2026-09-04 10:00:00', 'Crítico - Quebra de Frio', 'Limite seguro ultrapassado. Risco iminente de deterioração de carga resfriada.'),
    (4.10, '2026-09-04 10:20:00', 'Alerta Amarelo', 'Oscilação térmica detectada na câmara frigorífica.');
    


-- CONSULTA DE DADOS NAS TABELAS DESENVOLVIDAS --

-- SENSOR

SELECT 
	CONCAT('[AVISO] ', mensagem,' ',temperatura_registrada,'°C registrado em ', data_hora) 'Alerta registrado' 
FROM alerta;


SELECT 
	CONCAT('O sensor ', modelo, ' com o número de série ', numero_serie,' foi instalado em ', data_instalacao) 'Informações sobre o Sensor',
    CASE
		WHEN ativo = 1 THEN 'ativo'
        ELSE 'desligado'
    END 'Status'
FROM sensor;

-- EMPRESA

SELECT * FROM empresa;

-- USUÁRIO

SELECT * FROM usuario;

-- MERCADO

SELECT * FROM mercado;
    
-- ENDEREÇO

SELECT * FROM endereco;
    
-- PRODUTO

SELECT * FROM produto;

-- AMBIENTE MONITORADO

SELECT * FROM ambiente_monitorado;
    
-- TRANSPORTE

SELECT * FROM transporte;
    
-- LEITURA SENSOR

SELECT * FROM leitura_sensor;
    
-- ALERTA

SELECT * FROM alerta;