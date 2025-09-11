-- List the top 5 most ordered pizza types along with their quantities.
SELECT 
    pt.name, SUM(o.quantity) AS total_quantity
FROM
    pizza_types pt
        JOIN
    pizzas ON pt.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details o ON pizzas.pizza_id = o.pizza_id
GROUP BY pt.name
ORDER BY total_quantity DESC
LIMIT 5;