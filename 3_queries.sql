USE TechZoneDB;

-- 1. Listar todos os produtos e suas categorias (USANDO JOIN)
SELECT p.nome_produto, p.preco_atual, c.nome_categoria 
FROM PRODUTO p
INNER JOIN CATEGORIA c ON p.id_categoria = c.id_categoria;

-- 2. Listar os pedidos feitos pelo cliente "Gabriel Mendes" (USANDO WHERE)
SELECT ped.id_pedido, ped.data_pedido, ped.status_pedido, ped.valor_total
FROM PEDIDO ped
JOIN CLIENTE cli ON ped.id_cliente = cli.id_cliente
WHERE cli.nome_completo = 'Gabriel Mendes';

-- 3. Calcular o total vendido por status de pedido (USANDO GROUP BY)
SELECT status_pedido, SUM(valor_total) as total_receita
FROM PEDIDO
GROUP BY status_pedido;

-- 4. Listar produtos com estoque baixo (menor que 10) (USANDO LIMIT e ORDER BY)
SELECT nome_produto, qtd_estoque
FROM PRODUTO
WHERE qtd_estoque < 15
ORDER BY qtd_estoque ASC
LIMIT 5;