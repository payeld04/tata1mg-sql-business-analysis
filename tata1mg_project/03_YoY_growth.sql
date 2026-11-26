#compare fever and cold sales in sep-oct 2026 with sep-oct 2025, YoY growth

select * from products;
select * from orders;
select * from order_items;

with cte1 as (select cities.region,
orders.order_datetime,
order_items.quantity*order_items.unit_price as sales
from cities join customers
using(city_id)
join orders
using(customer_id)
join order_items
using(order_id)
join products
using(product_id)
where products.category = "Fever & cold"
and order_items.item_status = "Fulfilled"
and orders.order_status = "Delivered"),

CTE2025 as (select region, sum(sales) sales_25
from cte1 where order_datetime >= '2025-09-01' and order_datetime <= '2025-10-31'
group by region),

CTE2026 as (select region, sum(sales) sales_26
from cte1 where order_datetime >= '2026-09-01' and order_datetime <= '2026-10-31'
group by region)

select cte2025.region, cte2025.sales_25, cte2026.sales_26,
round(((cte2026.sales_26-cte2025.sales_25)/cte2025.sales_25)*100, 2) YOY
from cte2025 join cte2026
using(region)
order by YOY desc;

