-- Join the necessary tables to find the total quantity of each pizza category ordered.
select pt.category , sum(o.quantity) as total_quantity 
from pizza_types pt join pizzas
on pt.pizza_type_id = pizzas.pizza_type_id
join order_details o
on pizzas.pizza_id = o.pizza_id
group by pt.category
order by total_quantity desc
limit 5;