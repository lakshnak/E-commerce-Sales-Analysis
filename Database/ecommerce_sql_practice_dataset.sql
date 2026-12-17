CREATE DATABASE IF NOT EXISTS ecommerce_practice;
USE ecommerce_practice;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers VALUES
(1,'Aarav Sharma','Chennai','2024-11-10'),
(2,'Diya Iyer','Bengaluru','2024-11-18'),
(3,'Rohan Mehta','Mumbai','2024-12-02'),
(4,'Ananya Rao','Hyderabad','2024-12-15'),
(5,'Kabir Nair','Chennai','2025-01-05'),
(6,'Meera Das','Kolkata','2025-01-12'),
(7,'Ishaan Patel','Ahmedabad','2025-01-20'),
(8,'Sara Khan','Pune','2025-02-01'),
(9,'Vikram Reddy','Hyderabad','2025-02-10'),
(10,'Nisha Menon','Kochi','2025-02-18'),
(11,'Aditya Singh','Delhi','2025-03-03'),
(12,'Tara Joseph','Chennai','2025-03-14');

INSERT INTO categories VALUES
(1,'Electronics'),
(2,'Home & Kitchen'),
(3,'Books'),
(4,'Clothing'),
(5,'Sports');

INSERT INTO products VALUES
(101,'Wireless Mouse',1,799.00),
(102,'Bluetooth Headphones',1,2499.00),
(103,'USB-C Charger',1,999.00),
(104,'Coffee Maker',2,3499.00),
(105,'Mixer Grinder',2,2899.00),
(106,'Desk Lamp',2,1199.00),
(107,'SQL for Beginners',3,599.00),
(108,'Data Analytics Handbook',3,899.00),
(109,'Cotton T-Shirt',4,499.00),
(110,'Running Shoes',4,2199.00),
(111,'Yoga Mat',5,799.00),
(112,'Cricket Bat',5,1599.00),
(113,'Laptop Stand',1,1499.00),
(114,'Water Bottle',5,399.00);

INSERT INTO orders VALUES
(1001,1,'2025-03-01','Delivered'),
(1002,2,'2025-03-02','Delivered'),
(1003,3,'2025-03-03','Shipped'),
(1004,1,'2025-03-05','Delivered'),
(1005,4,'2025-03-06','Cancelled'),
(1006,5,'2025-03-08','Delivered'),
(1007,6,'2025-03-10','Delivered'),
(1008,7,'2025-03-11','Processing'),
(1009,8,'2025-03-13','Delivered'),
(1010,9,'2025-03-15','Shipped'),
(1011,2,'2025-03-17','Delivered'),
(1012,10,'2025-03-19','Delivered'),
(1013,11,'2025-03-21','Cancelled'),
(1014,12,'2025-03-22','Delivered'),
(1015,3,'2025-03-24','Delivered'),
(1016,5,'2025-03-26','Processing'),
(1017,7,'2025-03-28','Delivered'),
(1018,8,'2025-03-30','Delivered'),
(1019,4,'2025-04-02','Delivered'),
(1020,6,'2025-04-04','Shipped'),
(1021,9,'2025-04-06','Delivered'),
(1022,10,'2025-04-08','Delivered'),
(1023,1,'2025-04-10','Delivered'),
(1024,11,'2025-04-12','Processing'),
(1025,12,'2025-04-14','Delivered'),
(1026,2,'2025-04-16','Delivered'),
(1027,8,'2025-04-18','Cancelled'),
(1028,5,'2025-04-20','Delivered'),
(1029,3,'2025-04-22','Delivered'),
(1030,7,'2025-04-24','Delivered');

INSERT INTO order_items VALUES
(1,1001,101,2,799.00),
(2,1001,107,1,599.00),
(3,1002,102,1,2499.00),
(4,1002,109,2,499.00),
(5,1003,110,1,2199.00),
(6,1003,111,1,799.00),
(7,1004,104,1,3499.00),
(8,1004,106,2,1199.00),
(9,1005,105,1,2899.00),
(10,1006,103,2,999.00),
(11,1006,108,1,899.00),
(12,1007,109,3,499.00),
(13,1007,114,2,399.00),
(14,1008,112,1,1599.00),
(15,1008,111,2,799.00),
(16,1009,102,1,2499.00),
(17,1009,113,1,1499.00),
(18,1010,104,1,3499.00),
(19,1010,107,2,599.00),
(20,1011,101,1,799.00),
(21,1011,103,1,999.00),
(22,1012,105,1,2899.00),
(23,1012,106,1,1199.00),
(24,1013,110,1,2199.00),
(25,1014,108,2,899.00),
(26,1014,109,1,499.00),
(27,1015,102,2,2499.00),
(28,1015,113,1,1499.00),
(29,1016,104,1,3499.00),
(30,1016,114,3,399.00),
(31,1017,111,1,799.00),
(32,1017,112,1,1599.00),
(33,1018,101,2,799.00),
(34,1018,107,1,599.00),
(35,1019,103,1,999.00),
(36,1019,105,1,2899.00),
(37,1020,110,2,2199.00),
(38,1020,109,2,499.00),
(39,1021,104,1,3499.00),
(40,1021,102,1,2499.00),
(41,1022,106,2,1199.00),
(42,1022,114,2,399.00),
(43,1023,113,1,1499.00),
(44,1023,108,1,899.00),
(45,1024,112,1,1599.00),
(46,1025,105,1,2899.00),
(47,1025,101,1,799.00),
(48,1026,102,1,2499.00),
(49,1026,109,2,499.00),
(50,1027,111,1,799.00),
(51,1028,104,1,3499.00),
(52,1028,103,1,999.00),
(53,1029,107,2,599.00),
(54,1029,113,1,1499.00),
(55,1030,110,1,2199.00),
(56,1030,114,2,399.00);

INSERT INTO payments VALUES
(5001,1001,'2025-03-01',2197.00,'UPI','Paid'),
(5002,1002,'2025-03-02',3497.00,'Card','Paid'),
(5003,1003,'2025-03-03',2998.00,'UPI','Paid'),
(5004,1004,'2025-03-05',5897.00,'Card','Paid'),
(5005,1005,'2025-03-06',2899.00,'UPI','Refunded'),
(5006,1006,'2025-03-08',2897.00,'Cash','Paid'),
(5007,1007,'2025-03-10',2295.00,'UPI','Paid'),
(5008,1008,'2025-03-11',3197.00,'Card','Pending'),
(5009,1009,'2025-03-13',3998.00,'Card','Paid'),
(5010,1010,'2025-03-15',4697.00,'UPI','Paid'),
(5011,1011,'2025-03-17',1798.00,'Cash','Paid'),
(5012,1012,'2025-03-19',4098.00,'Card','Paid'),
(5013,1013,'2025-03-21',2199.00,'UPI','Refunded'),
(5014,1014,'2025-03-22',2297.00,'UPI','Paid'),
(5015,1015,'2025-03-24',6497.00,'Card','Paid'),
(5016,1016,'2025-03-26',4696.00,'UPI','Pending'),
(5017,1017,'2025-03-28',2398.00,'Cash','Paid'),
(5018,1018,'2025-03-30',2197.00,'UPI','Paid'),
(5019,1019,'2025-04-02',3898.00,'Card','Paid'),
(5020,1020,'2025-04-04',5396.00,'UPI','Paid'),
(5021,1021,'2025-04-06',5998.00,'Card','Paid'),
(5022,1022,'2025-04-08',3196.00,'Cash','Paid'),
(5023,1023,'2025-04-10',2398.00,'UPI','Paid'),
(5024,1024,'2025-04-12',1599.00,'Card','Pending'),
(5025,1025,'2025-04-14',3698.00,'UPI','Paid'),
(5026,1026,'2025-04-16',3497.00,'Card','Paid'),
(5027,1027,'2025-04-18',799.00,'UPI','Refunded'),
(5028,1028,'2025-04-20',4498.00,'Card','Paid'),
(5029,1029,'2025-04-22',2697.00,'UPI','Paid'),
(5030,1030,'2025-04-24',2997.00,'Cash','Paid');

-- Table preview:


SELECT * FROM customers;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;



