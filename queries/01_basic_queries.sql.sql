-- Display customer names and their cities.

select customer_name,city from customers;

-- Find products whose price is greater than ₹1,000

select product_name from products where price>1000;

-- Find the average price of all products.

select avg(price) from products;

-- Display the total number of orders placed by each customer.

SELECT 
    customers.customer_name,
    COUNT(orders.customer_id) AS total_orders
FROM
    customers
        JOIN
    orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_name, customers.customer_id;

-- Find the most expensive product.

SELECT 
    product_name, price
FROM
    products
WHERE
    price = (SELECT 
            MAX(price)
        FROM
            products);

-- Find the total quantity sold for each product.

SELECT 
    products.product_name,
    sum(order_items.quantity) AS quantity
FROM
    products
        JOIN
    order_items ON products.product_id = order_items.product_id
GROUP BY product_name;
