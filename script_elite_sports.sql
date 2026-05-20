-- ========================================================
-- BANCO DE DADOS: ELITE SPORTS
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

-- 2. CARGA DE DADOS COM GRADE COMPLETA (P, M, G, GG) PARA TODOS OS PRODUTOS
INSERT INTO Categorias (nome_categoria, descricao) VALUES
('Camisetas', 'Roupas leves para treino e alta performance'),
('Shorts', 'Shorts para treino, corrida e academia'),
('Copa do Mundo', 'Camisas oficiais de seleções internacionais de futebol');

INSERT INTO Produtos (nome_produto, tamanho, genero, preco, estoque_qnt, id_categoria) VALUES
-- Camiseta Dry Fit (IDs de 1 a 4)
('Camiseta Dry Fit', 'P', 'Unissex', 99.90, 120, 1),
('Camiseta Dry Fit', 'M', 'Unissex', 99.90, 120, 1), -- ID 2
('Camiseta Dry Fit', 'G', 'Unissex', 99.90, 120, 1),
('Camiseta Dry Fit', 'GG', 'Unissex', 99.90, 120, 1),

-- Camiseta Treino (IDs de 5 a 8)
('Camiseta Treino', 'P', 'Masculino', 89.90, 140, 1),
('Camiseta Treino', 'M', 'Masculino', 89.90, 140, 1),
('Camiseta Treino', 'G', 'Masculino', 89.90, 140, 1),
('Camiseta Treino', 'GG', 'Masculino', 89.90, 140, 1),

-- Regata Fitness (IDs de 9 a 12)
('Regata Fitness', 'P', 'Feminino', 69.90, 60, 1),
('Regata Fitness', 'M', 'Feminino', 69.90, 60, 1),
('Regata Fitness', 'G', 'Feminino', 69.90, 60, 1),
('Regata Fitness', 'GG', 'Feminino', 69.90, 60, 1),

-- Short Esportivo (IDs de 13 a 16)
('Short Esportivo', 'P', 'Masculino', 79.90, 85, 2),
('Short Esportivo', 'M', 'Masculino', 79.90, 85, 2),
('Short Esportivo', 'G', 'Masculino', 79.90, 85, 2),
('Short Esportivo', 'GG', 'Masculino', 79.90, 85, 2),

-- Camisa Espanha (IDs de 17 a 20)
('Camisa Espanha', 'P', 'Masculino', 129.90, 40, 3),
('Camisa Espanha', 'M', 'Masculino', 129.90, 40, 3),
('Camisa Espanha', 'G', 'Masculino', 129.90, 40, 3),
('Camisa Espanha', 'GG', 'Masculino', 129.90, 40, 3),

-- Camisa Brasil (IDs de 21 a 24)
('Camisa Brasil', 'P', 'Masculino', 129.90, 50, 3),
('Camisa Brasil', 'M', 'Masculino', 129.90, 50, 3),
('Camisa Brasil', 'G', 'Masculino', 129.90, 50, 3), -- ID 23
('Camisa Brasil', 'GG', 'Masculino', 129.90, 50, 3),

-- Short Brasil (IDs de 25 a 28)
('Short Brasil', 'P', 'Masculino', 89.90, 30, 2),
('Short Brasil', 'M', 'Masculino', 89.90, 30, 2),
('Short Brasil', 'G', 'Masculino', 89.90, 30, 2),
('Short Brasil', 'GG', 'Masculino', 89.90, 30, 2),

-- Camisa França (IDs de 29 a 32)
('Camisa França', 'P', 'Masculino', 129.90, 30, 3),
('Camisa França', 'M', 'Masculino', 129.90, 30, 3),
('Camisa França', 'G', 'Masculino', 129.90, 30, 3),
('Camisa França', 'GG', 'Masculino', 129.90, 30, 3),

-- Short França (IDs de 33 a 36)
('Short França', 'P', 'Masculino', 89.90, 25, 2),
('Short França', 'M', 'Masculino', 89.90, 25, 2),
('Short França', 'G', 'Masculino', 89.90, 25, 2),
('Short França', 'GG', 'Masculino', 89.90, 25, 2),

-- Camisa Argentina (IDs de 37 a 40)
('Camisa Argentina', 'P', 'Unissex', 129.90, 35, 3),
('Camisa Argentina', 'M', 'Unissex', 129.90, 35, 3),
('Camisa Argentina', 'G', 'Unissex', 129.90, 35, 3),
('Camisa Argentina', 'GG', 'Unissex', 129.90, 35, 3),

-- Short Argentina (IDs de 41 a 44)
('Short Argentina', 'P', 'Masculino', 89.90, 20, 2),
('Short Argentina', 'M', 'Masculino', 89.90, 20, 2),
('Short Argentina', 'G', 'Masculino', 89.90, 20, 2),
('Short Argentina', 'GG', 'Masculino', 89.90, 20, 2),

-- Camisa Portugal (IDs de 45 a 48)
('Camisa Portugal', 'P', 'Masculino', 129.90, 25, 3),
('Camisa Portugal', 'M', 'Masculino', 129.90, 25, 3),
('Camisa Portugal', 'G', 'Masculino', 129.90, 25, 3),
('Camisa Portugal', 'GG', 'Masculino', 129.90, 25, 3),

-- Short Portugal (IDs de 49 a 52)
('Short Portugal', 'P', 'Masculino', 89.90, 15, 2),
('Short Portugal', 'M', 'Masculino', 89.90, 15, 2),
('Short Portugal', 'G', 'Masculino', 89.90, 15, 2),
('Short Portugal', 'GG', 'Masculino', 89.90, 15, 2),

-- Camisa Alemanha (IDs de 53 a 56)
('Camisa Alemanha', 'P', 'Masculino', 129.90, 30, 3),
('Camisa Alemanha', 'M', 'Masculino', 129.90, 30, 3),
('Camisa Alemanha', 'G', 'Masculino', 129.90, 30, 3),
('Camisa Alemanha', 'GG', 'Masculino', 129.90, 30, 3),

-- Short Alemanha (IDs de 57 a 60)
('Short Alemanha', 'P', 'Masculino', 89.90, 20, 2),
('Short Alemanha', 'M', 'Masculino', 89.90, 20, 2),
('Short Alemanha', 'G', 'Masculino', 89.90, 20, 2),
('Short Alemanha', 'GG', 'Masculino', 89.90, 20, 2),

-- Camisa Inglaterra (IDs de 61 a 64)
('Camisa Inglaterra', 'P', 'Masculino', 129.90, 35, 3),
('Camisa Inglaterra', 'M', 'Masculino', 129.90, 35, 3),
('Camisa Inglaterra', 'G', 'Masculino', 129.90, 35, 3),
('Camisa Inglaterra', 'GG', 'Masculino', 129.90, 35, 3),

-- Short Inglaterra (IDs de 65 a 68)
('Short Inglaterra', 'P', 'Masculino', 89.90, 15, 2),
('Short Inglaterra', 'M', 'Masculino', 89.90, 15, 2),
('Short Inglaterra', 'G', 'Masculino', 89.90, 15, 2),
('Short Inglaterra', 'GG', 'Masculino', 89.90, 15, 2),

-- Camisa Bélgica (IDs de 69 a 72)
('Camisa Bélgica', 'P', 'Masculino', 129.90, 20, 3),
('Camisa Bélgica', 'M', 'Masculino', 129.90, 20, 3),
('Camisa Bélgica', 'G', 'Masculino', 129.90, 20, 3),
('Camisa Bélgica', 'GG', 'Masculino', 129.90, 20, 3),

-- Short Bélgica (IDs de 73 a 76)
('Short Bélgica', 'P', 'Masculino', 89.90, 10, 2),
('Short Bélgica', 'M', 'Masculino', 89.90, 10, 2),
('Short Bélgica', 'G', 'Masculino', 89.90, 10, 2),
('Short Bélgica', 'GG', 'Masculino', 89.90, 10, 2);

-- 3. TESTE DE FLUXO DE COMPRA (CHECKOUT DE CARRINHO)
INSERT INTO Clientes (nome, cpf, email, telefone) VALUES
('Lucas Silva Silveira', '22233344455', 'lucas@email.com', '11999991234');

-- Cria o pedido antigo com valor correto (130.00 + 100.00 aproximado = R$ 229,80)
INSERT INTO Pedidos (status_pedido, valor_total, id_cliente) VALUES
('Pago', 229.80, 1);

-- Insere as IDs correspondentes à Camisa Brasil G (ID 23) e Camiseta Dry Fit M (ID 2)
INSERT INTO Itens_Pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 23, 1, 129.90), -- Camisa Brasil G
(1, 2, 1, 99.90);   -- Camiseta Dry Fit M

-- 4. CONSULTAS DE VALIDAÇÃO (JOINS PARA RELATÓRIOS)
SELECT p.id_produto, p.nome_produto, c.nome_categoria, p.tamanho, p.preco, p.estoque_qnt
FROM Produtos p
INNER JOIN Categorias c ON p.id_categoria = c.id_categoria;

SELECT ped.id_pedido, cl.nome, prod.nome_produto, prod.tamanho, ip.quantidade, ip.preco_unitario
FROM Itens_Pedido ip
INNER JOIN Pedidos ped ON ip.id_pedido = ped.id_pedido
INNER JOIN Clientes cl ON ped.id_cliente = cl.id_cliente
INNER JOIN Produtos prod ON ip.id_produto = prod.id_produto;
