SET NAMES utf8mb4;

DROP DATABASE IF EXISTS conectadoa;
CREATE DATABASE conectadoa CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE conectadoa;

CREATE TABLE doador (
  id_doador INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  email VARCHAR(100) UNIQUE,
  telefone VARCHAR(20),
  data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categoria (
  id_categoria INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL UNIQUE,
  descricao VARCHAR(255)
);

CREATE TABLE item (
  id_item INT AUTO_INCREMENT PRIMARY KEY,
  id_categoria INT NOT NULL,
  nome VARCHAR(150) NOT NULL,
  unidade_medida VARCHAR(30) NOT NULL DEFAULT 'unidade',
  quantidade_estoque INT NOT NULL DEFAULT 0 CHECK (quantidade_estoque >= 0),
  CONSTRAINT fk_item_categoria
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria)
);

CREATE TABLE doacao (
  id_doacao INT AUTO_INCREMENT PRIMARY KEY,
  id_doador INT NOT NULL,
  data_doacao DATE NOT NULL,
  observacao VARCHAR(255),
  CONSTRAINT fk_doacao_doador
    FOREIGN KEY (id_doador) REFERENCES doador (id_doador)
);

CREATE TABLE doacao_item (
  id_doacao INT NOT NULL,
  id_item INT NOT NULL,
  quantidade INT NOT NULL CHECK (quantidade > 0),
  valor_unitario DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (valor_unitario >= 0),
  PRIMARY KEY (id_doacao, id_item),
  CONSTRAINT fk_doacao_item_doacao
    FOREIGN KEY (id_doacao) REFERENCES doacao (id_doacao)
    ON DELETE CASCADE,
  CONSTRAINT fk_doacao_item_item
    FOREIGN KEY (id_item) REFERENCES item (id_item)
);