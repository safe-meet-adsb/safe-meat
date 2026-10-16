CREATE DATABASE SafeMeat;

USE SafeMeat;

-- 1. CADASTRO DA EMPRESA / MARCA : receber dados da empresa /  marca que vai comprar nosso produto

CREATE TABLE empresa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo_ativacao CHAR(8) NOT NULL UNIQUE,
    razao_social VARCHAR(100) NOT NULL,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj CHAR(18) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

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

-- 5. REGISTRO DE OPERAÇÕES DE TRANSPORTE : Informações do transporte

CREATE TABLE veiculo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    placa_veiculo CHAR(7) NOT NULL
);

-- 6. VIAGEM DOS VEICULOS 

CREATE TABLE viagem (
id INT PRIMARY KEY AUTO_INCREMENT,
origem VARCHAR(45) 	NOT NULL,
destino VARCHAR(45) NOT NULL,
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

-- 8. DISPOSITIVO SENSOR (HARDWARE) : informações do nosso sensor

CREATE TABLE sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero_serie CHAR(12) NOT NULL UNIQUE, -- UUID ou número de série do sensor
    data_instalacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    ativo TINYINT DEFAULT 1,
    fk_ambiente INT,
    CONSTRAINT fk_ambiente_sensor FOREIGN KEY (fk_ambiente) REFERENCES ambiente(id)
);

-- 9. DADOS E LEITURA COLETADOS PELOS SENSORES : dados recebidos pelo sensor

CREATE TABLE leitura_sensor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    temperatura DECIMAL(4,2) NOT NULL, -- EM °C
    umidade DECIMAL(4,2) NOT NULL, -- EM %
	latitude_atual VARCHAR(50) NULL,
    longitude_atual VARCHAR(50) NULL,
    fk_sensor INT NOT NULL,
    CONSTRAINT fk_leitura_sensor FOREIGN KEY (fk_sensor) REFERENCES sensor(id)
);

-- 10. HISTÓRICO DE ALERTAS (QUEBRA DA CADEIA DO FRIO) : dados capturados pelo sensor

CREATE TABLE alerta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nivel_severidade VARCHAR(30) NOT NULL,
    CONSTRAINT chk_severidade CHECK (nivel_severidade IN ('Alerta Amarelo', 'Crítico - Quebra de Frio')),
    fk_leitura_sensor INT NOT NULL,
    CONSTRAINT fk_alerta_leitura FOREIGN KEY (fk_leitura_sensor) REFERENCES leitura_sensor(id)
);

-- CRIAÇÃO DE SENSORES PARA SIMULAÇÃO
INSERT INTO sensor (numero_serie) VALUES
('01234567891'),
('01234567810'),
('01234567101');

SELECT * FROM sensor;

-- verificar inserção de valores
SELECT * FROM leitura_sensor;

