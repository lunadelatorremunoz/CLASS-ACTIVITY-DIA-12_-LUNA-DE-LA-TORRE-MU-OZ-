USE w3schools;

SELECT c.customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

SELECT o.order_id, o.order_date, o.status, c.customer_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id;

SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 5;

SELECT c.customer_name, COUNT(o.order_id) AS pedidos_shipped
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_id;

SELECT c.customer_name, COUNT(o.order_id) AS pedidos_pending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Pending'
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3;

SELECT DISTINCT c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE YEAR(o.order_date) = 2024;

SELECT o.order_id, o.order_date, c.customer_name, c.country
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.country IN ('Spain', 'Mexico');

SELECT customer_name
FROM customers
WHERE customer_name LIKE 'J%';

SELECT order_id, order_date, status
FROM orders
WHERE order_date BETWEEN '2024-02-01' AND '2024-04-30';

SELECT order_id, order_date, status
FROM orders
WHERE status IN ('Pending','Cancelled');

SELECT o.order_id, o.order_date, c.customer_name, c.country
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.country = 'Spain' AND o.status = 'Shipped';

SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id 
    AND YEAR(o.order_date) = 2024;

SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3;

SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3;

SELECT c.customer_name, COUNT(o.order_id) AS pedidos_shipped
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 5;

SELECT c.customer_name, o.status, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, o.status;

SELECT c.customer_name,
       CASE o.status
           WHEN 'Shipped' THEN 'Pedido enviado'
           WHEN 'Pending' THEN 'Pedido pendiente'
           WHEN 'Cancelled' THEN 'Pedido cancelado'
       END AS mensaje
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
