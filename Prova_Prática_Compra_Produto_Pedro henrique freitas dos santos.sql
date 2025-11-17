CREATE TABLE Cliente (
    Id_Cliente INTEGER PRIMARY KEY,
    Nome VARCHAR(80) NOT NULL,
    CPF CHAR(11) NOT NULL,
    DT_Nasc DATE,
    Email VARCHAR(80),
    Sexo CHAR(1),
    Telefone VARCHAR(50),
    CEP CHAR(8),
    Endereco VARCHAR(80)
);

CREATE TABLE Atendente (
    Id_Atendente INTEGER PRIMARY KEY,
    Nome VARCHAR(80) NOT NULL,
    Matricula CHAR(11),
    CPF CHAR(11),
    RG CHAR(8),
    Pis CHAR(11),
    Telefone VARCHAR(50),
    Email VARCHAR(80),
    Endereco VARCHAR(80),
    CEP CHAR(8)
);

CREATE TABLE Produto (
    Id_Produto INTEGER PRIMARY KEY,
    Marca VARCHAR(20),
    Descricao VARCHAR(300),
    Valor_unitario NUMERIC(5,2)
);

CREATE TABLE Compra (
    Id_Compra INTEGER PRIMARY KEY,
    Id_Cliente INTEGER NOT NULL,
    Id_Atendente INTEGER NOT NULL,
    Forma_Pagamento VARCHAR(10),
    Vl_Total NUMERIC(5,2),
    DT_Compra DATE,
    Hora_Pagamento TIMESTAMP,
    FOREIGN KEY (Id_Cliente) REFERENCES Cliente(Id_Cliente),
    FOREIGN KEY (Id_Atendente) REFERENCES Atendente(Id_Atendente)
);

CREATE TABLE Compra_Produto (
    Id_Compra INTEGER NOT NULL,
    Id_Produto INTEGER NOT NULL,
    Quantide_Produto NUMERIC(5),
    Vl_Parcial NUMERIC(5,2),
    PRIMARY KEY (Id_Compra, Id_Produto),
    FOREIGN KEY (Id_Compra) REFERENCES Compra(Id_Compra),
    FOREIGN KEY (Id_Produto) REFERENCES Produto(Id_Produto)
);
INSERT INTO Cliente (
    Id_Cliente, Nome, CPF, DT_Nasc, Email, Sexo, Telefone, CEP, Endereco
) VALUES
(1, 'Ana Souza', '12345678901', '1990-05-10', 'ana@gmail.com', 'F', '99999-1111', '60000000', 'Rua A, 100'),
(2, 'Bruno Lima', '98765432100', '1988-10-22', 'bruno@gmail.com', 'M', '98888-2222', '60111111', 'Rua B, 200'),
(3, 'Carla Mendes', '45678912300', '1995-03-15', 'carla@gmail.com', 'F', '97777-3333', '60222222', 'Rua C, 300');

-- Inserção na tabela Atendente
INSERT INTO Atendente (
    Id_Atendente, Nome, Matricula, CPF, RG, Pis, Telefone, Email, Endereco, CEP
) VALUES
(1, 'João Pereira', 'MAT0001', '11122233344', '12345678', '98765432100', '99999-4444', 'joao@empresa.com', 'Av Central, 10', '60000001'),
(2, 'Mariana Alves', 'MAT0002', '55566677788', '87654321', '12345098700', '99999-5555', 'mariana@empresa.com', 'Av Central, 20', '60000002'),
(3, 'Ricardo Silva', 'MAT0003', '99988877766', '65432198', '56473829100', '99999-6666', 'ricardo@empresa.com', 'Av Central, 30', '60000003');

-- Inserção na tabela Produto
INSERT INTO Produto (
    Id_Produto, Marca, Descricao, Valor_unitario
) VALUES
(1, 'Nike', 'Tênis esportivo modelo Air Zoom', 399.90),
(2, 'Adidas', 'Camiseta Dry Fit', 129.50),
(3, 'Puma', 'Boné performance', 89.90);

-- Inserção na tabela Compra
INSERT INTO Compra (
    Id_Compra, Id_Cliente, Id_Atendente, Forma_Pagamento, Vl_Total, DT_Compra, Hora_Pagamento
) VALUES
(1, 1, 1, 'Cartao', 529.40, '2025-11-10', '2025-11-10 14:30:00'),
(2, 2, 2, 'Pix', 399.90, '2025-11-11', '2025-11-11 09:15:00'),
(3, 3, 3, 'Dinheiro', 219.40, '2025-11-12', '2025-11-12 17:50:00');

-- Inserção na tabela Compra_Produto
INSERT INTO Compra_Produto (
    Id_Compra, Id_Produto, Quantide_Produto, Vl_Parcial
) VALUES
(1, 1, 1, 399.90),
(1, 2, 1, 129.50),
(2, 1, 1, 399.90),
(3, 2, 1, 129.50),
(3, 3, 1, 89.90);
SELECT 
    c.Nome AS Cliente,
    a.Nome AS Atendente,
    co.Vl_Total AS Valor_Total
FROM Compra co
JOIN Cliente c
    ON co.Id_Cliente = c.Id_Cliente
JOIN Atendente a
    ON co.Id_Atendente = a.Id_Atendente;
SELECT 
    cp.Id_Compra,
    p.Descricao AS Produto,
    cp.Quantide_Produto AS Quantidade,
    cp.Vl_Parcial AS Valor_Parcial
FROM Compra_Produto cp
JOIN Produto p
    ON cp.Id_Produto = p.Id_Produto
ORDER BY cp.Id_Compra;
SELECT 
    Id_Compra,
    Id_Cliente,
    Id_Atendente,
    Forma_Pagamento,
    Vl_Total,
    DT_Compra,
    Hora_Pagamento
FROM Compra
WHERE DT_Compra > '2025-10-01';
SELECT 
    c.Id_Cliente,
    c.Nome,
    COUNT(co.Id_Compra) AS Total_Compras
FROM Compra co
JOIN Cliente c
    ON co.Id_Cliente = c.Id_Cliente
GROUP BY c.Id_Cliente, c.Nome
HAVING COUNT(co.Id_Compra) > 1;
ALTER TABLE Produto
ADD COLUMN Estoque INTEGER;
UPDATE Produto
SET Estoque = 100;
SELECT SUM(Vl_Total) AS Total_Geral_Vendas
FROM Compra;
SELECT Descricao, Valor_unitario
FROM Produto
ORDER BY Valor_unitario DESC
LIMIT 1;
SELECT 
    a.Id_Atendente,
    a.Nome,
    COUNT(c.Id_Compra) AS Total_Vendas
FROM Atendente a
LEFT JOIN Compra c
    ON a.Id_Atendente = c.Id_Atendente
GROUP BY a.Id_Atendente, a.Nome
ORDER BY Total_Vendas DESC;
SELECT 
    c.id_cliente,
    c.nome,
    COUNT(co.id_compra) AS total_compras
FROM compra co
JOIN cliente c 
    ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(co.id_compra) > 1;
INSERT INTO Compra (
    Id_Compra, Id_Cliente, Id_Atendente, Forma_Pagamento, Vl_Total, DT_Compra, Hora_Pagamento
) VALUES
(4, 1, 1, 'Pix', 199.90, '2025-11-13', '2025-11-13 12:00:00');