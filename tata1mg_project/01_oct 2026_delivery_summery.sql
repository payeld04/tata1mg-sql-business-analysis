use tata1mg_db;

#total orders, delivered orders, revenue and AOV of oct 2026

select count(order_id) total_orders from orders where year(order_datetime) = 2026 and month(order_datetime) =10;
select count(order_id) delivered_oreders from orders where order_status="Delivered" 
and year(order_datetime) = 2026 and month(order_datetime) = 10;

select sum(order_value) revenue from orders where order_status = "Delivered" 
and year(order_datetime) = 2026 and month(order_datetime) = 10;

select round(sum(order_value)/count(order_id),2) AOV from orders
where year(order_datetime) = 2026 and month(order_datetime) = 10;

-- or --

select count(*) as total_orders, sum(order_status = 'Delivered') as delivered_orders, 
sum(case when order_status = 'Delivered' then order_value end) as revenue, 
round(avg(case when order_status = 'Delivered' then order_value end), 2) as aov 
from orders where order_datetime >= '2026-10-01' and order_datetime < '2026-11-01';



