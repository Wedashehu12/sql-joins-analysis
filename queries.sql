--Cities with the most orders 

SELECT customers.customer_city,
COUNT (orders.order_id) AS Total_Orders
FROM customers
INNER JOIN orders
ON customers.customer_id=orders.customer_id

GROUP BY customer_city
ORDER BY Total_Orders DESC
LIMIT 10;
