#Find which hour has the highest average delivery time for Express orders in Pune.

USE tata1mg_db;
SELECT * FROM orders;
SELECT HOUR(o.order_datetime) AS order_hour,
COUNT(o.order_id) AS total_orders,
ROUND(AVG(TIMESTAMPDIFF(minute, o.order_datetime, o.delivered_datetime)),2) 
AS avg_delivery_time_minutes

FROM orders o JOIN customers c ON o.customer_id = c.customer_id
JOIN cities ct ON c.city_id=ct.city_id
WHERE ct.city_name = 'Pune'
AND o.delivery_type = 'Express'
AND o.order_status = 'Delivered'
AND o.delivered_datetime IS NOT NULL

GROUP BY HOUR(o.order_datetime)
ORDER BY avg_delivery_time_minutes DESC;