#top 10 cities by total orders, % share of these cities to total orders

select * from customers;
select * from cities;
select * from orders;

select cities.city_name,
count(orders.order_id) total_orders,
concat(round((count(orders.order_id) / (select count(order_id) from orders))*100, 2), "%") percent_of_total
from cities join customers
on cities.city_id = customers.city_id
join orders
on customers.customer_id = orders.customer_id
group by cities.city_name
order by total_orders desc limit 10;

#for each express cities find the percent of express orders delivered after 60 mins

select * from orders;

with cte1 as(select cities.city_name, timestampdiff(minute, order_datetime, orders.delivered_datetime) minutes_taken
from cities join customers
using(city_id)
join orders
using(customer_id) where orders.delivery_type ="Express")

select city_name, 
count(minutes_taken) express_orders,
round((sum(minutes_taken > 60)/count(minutes_taken))*100, 2) percent_od_late_express_orders 
from cte1
group by city_name
order by percent_od_late_express_orders desc;

