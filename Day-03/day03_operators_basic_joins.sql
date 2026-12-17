/*
USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'ecommerce_joins_db')
BEGIN
    ALTER DATABASE ecommerce_joins_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ecommerce_joins_db;
END
GO

CREATE DATABASE ecommerce_joins_db;
GO

USE ecommerce_joins_db;
GO

-- 1. Customers Table (includes referral_id for Self-Join & customers with 0 orders)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY IDENTITY(1,1),
    full_name VARCHAR(60) NOT NULL,
    city VARCHAR(40),
    region VARCHAR(20),
    referral_id INT NULL,
    signup_date DATE
);
GO

-- 2. Products Table (includes unsold products & coded SKUs for LIKE wildcards)
CREATE TABLE products (
    product_id INT PRIMARY KEY IDENTITY(101,1),
    sku_code VARCHAR(20) UNIQUE,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(40),
    unit_price DECIMAL(10,2),
    stock_qty INT,
    promo_note VARCHAR(80)
);
GO

-- 3. Orders Table (includes NULL customer_id for guest orders & NULL discount_amount)
CREATE TABLE orders (
    order_id INT PRIMARY KEY IDENTITY(1001,1),
    customer_id INT NULL FOREIGN KEY REFERENCES customers(customer_id),
    order_date DATE,
    shipping_fee DECIMAL(10,2),
    discount_amount DECIMAL(10,2) NULL,
    status VARCHAR(20)
);
GO

-- 4. Order Items Bridge Table (Many-to-Many link between Orders & Products)
CREATE TABLE order_items (
    item_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT FOREIGN KEY REFERENCES orders(order_id),
    product_id INT FOREIGN KEY REFERENCES products(product_id),
    quantity INT
);
GO

-- 5. Staff Table (Self-referencing manager_id for Employee-Manager Self Joins)
CREATE TABLE staff (
    staff_id INT PRIMARY KEY IDENTITY(501,1),
    staff_name VARCHAR(60) NOT NULL,
    role VARCHAR(40),
    city VARCHAR(40),
    salary DECIMAL(10,2),
    manager_id INT NULL FOREIGN KEY REFERENCES staff(staff_id)
);
GO

-- 6. Discount Slabs Table (No Foreign Key — built for Non-Equi BETWEEN Joins)
CREATE TABLE discount_slabs (
    slab_id INT PRIMARY KEY IDENTITY(1,1),
    slab_name VARCHAR(20),
    min_spend DECIMAL(10,2),
    max_spend DECIMAL(10,2),
    cashback_pct DECIMAL(5,2)
);
GO

-- Populate Customers (IDs 1 to 8; IDs 7 & 8 have 0 orders)
INSERT INTO customers (full_name, city, region, referral_id, signup_date) VALUES
('Aarav Sharma', 'Mumbai', 'West', NULL, '2026-01-05'),
('Priya Patel', 'Ahmedabad', 'West', 1, '2026-01-12'),
('Rohan Verma', 'Delhi', 'North', 1, '2026-01-20'),
('Ananya Nair', 'Bengaluru', 'South', NULL, '2026-02-02'),
('Vikram Singh', 'Jaipur', 'North', 3, '2026-02-10'),
('Sneha Reddy', 'Hyderabad', 'South', 4, '2026-02-18'),
('Kabir Das', 'Kolkata', 'East', NULL, '2026-03-01'),
('Meera Joshi', 'Pune', 'West', 2, '2026-03-05');
GO

-- Populate Products (IDs 101 to 108; IDs 107 & 108 have 0 orders)
INSERT INTO products (sku_code, product_name, category, unit_price, stock_qty, promo_note) VALUES
('PRD-015', 'Smart Wireless Mouse', 'Electronics', 1200.00, 45, 'Flat 10% cashback'),
('PRD-025', 'Mechanical Keyboard Pro', 'Electronics', 4500.00, 8, 'Limited stock'),
('PRD-035', 'Ergonomic Office Chair', 'Furniture', 8500.00, 5, 'Free assembly'),
('PRD-045', 'Cotton Polo T-Shirt', 'Clothing', 800.00, 60, 'Buy 2 get 15% off'),
('PRD-055', 'SQL Mastery Guide', 'Books', 650.00, 30, 'Bestseller'),
('PRD-065', 'Smart Air Fryer Pro', 'Home & Kitchen', 6200.00, 12, 'Flat 10% cashback'),
('PRD-075', 'Standing Study Desk', 'Furniture', 12500.00, 0, 'Out of stock'),
('PRD-085', 'Clean Architecture', 'Books', 950.00, 20, 'New arrival');
GO

-- Populate Orders (IDs 1001 to 1010; IDs 1009 & 1010 are Guest Orders with customer_id = NULL)
INSERT INTO orders (customer_id, order_date, shipping_fee, discount_amount, status) VALUES
(1, '2026-01-10', 100.00, 150.00, 'Delivered'),
(2, '2026-01-15', 0.00, 0.00, 'Delivered'),
(3, '2026-01-25', 150.00, 300.00, 'Delivered'),
(4, '2026-02-05', 0.00, 500.00, 'Delivered'),
(1, '2026-02-12', 80.00, NULL, 'Shipped'),
(5, '2026-02-20', 200.00, 0.00, 'Cancelled'),
(6, '2026-03-02', 0.00, 400.00, 'Delivered'),
(4, '2026-03-08', 120.00, NULL, 'Pending'),
(NULL, '2026-03-10', 90.00, 50.00, 'Delivered'),
(NULL, '2026-03-12', 150.00, 0.00, 'Pending');
GO

-- Populate Order Items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1001, 101, 2),
(1001, 105, 1),
(1002, 104, 3),
(1003, 102, 1),
(1003, 101, 1),
(1004, 103, 1),
(1005, 106, 1),
(1006, 104, 2),
(1007, 106, 2),
(1008, 102, 1),
(1009, 105, 2),
(1010, 101, 1);
GO

-- Populate Staff (IDs 501 to 506; 501 is CEO with manager_id = NULL)
INSERT INTO staff (staff_name, role, city, salary, manager_id) VALUES
('Rajesh Deshmukh', 'VP Engineering', 'Mumbai', 180000.00, NULL),
('Neha Kulkarni', 'Engineering Manager', 'Bengaluru', 135000.00, 501),
('Amitabh Joshi', 'Operations Manager', 'Delhi', 125000.00, 501),
('Suresh Menon', 'Senior Data Analyst', 'Bengaluru', 85000.00, 502),
('Kavita Rao', 'Senior Data Analyst', 'Mumbai', 82000.00, 502),
('Deepak Verma', 'Logistics Lead', 'Delhi', 65000.00, 503);
GO

-- Populate Discount Slabs
INSERT INTO discount_slabs (slab_name, min_spend, max_spend, cashback_pct) VALUES
('Bronze', 0.00, 2999.99, 2.00),
('Silver', 3000.00, 7999.99, 5.00),
('Gold', 8000.00, 14999.99, 10.00),
('Platinum', 15000.00, 999999.99, 15.00);
GO
*/
--NOTES--

SELECT * FROM customers;
SELECT * FROM discount_slabs;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM products;
SELECt * FROM staff;

--level 01--

SELECT
    order_id,
    shipping_fee,
    (shipping_fee + 50) AS updated_shipping
FROM orders;

-- Q2: Simple Subtraction (-)
SELECT
    order_id,
    shipping_fee,
    discount_amount,
    (shipping_fee - discount_amount) AS net_fee
FROM orders;

-- Q3: Simple Multiplication (*)
SELECT
    product_name,
    unit_price,
    (unit_price * 2) AS price_for_two
FROM products;

-- Q4: Simple Division (/)
SELECT
    product_name,
    stock_qty,
    (stock_qty / 2) AS half_stock
FROM products;

-- Q5: Modulo (%) — Even order IDs
SELECT *
FROM orders
WHERE order_id % 2 = 0;

-- Q6: Equals (=)
SELECT *
FROM customers
WHERE city = 'Mumbai';

-- Q7: Not Equals (!= or <>)
SELECT *
FROM orders
WHERE status <> 'Cancelled';

-- Q8: Greater Than (>)
SELECT *
FROM products
WHERE unit_price > 2000;

-- Q9: Less Than or Equal (<=)
SELECT *
FROM products
WHERE stock_qty <= 10;

-- Q10: Column vs. Column
SELECT *
FROM orders
WHERE shipping_fee > discount_amount;


-- Q11: AND (Both conditions true)
SELECT *
FROM customers
WHERE city = 'Mumbai'
  AND region = 'West';

-- Q12: OR (Either condition true)
SELECT *
FROM customers
WHERE city = 'Mumbai'
   OR city = 'Delhi';

-- Q13: AND + OR with Parentheses
SELECT *
FROM orders
WHERE status = 'Delivered'
  AND (shipping_fee = 0 OR discount_amount > 200);

-- Q14: NOT
SELECT *
FROM products
WHERE NOT category = 'Books';

-- Q15: IN
SELECT *
FROM customers
WHERE city IN ('Mumbai', 'Pune', 'Jaipur');

-- Q16: NOT IN
SELECT *
FROM orders
WHERE status NOT IN ('Cancelled', 'Pending');

-- Q17: BETWEEN (Inclusive)
SELECT *
FROM products
WHERE unit_price BETWEEN 1000 AND 5000;

-- Q18: NOT BETWEEN
SELECT *
FROM orders
WHERE shipping_fee NOT BETWEEN 50 AND 150;

-- Q19: LIKE (%)
SELECT *
FROM products
WHERE product_name LIKE 'Smart%';

-- Q20: LIKE (_ single character)
SELECT *
FROM products
WHERE sku_code LIKE 'PRD-0_5';

-- Q21: IS NULL (Guest orders)
SELECT *
FROM orders
WHERE customer_id IS NULL;

-- Q22: COALESCE (Replacing NULL with 0)
SELECT
    order_id,
    COALESCE(discount_amount, 0) AS final_discount
FROM orders;

SELECT 
c.full_name,
o.order_id,
o.order_date
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id=o.customer_id;

SELECT
    o.order_id,
    o.order_date,
    oi.product_id,
    oi.quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id;

SELECT
    oa.order_id,
    p.product_name,
    oa.quantity,
    p.unit_price
FROM order_items AS oa
INNER JOIN products AS p
    ON oa.product_id = p.product_id;

-- Q26: INNER JOIN + WHERE
SELECT
    c.full_name,
    o.order_id,
    o.status
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.status = 'Delivered';

-- Q27: Basic LEFT JOIN (Customers & Orders)
SELECT
    c.full_name,
    o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Q28: LEFT JOIN (Products & Order Items)
SELECT
    p.product_name,
    oi.order_id
FROM products AS p
LEFT JOIN order_items AS oi
    ON p.product_id = oi.product_id;

-- Q29: Basic RIGHT JOIN (Customers & Orders)
SELECT
    c.full_name,
    o.order_id
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- Q30: RIGHT JOIN with WHERE (Orders placed on or after '2026-03-01')
SELECT
    c.full_name,
    o.order_id,
    o.order_date
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_date >= '2026-03-01';

-- Q31: Basic FULL OUTER JOIN (Customers & Orders)
SELECT
    c.full_name,
    c.customer_id,
    o.order_id
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Q32: Simple Calculation Inside INNER JOIN
SELECT
    p.product_name,
    oi.quantity,
    p.unit_price,
    (oi.quantity * p.unit_price) AS line_total
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id;
-- Q33: 3-Table Simple INNER JOIN (Orders -> Order Items -> Products)
SELECT
    o.order_id,
    o.order_date,
    p.product_name,
    oi.quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;

-- Q34: 4-Table Simple INNER JOIN (Customers -> Orders -> Order Items -> Products)
SELECT
    c.full_name,
    p.product_name,
    oi.quantity,
    o.status
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
    WHERE o.status='Delivered';

-- Q35: Left Anti-Join (Customers with NO Orders)
SELECT
    c.customer_id,
    c.full_name,
    c.city
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q36: Left Anti-Join (Unsold Products)
SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products AS p
LEFT JOIN order_items AS oi
    ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- Q37: Right Anti-Join (Guest Orders Only)
SELECT
    o.order_id,
    o.order_date,
    o.status
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- Q38: Full Anti-Join (All Unmatched Rows from Both Sides)
SELECT
    c.customer_id,
    c.full_name,
    o.order_id,
    o.status
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL
   OR o.order_id IS NULL;

-- Q39: Simple CROSS JOIN (All 32 Customer × Slab Combinations)
SELECT
    c.full_name,
    s.slab_name
FROM customers AS c
CROSS JOIN discount_slabs AS s;

-- Q40: Simple Self Join (Staff & Manager)
SELECT
    e.staff_name AS employee_name,
    m.staff_name AS manager_name
FROM staff AS e
LEFT JOIN staff AS m
    ON e.manager_id = m.staff_id;

-- Q41: Self Join with COALESCE (Replace NULL Manager)
SELECT
    e.staff_name AS employee_name,
    COALESCE(m.staff_name, 'CEO / No Manager') AS manager_name
FROM staff AS e
LEFT JOIN staff AS m
    ON e.manager_id = m.staff_id;

-- Q42: Self Join (Customer Referrals)
SELECT
    c.full_name AS customer_name,
    COALESCE(r.full_name, 'Direct Signup') AS referred_by
FROM customers AS c
LEFT JOIN customers AS r
    ON c.referral_id = r.customer_id;

-- Q43: Self Join (Unique Same-City Staff Pairs)
SELECT
    s1.staff_name AS staff_1,
    s2.staff_name AS staff_2,
    s1.city
FROM staff AS s1
INNER JOIN staff AS s2
    ON s1.city = s2.city
   AND s1.staff_id < s2.staff_id;

-- Q44: Simple Non-Equi Join (Classify Products into Price Slabs)
SELECT
    p.product_name,
    p.unit_price,
    s.slab_name,
    s.cashback_pct
FROM products AS p
INNER JOIN discount_slabs AS s
    ON p.unit_price BETWEEN s.min_spend AND s.max_spend;


