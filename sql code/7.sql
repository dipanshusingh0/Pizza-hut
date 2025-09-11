-- Determine the distribution of orders by hour of the day.
select hour(order_time) as hour_time  , count(order_id) as total_count
from orders 
group by hour_time
 ;