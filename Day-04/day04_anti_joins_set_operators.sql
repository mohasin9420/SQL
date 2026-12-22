USE ecommerce_joins_db;
GO

-- ============================================================================
-- PART 1: ANTI-JOINS & SPECIAL JOINS (Q35–Q44)
-- ============================================================================

-- Q35. Left Anti-Join (Inactive Customers)
SELECT c.customer_id, c.full_name, c.city
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q36. Left Anti-Join (Unsold Products)
SELECT p.product_id, p.product_name, p.category
FROM products AS p
LEFT JOIN order_items AS oi
    ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- Q37. Right Anti-Join (Guest Orders Only)
SELECT o.order_id, o.order_date, o.status
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- Q38. Full Anti-Join (All Unmatched Records)
SELECT c.customer_id, c.full_name, o.order_id, o.status
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL OR o.order_id IS NULL;

-- Q39. CROSS JOIN (Eligibility Matrix — 32 combinations)
SELECT c.full_name, s.slab_name
FROM customers AS c
CROSS JOIN discount_slabs AS s;

-- Q40. Self Join (Employee & Manager)
SELECT e.staff_name AS employee_name,
       e.role,
       m.staff_name AS manager_name
FROM staff AS e
LEFT JOIN staff AS m
    ON e.manager_id = m.staff_id;

-- Q41. Self Join with COALESCE
SELECT e.staff_name AS employee_name,
       e.role,
       COALESCE(m.staff_name, 'Top Management') AS manager_name
FROM staff AS e
LEFT JOIN staff AS m
    ON e.manager_id = m.staff_id;

-- Q42. Self Join (Customer Referral Chain)
SELECT c.full_name AS customer_name,
       r.full_name AS referred_by
FROM customers AS c
LEFT JOIN customers AS r
    ON c.referral_id = r.customer_id;

-- Q43. Self Join (Same-City Staff Pairs)
SELECT s1.staff_name AS staff_1,
       s2.staff_name AS staff_2,
       s1.city
FROM staff AS s1
INNER JOIN staff AS s2
    ON s1.city = s2.city
   AND s1.staff_id < s2.staff_id;

-- Q44. Non-Equi Join (BETWEEN in ON)
SELECT p.product_name,
       p.unit_price,
       s.slab_name
FROM products AS p
INNER JOIN discount_slabs AS s
    ON p.unit_price BETWEEN s.min_spend AND s.max_spend;


-- ============================================================================
-- PART 2: SET OPERATORS & SUBQUERY QUANTIFIERS (Q45–Q52)
-- ============================================================================

-- Q45. UNION (Distinct cities)
SELECT city FROM customers
UNION
SELECT city FROM staff;

-- Q46. UNION ALL (Keeps duplicate cities)
SELECT city FROM customers
UNION ALL
SELECT city FROM staff;

-- Q47. INTERSECT (Cities in both tables)
SELECT city FROM customers
INTERSECT
SELECT city FROM staff;

-- Q48. EXCEPT (Cities in customers without a staff office)
SELECT city FROM customers
EXCEPT
SELECT city FROM staff;

-- Q49. EXISTS (Customers with at least one order)
SELECT c.customer_id, c.full_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);

-- Q50. NOT EXISTS (Customers with zero orders)
SELECT c.customer_id, c.full_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);

-- Q51. ANY (Products priced higher than ANY 'Books' product)
SELECT product_name, category, unit_price
FROM products
WHERE unit_price > ANY (
    SELECT unit_price
    FROM products
    WHERE category = 'Books'
);

-- Q52. ALL (Products priced higher than ALL 'Books' products)
SELECT product_name, category, unit_price
FROM products
WHERE unit_price > ALL (
    SELECT unit_price
    FROM products
    WHERE category = 'Books'
);


-- ============================================================================
-- PART 3: COMBINED REAL-WORLD QUERIES (Q53–Q60)
-- ============================================================================

-- Q53. Total Orders per Customer (LEFT JOIN + GROUP BY)
SELECT c.full_name,
       COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.full_name;

-- Q54. Total Spend per Customer (LEFT JOIN + COALESCE + SUM)
SELECT c.full_name,
       COALESCE(SUM(oi.quantity * p.unit_price), 0) AS total_spend
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id
LEFT JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY c.full_name;

-- Q55. Top 3 Best-Selling Products
SELECT TOP 3
       p.product_name,
       SUM(oi.quantity) AS total_units_sold
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC;

-- Q56. Delivered Revenue by City
SELECT c.city,
       SUM(oi.quantity * p.unit_price) AS delivered_revenue
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.city;

-- Q57. Manager Team Size (Self Join + HAVING)
SELECT m.staff_name AS manager_name,
       COUNT(e.staff_id) AS direct_reports
FROM staff AS e
INNER JOIN staff AS m
    ON e.manager_id = m.staff_id
GROUP BY m.staff_name
HAVING COUNT(e.staff_id) >= 2;

-- Q58. Guest vs. Registered Orders (CASE WHEN + LEFT JOIN)
SELECT CASE
           WHEN c.customer_id IS NOT NULL THEN 'Registered'
           ELSE 'Guest'
       END AS customer_type,
       COUNT(o.order_id) AS order_count
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id
GROUP BY CASE
             WHEN c.customer_id IS NOT NULL THEN 'Registered'
             ELSE 'Guest'
         END;

-- Q59. Products Never Bought in West Region (NOT EXISTS + Join)
SELECT p.product_id, p.product_name, p.category
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items AS oi
    INNER JOIN orders AS o
        ON oi.order_id = o.order_id
    INNER JOIN customers AS c
        ON o.customer_id = c.customer_id
    WHERE oi.product_id = p.product_id
      AND c.region = 'West'
);

-- Q60. Final Boss Query (Days 1–4 Combined)
SELECT DISTINCT TOP 3
       p.category,
       SUM(oi.quantity * p.unit_price) AS total_revenue
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
WHERE c.referral_id IS NOT NULL
  AND c.region IN ('West', 'South')
  AND o.order_date BETWEEN '2026-01-01' AND '2026-03-31'
GROUP BY p.category
HAVING SUM(oi.quantity) >= 2
ORDER BY total_revenue DESC;
GO