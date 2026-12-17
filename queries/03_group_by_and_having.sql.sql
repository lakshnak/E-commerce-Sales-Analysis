-- Find customers who have never placed an order.

SELECT 
    customer_name
FROM
    customers
        LEFT JOIN
    orders ON customers.customer_id = orders.customer_id
WHERE
    order_id IS NULL;

-- Find products that have never been ordered

SELECT 
    product_name
FROM
    products
        LEFT JOIN
    order_items ON products.product_id = order_items.product_id
WHERE
    order_items.product_id IS NULL;

-- Find customers whose total spending is greater than ₹5,000.

SELECT 
    customer_name, SUM(payments.amount) AS total
FROM
    customers
        INNER JOIN
    orders ON customers.customer_id = orders.customer_id
        INNER JOIN
    payments ON orders.order_id = payments.order_id
GROUP BY customers.customer_name , customers.customer_id
HAVING total > 5000;

-- Find the highest-priced product in each category.

SELECT
    c.category_name,
    p.product_name,
    p.price
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
);

-- Find the number of orders placed each month.

SELECT 
    COUNT(order_id) AS total_orders, MONTH(order_date) AS month
FROM
    orders
GROUP BY month
ORDER BY month;

-- Find the category with the highest revenue.

SELECT 
    c.category_name, SUM(o.quantity * o.unit_price) AS revenue
FROM
    categories c
        JOIN
    products p ON c.category_id = p.category_id
        JOIN
    order_items o ON p.product_id = o.product_id
GROUP BY c.category_name , c.category_id
ORDER BY revenue DESC
LIMIT 1;



 


