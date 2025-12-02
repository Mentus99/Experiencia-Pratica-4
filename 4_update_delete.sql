USE TechZoneDB;


-- 1. Atualizar o preço do Mouse Gamer (Aumento de 10%)
UPDATE PRODUTO
SET preco_atual = 275.00
WHERE id_produto = 3;

-- 2. Atualizar o status do Pedido 2 para 'Pago'
UPDATE PEDIDO
SET status_pedido = 'Pago'
WHERE id_pedido = 2;

-- 3. Corrigir o email do cliente João
UPDATE CLIENTE
SET email = 'joao.silva@novoemail.com'
WHERE nome_completo = 'João Silva';


-- === DELETES (3 exemplos) ===

-- 1. Deletar um item de pedido específico (ex: cancelar o teclado do pedido 2)
DELETE FROM ITEM_PEDIDO
WHERE id_pedido = 2 AND id_produto = 4;

-- 2. Deletar o pedido 2 (agora que está vazio, podemos apagar o cabeçalho)
DELETE FROM PEDIDO
WHERE id_pedido = 2;

-- 3. Deletar a categoria 'Monitores' (Cuidado: só funciona se não tiver produtos vinculados, ou precisa deletar produtos antes)
-- Vamos deletar primeiro o produto Monitor para poder deletar a categoria
DELETE FROM PRODUTO WHERE nome_produto = 'Monitor 144hz';
DELETE FROM CATEGORIA WHERE nome_categoria = 'Monitores';