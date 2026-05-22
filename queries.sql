
-- SQL JOINS ANALYSIS PROJECT
-- Ecommerce Customer & Orders Analysis
-
-- 1. TOP 10 CITIES WITH THE MOST ORDERS
-- Which customer cities generate the highest number of orders?

SELECT customers.customer_city,
       COUNT(orders.order_id) AS Total_Orders

FROM customers

INNER JOIN orders
ON customers.customer_id = orders.customer_id

GROUP BY customers.customer_city

ORDER BY Total_Orders DESC

LIMIT 10;


-- 2. CUSTOMER ORDERS USING LEFT JOIN
-- How can we view all customers and their order status?

SELECT customers.customer_id,
       customers.customer_city,
       orders.order_status

FROM customers

LEFT JOIN orders
ON customers.customer_id = orders.customer_id

LIMIT 10;


-- 3. DELIVERY STATUS CLASSIFICATION
-- Which orders are completed or still pending?

SELECT customers.customer_id,
       customers.customer_city,
       orders.order_status,

CASE
    WHEN orders.order_status = 'delivered'
    THEN 'Completed'

    ELSE 'Pending'
END AS Delivery_Status

FROM customers

INNER JOIN orders
ON customers.customer_id = orders.customer_id

LIMIT 20;

-- 4. ORDER STATUS SUMMARY
-- How many orders exist for each order status?

SELECT order_status,
       COUNT(order_id) AS Total_Orders

FROM orders

GROUP BY order_status

ORDER BY Total_Orders DESC;


-- 5. TOTAL CUSTOMERS BY CITY
-- Which cities have the highest number of customers?

SELECT customer_city,
       COUNT(customer_id) AS Total_Customers

FROM customers

GROUP BY customer_city

ORDER BY Total_Customers DESC

LIMIT 10;