/*
USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'retail_store_db')
BEGIN
    ALTER DATABASE retail_store_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE retail_store_db;
END
GO

CREATE DATABASE retail_store_db;
GO

USE retail_store_db;
GO

CREATE TABLE orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    customer_name VARCHAR(50),
    city VARCHAR(50),
    region VARCHAR(30),
    category VARCHAR(40),
    product_name VARCHAR(60),
    quantity INT,
    unit_price DECIMAL(10, 2),
    discount DECIMAL(10, 2),
    order_status VARCHAR(20),
    payment_method VARCHAR(20),
    order_date DATE
);
GO

INSERT INTO orders (customer_name, city, region, category, product_name, quantity, unit_price, discount, order_status, payment_method, order_date) VALUES
('Aarav Sharma', 'Mumbai', 'West', 'Electronics', 'Wireless Mouse', 2, 1200.00, 100.00, 'Delivered', 'UPI', '2026-01-05'),
('Priya Patel', 'Ahmedabad', 'West', 'Clothing', 'Cotton T-Shirt', 4, 600.00, 0.00, 'Delivered', 'Credit Card', '2026-01-07'),
('Rohan Verma', 'Delhi', 'North', 'Electronics', 'Mechanical Keyboard', 1, 4500.00, 500.00, 'Delivered', 'Debit Card', '2026-01-10'),
('Sneha Reddy', 'Hyderabad', 'South', 'Home & Kitchen', 'Coffee Maker', 1, 3200.00, 200.00, 'Cancelled', 'UPI', '2026-01-12'),
('Vikram Singh', 'Jaipur', 'North', 'Furniture', 'Office Chair', 2, 7500.00, 1000.00, 'Delivered', 'Credit Card', '2026-01-15'),
('Ananya Nair', 'Bengaluru', 'South', 'Electronics', 'USB-C Hub', 3, 1500.00, 150.00, 'Delivered', 'UPI', '2026-01-18'),
('Aarav Sharma', 'Mumbai', 'West', 'Electronics', 'Wireless Mouse', 1, 1200.00, 0.00, 'Delivered', 'UPI', '2026-01-20'),
('Kabir Das', 'Kolkata', 'East', 'Books', 'SQL Mastery Guide', 5, 550.00, 50.00, 'Delivered', 'Cash', '2026-01-22'),
('Meera Joshi', 'Pune', 'West', 'Clothing', 'Denim Jacket', 2, 2200.00, 300.00, 'Returned', 'Credit Card', '2026-01-25'),
('Arjun Rao', 'Chennai', 'South', 'Electronics', 'Noise Cancelling Headphones', 1, 8500.00, 800.00, 'Delivered', 'Credit Card', '2026-01-28'),
('Priya Patel', 'Ahmedabad', 'West', 'Home & Kitchen', 'Air Fryer', 1, 6500.00, 500.00, 'Delivered', 'UPI', '2026-02-02'),
('Neha Gupta', 'Delhi', 'North', 'Clothing', 'Running Shoes', 2, 3400.00, 400.00, 'Delivered', 'Debit Card', '2026-02-04'),
('Siddharth Malhotra', 'Mumbai', 'West', 'Furniture', 'Study Desk', 1, 11000.00, 1200.00, 'Pending', 'Credit Card', '2026-02-06'),
('Divya Menon', 'Bengaluru', 'South', 'Books', 'Clean Code', 3, 800.00, 0.00, 'Delivered', 'UPI', '2026-02-09'),
('Rahul Bose', 'Kolkata', 'East', 'Electronics', 'Smart Watch', 2, 5000.00, 500.00, 'Delivered', 'Credit Card', '2026-02-11'),
('Aarav Sharma', 'Mumbai', 'West', 'Home & Kitchen', 'Blender', 1, 2800.00, 200.00, 'Delivered', 'UPI', '2026-02-14'),
('Pooja Hegde', 'Hyderabad', 'South', 'Clothing', 'Cotton T-Shirt', 6, 600.00, 300.00, 'Delivered', 'Cash', '2026-02-16'),
('Karan Johar', 'Delhi', 'North', 'Electronics', 'Webcam HD', 2, 2600.00, 200.00, 'Cancelled', 'UPI', '2026-02-18'),
('Ananya Nair', 'Bengaluru', 'South', 'Electronics', 'Mechanical Keyboard', 2, 4500.00, 400.00, 'Delivered', 'Credit Card', '2026-02-20'),
('Vikram Singh', 'Jaipur', 'North', 'Books', 'Data Engineering Basics', 4, 700.00, 100.00, 'Delivered', 'UPI', '2026-02-22'),
('Sneha Reddy', 'Hyderabad', 'South', 'Furniture', 'Bookshelf', 2, 4200.00, 400.00, 'Delivered', 'Debit Card', '2026-02-25'),
('Rohan Verma', 'Delhi', 'North', 'Electronics', 'Wireless Mouse', 5, 1200.00, 500.00, 'Delivered', 'UPI', '2026-02-27'),
('Meera Joshi', 'Pune', 'West', 'Clothing', 'Running Shoes', 1, 3400.00, 0.00, 'Delivered', 'UPI', '2026-03-01'),
('Arjun Rao', 'Chennai', 'South', 'Home & Kitchen', 'Coffee Maker', 2, 3200.00, 300.00, 'Delivered', 'Credit Card', '2026-03-03'),
('Kabir Das', 'Kolkata', 'East', 'Electronics', 'USB-C Hub', 4, 1500.00, 300.00, 'Pending', 'Debit Card', '2026-03-05'),
('Neha Gupta', 'Delhi', 'North', 'Furniture', 'Office Chair', 3, 7500.00, 1500.00, 'Delivered', 'Credit Card', '2026-03-08'),
('Divya Menon', 'Bengaluru', 'South', 'Electronics', 'Smart Watch', 1, 5000.00, 0.00, 'Returned', 'UPI', '2026-03-10'),
('Siddharth Malhotra', 'Mumbai', 'West', 'Clothing', 'Denim Jacket', 3, 2200.00, 400.00, 'Delivered', 'UPI', '2026-03-12'),
('Pooja Hegde', 'Hyderabad', 'South', 'Books', 'SQL Mastery Guide', 2, 550.00, 0.00, 'Delivered', 'Cash', '2026-03-15'),
('Rahul Bose', 'Kolkata', 'East', 'Home & Kitchen', 'Air Fryer', 2, 6500.00, 800.00, 'Delivered', 'Credit Card', '2026-03-18');
GO

-- Verify all 30 rows inserted cleanly
SELECT * FROM orders;
GO



Database Check: Show all tables inside the retail_store_db database.

SELECT * FROM retail_store_db.sys.tables;   // so sys stand for systemto cheak all tables from particular database we need to 



Display every column and every row from the orders table.

SELECT * FROM  orders;



Specific Columns: Retrieve only the customer_name, product_name, quantity, and unit_price for all orders.

SELECT customer_name,product_name,quantity,unit_price FROM orders;

Calculated Column: Show order_id, product_name, and calculate the gross amount (quantity * unit_price) as gross_total for each order.

SELECT 
    order_id, 
    product_name, 
    quantity * unit_price AS gross_total
FROM orders;


Net Revenue Calculation: Display order_id, customer_name, and the final net amount ((quantity * unit_price) - discount) as net_amount 

SELECT 
    order_id,
    customer_name,
    ((quantity * unit_price) - discount) as net_amount
FROM orders;


Unique Cities: The marketing team wants a list of all unique cities where orders have been placed (no duplicates). 


SELECT DISTINCT city
FROM orders;



SELECT DISTINCT 
    category, 
    payment_method
FROM orders;




SELECT COUNT(DISTINCT customer_name) AS unique_customers
FROM orders;



--level 2--

SELECT * FROM  orders;

SELECT * FROM  orders
where order_status='Delivered';

SELECT * FROM  orders
where unit_price > 4000;

SELECT * FROM  orders
where region='West' AND order_status ='Delivered';

SELECT * FROM  orders
where payment_method ='UPI' OR payment_method ='Cash';

SELECT * 
FROM orders
WHERE city IN ('Delhi', 'Mumbai', 'Bengaluru');

SELECT *
FROM orders
WHERE order_status NOT IN ('Cancelled', 'Returned');

SELECT *
FROM orders
WHERE order_date Between '2026-02-01' AND '2026-02-28';

SELECT *
FROM orders
WHERE product_name LIKE '%Chair%'
   OR product_name LIKE '%Desk%';

SELECT *
FROM orders
WHERE category='Electronics' AND discount=0;

*/


--level 3 ---

SELECT DISTINCT
customer_name
from orders
order by 
customer_name ASC;

SELECT * from orders
order by 
unit_price DESC;

SELECT * FROM orders
order by 
region ASC,
order_date
DESC;

SELECT TOP 5 *
FROM orders
order by
quantity DESC;

SELECT TOP 3 *
FROM orders
order by
discount DESC;

SELECT TOP 2 *
FROM orders
WHERE order_status = 'Delivered'
ORDER BY order_date DESC;

SELECT TOP 5 
*,
((quantity * unit_price)-discount) as Net_amount
FROM orders
where order_status='Delivered'
order by ((quantity * unit_price)-discount)
DESC;


SELECT DISTINCT TOP 3 city
FROM orders
WHERE category = 'Electronics'
ORDER BY city ASC;

   --- levle 4 ----

SELECT * FROM orders;
SELECT    order_status,
Count(order_status) AS total_order
from orders
group by order_status

SELECT category ,
sum(quantity) as totoal_qantity
from orders
group by category;

SELECT region,
(SUM(quantity * unit_price)) as total_reveues
from orders
group by region;

SELECT category,
AVG(unit_price) AS Avg_unit_price
from orders
group by category;

SELECT city,
MIN(quantity) as Min_qantity,
Max(quantity) as max_qantity
from orders
group by city

SELECT  customer_name,
COUNT(order_status) as total_order
from orders
group by customer_name

SELECT payment_method,
sum(quantity) as total_qantity,
sum(discount) as total_discount
from orders
group by payment_method
order by payment_method ASC;


SELECT region, category, COUNT(*) AS total_orders
FROM orders
GROUP BY region, category;

SELECT * FROM orders

SELECT city,
SUM(((quantity*unit_price)-discount))as total_revenues
from orders
where order_status='Delivered'
group by city