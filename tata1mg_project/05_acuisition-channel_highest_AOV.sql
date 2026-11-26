-- Identify which acquisition channel generates customers with the highest 
-- average order value. 

SELECT c.acquisition_channel,
COUNT(o.order_id) AS total_orders,
ROUND(AVG(o.order_value), 2) AS avg_order_value

FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.acquisition_channel
ORDER BY avg_order_value DESC;