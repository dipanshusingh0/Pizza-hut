select * 
from order_details od 
 join orders o
on od.order_id = o.order_id
join pizzas p 
on od.pizza_id = p.pizza_id 
join pizza_types pt
on p.pizza_type_id = pt.pizza_type_id ;