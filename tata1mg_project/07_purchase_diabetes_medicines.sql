#Find customers who purchased Diabetes medicines in at least 3 different orders but placed no orders in October 2026.

SELECT c.customer_id, c.customer_name,
COUNT(DISTINCT o.order_id) AS diabetes_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE p.category = 'Diabetes'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) >= 3
AND NOT EXISTS (
    SELECT 1
    FROM orders oct
    WHERE oct.customer_id = c.customer_id
      AND oct.order_datetime >= '2026-10-01'
      AND oct.order_datetime < '2026-11-01'
)
ORDER BY diabetes_orders DESC;