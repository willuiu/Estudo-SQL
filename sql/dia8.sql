-- Consultas SQL --

-- 1. 10 pedidos mais recentes.

SELECT * FROM orders ORDER BY order_purchase_timestamp DESC LIMIT 10;

-- 2. Pedidos cancelados.

SELECT * FROM orders WHERE order_status = 'canceled' LIMIT 5;

-- 3. Pedidos atrasados.

SELECT * FROM orders WHERE order_delivered_customer_date > order_estimated_delivery_date;

-- 4. Pedidos distintos em ordem alfabética.

SELECT DISTINCT * FROM orders ORDER BY order_status ASC LIMIT 5;

-- 5. Produtos mais pesados.

SELECT * FROM products ORDER BY product_weight_g DESC LIMIT 5;

--6. Mostra somente "Cama" em produtos.

SELECT * FROM products WHERE product_category_name LIKE '%cama%'LIMIT 5;

--7. Mostra produtos com preço entre 100 e 200 e frete maior que 30.

SELECT * FROM order_items WHERE price >= 100 AND price <= 200 AND freight_value > 30 LIMIT 5;

--8. Mostra clientes dos estados SP, RJ e MG.

SELECT * FROM customers WHERE customer_state IN ('SP', 'RJ', 'MG') LIMIT 5;

--9. Mostra pedidos que não foram entregues e não foram cancelados.

SELECT * FROM orders WHERE order_delivered_customer_date IS NULL AND order_status NOT LIKE '%canceled%' AND order_status IS NOT NULL LIMIT 5;

--10. Mostra os 5 produtos mais caros.

SELECT * FROM order_items ORDER BY price DESC LIMIT 5;
