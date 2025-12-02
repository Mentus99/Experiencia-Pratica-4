USE TechZoneDB;

-- Inserindo Categorias
INSERT INTO CATEGORIA (nome_categoria, descricao) VALUES 
('Hardware', 'Peças internas para computadores'),
('Periféricos', 'Teclados, mouses e headsets'),
('Monitores', 'Telas e monitores gamer');

-- Inserindo Clientes
INSERT INTO CLIENTE (nome_completo, cpf, email, telefone) VALUES 
('Gabriel Mendes', '12345678900', 'gabriel@email.com', '11999999999'),
('João Silva', '98765432100', 'joao@email.com', '11888888888'),
('Maria Oliveira', '45678912300', 'maria@email.com', '21977777777');

-- Inserindo Produtos
INSERT INTO PRODUTO (nome_produto, preco_atual, qtd_estoque, id_categoria) VALUES 
('Placa de Vídeo RTX 4060', 2500.00, 10, 1),
('Processador Intel i5', 1200.00, 15, 1),
('Mouse Gamer Logitech', 250.00, 50, 2),
('Teclado Mecânico RGB', 350.00, 30, 2),
('Monitor 144hz', 1100.00, 8, 3);

-- Inserindo Pedidos
INSERT INTO PEDIDO (data_pedido, status_pedido, valor_total, id_cliente) VALUES 
('2024-10-01 10:00:00', 'Enviado', 2750.00, 1),
('2024-10-02 14:30:00', 'Pendente', 350.00, 2),
('2024-10-03 09:15:00', 'Pago', 1200.00, 1);

-- Inserindo Itens dos Pedidos
-- Pedido 1 (Gabriel comprou 1 RTX 4060 e 1 Mouse)
INSERT INTO ITEM_PEDIDO (id_pedido, id_produto, quantidade, preco_unitario_venda) VALUES 
(1, 1, 1, 2500.00),
(1, 3, 1, 250.00);

-- Pedido 2 (João comprou 1 Teclado)
INSERT INTO ITEM_PEDIDO (id_pedido, id_produto, quantidade, preco_unitario_venda) VALUES 
(2, 4, 1, 350.00);

-- Pedido 3 (Gabriel comprou 1 Processador)
INSERT INTO ITEM_PEDIDO (id_pedido, id_produto, quantidade, preco_unitario_venda) VALUES 
(3, 2, 1, 1200.00);