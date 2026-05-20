-- ========================================================
-- BANCO DE DADOS: ELITE SPORTS
-- SCRIPT COMPLETO DE CRIAÇÃO, CARGA E CONSULTAS DE TESTE
-- ========================================================

-- Limpeza prévia para evitar erros de tabelas já existentes
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Itens_Pedido;
DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS Produtos;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Categorias;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. CRIAÇÃO DAS TABELAS
CREATE TABLE Categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    tamanho VARCHAR(5) NOT NULL,
    genero VARCHAR(15) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque_qnt INT NOT NULL DEFAULT 0,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria) ON DELETE SET NULL
);

CREATE TABLE Pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status_pedido VARCHAR(20) NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente) ON DELETE CASCADE
);

CREATE TABLE Itens_Pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);

-- 2. CARGA DE DADOS COM VALORES DO SITE
INSERT INTO Categorias (nome_categoria, descricao) VALUES
('Camisetas', 'Roupas leves para treino e alta performance'),
('Shorts', 'Shorts para treino, corrida e academia'),
('Copa do Mundo', 'Camisas oficiais de seleções internacionais de futebol');

INSERT INTO Produtos (nome_produto, tamanho, genero, preco, estoque_qnt, id_categoria) VALUES
('Camiseta Dry Fit', 'M', 'Unissex', 99.90, 120, 1),
('Camiseta Treino', 'G', 'Masculino', 89.90, 140, 1),
('Regata Fitness', 'P', 'Feminino', 69.90, 60, 1),
('Short Esportivo', 'G', 'Masculino', 79.90, 85, 2),
('Camisa Espanha', 'M', 'Masculino', 129.90, 40, 3),
('Camisa Brasil', 'G', 'Masculino', 129.90, 50, 3),
('Short Brasil', 'M', 'Masculino', 89.90, 30, 2),
('Camisa França', 'G', 'Masculino', 129.90, 30, 3),
('Short França', 'G', 'Masculino', 89.90, 25, 2),
('Camisa Argentina', 'M', 'Unissex', 129.90, 35, 3),
('Short Argentina', 'M', 'Masculino', 89.90, 20, 2),
('Camisa Portugal', 'M', 'Masculino', 129.90, 25, 3),
('Short Portugal', 'M', 'Masculino', 89.90, 15, 2),
('Camisa Alemanha', 'G', 'Masculino', 129.90, 30, 3),
('Short Alemanha', 'G', 'Masculino', 89.90, 20, 2),
('Camisa Inglaterra', 'G', 'Masculino', 129.90, 35, 3),
('Short Inglaterra', 'M', 'Masculino', 89.90, 15, 2),
('Camisa Bélgica', 'M', 'Masculino', 129.90, 20, 3),
('Short Bélgica', 'M', 'Masculino', 89.90, 10, 2);

-- 3. TESTE DE FLUXO DE COMPRA
INSERT INTO Clientes (nome, cpf, email, telefone) VALUES
('Lucas Silva Silveira', '22233344455', 'lucas@email.com', '11999991234');

INSERT INTO Pedidos (status_pedido, valor_total, id_cliente) VALUES
('Pago', 229.80, 1);

INSERT INTO Itens_Pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 6, 1, 129.90),
(1, 1, 1, 99.90);

-- 4. CONSULTAS DE VALIDAÇÃO
SELECT p.id_produto, p.nome_produto, c.nome_categoria, p.preco, p.estoque_qnt
FROM Produtos p
INNER JOIN Categorias c ON p.id_categoria = c.id_categoria;

SELECT ped.id_pedido, cl.nome, prod.nome_produto, ip.quantidade, ip.preco_unitario
FROM Itens_Pedido ip
INNER JOIN Pedidos ped ON ip.id_pedido = ped.id_pedido
INNER JOIN Clientes cl ON ped.id_cliente = cl.id_cliente
INNER JOIN Produtos prod ON ip.id_produto = prod.id_produto;
