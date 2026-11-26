#Compare cancellation rates between COD, UPI, Card and Wallet payment methods.

SELECT payment_mode,
COUNT(order_id) AS total_orders,
SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
ROUND(SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 
END)* 100.0 / COUNT(order_id),2) AS cancellation_rate
FROM orders
GROUP BY payment_mode
ORDER BY cancellation_rate DESC;