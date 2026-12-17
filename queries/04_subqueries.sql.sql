-- Find the second-highest-priced product.

SELECT 
    product_name, price
FROM
    products
WHERE
    price = (SELECT 
            MAX(price)
        FROM
            products
        WHERE
            price < (SELECT 
                    MAX(price)
                FROM
                    products));
                    
-- Find customers who placed more orders than the average customer.
SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > (
    SELECT AVG(customer_orders)
    FROM (
        SELECT COUNT(order_id) AS customer_orders
        FROM orders
        GROUP BY customer_id
    ) AS counts
);


  
                    