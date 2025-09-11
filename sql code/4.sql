-- Identify the most common pizza size ordered.
select p.size , count(o.order_details_id) as total_order
from order_details o join pizzas p
on o.pizza_id = p.pizza_id 
group by p.size
order by total_order desc
limit 1 ;