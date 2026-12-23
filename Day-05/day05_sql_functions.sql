USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'sql_functions_db')
BEGIN
    ALTER DATABASE sql_functions_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE sql_functions_db;
END
GO

CREATE DATABASE sql_functions_db;
GO

USE sql_functions_db;
GO

CREATE TABLE raw_orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    customer_name VARCHAR(60),
    email VARCHAR(80),
    phone VARCHAR(20),
    city VARCHAR(40),
    product_code VARCHAR(30),
    quantity INT,
    unit_price DECIMAL(10,3),
    discount_pct DECIMAL(5,2),
    order_date DATETIME,
    ship_date DATE NULL,
    notes VARCHAR(100)
);
GO

INSERT INTO raw_orders (customer_name, email, phone, city, product_code, quantity, unit_price, discount_pct, order_date, ship_date, notes) VALUES
('  aarav sharma  ', 'AARAV.SHARMA@gmail.com', '9876543210', 'mumbai', 'ELC-101-IN', 2, 1299.456, 10.00, '2026-01-05 09:30:00', '2026-01-08', 'Deliver fast'),
('PRIYA patel', 'priya.patel@yahoo.in', '9822011223', '  Ahmedabad', 'CLG-204-IN', 3, 599.991, 0.00, '2026-01-12 14:15:00', '2026-01-14', ''),
('rohan  verma', NULL, '   ', 'DELHI  ', 'ELC-305-US', 1, 4499.500, 12.50, '2026-01-20 18:45:00', NULL, '   '),
('Ananya Nair', 'ananya.nair@outlook.com', '', 'Bengaluru', 'FRN-410-IN', 1, 8750.254, 15.00, '2026-02-03 11:00:00', '2026-02-09', 'Call before delivery'),
('  Vikram Singh', 'vikram@company.co.in', '9123456789', 'jaipur', 'BKS-512-IN', 4, 499.109, 5.00, '2026-02-14 16:20:00', '2026-02-16', NULL),
('sneha reddy   ', '', NULL, 'Hyderabad', 'HMK-608-IN', 2, 3199.750, 0.00, '2026-02-22 20:10:00', '2026-02-28', 'Gift wrap'),
('Kabir Das', 'kabir.das@gmail.com', '9988776655', '   ', 'ELC-709-IN', 0, 1500.000, 10.00, '2026-03-04 08:05:00', NULL, 'Cancelled at checkout'),
('meera joshi', 'meera.j@proton.me', '9001122334', 'pune', 'CLG-815-IN', 5, 799.899, 7.50, '2026-03-18 13:50:00', '2026-03-21', 'Leave at gate');
GO

SELECT * FROM raw_orders
GO;

-- 
-- ============================================================================
-- DAY 05 — SECTION 1: STRING FUNCTIONS (Q1–Q9)
-- ============================================================================

-- Q1. Clean Whitespace (TRIM, LTRIM, RTRIM)
SELECT 
    r.order_id,
    r.customer_name,
    TRIM(r.customer_name)  AS clean_name,
    LTRIM(r.customer_name) AS left_clean,
    RTRIM(r.customer_name) AS right_clean
FROM raw_orders AS r;

-- Q2. Case Standardization (UPPER, LOWER)
SELECT 
    r.order_id,
    r.city,
    r.customer_name,
    UPPER(TRIM(r.customer_name)) AS clean_name,
    LOWER(TRIM(r.city))          AS clean_city
FROM raw_orders AS r;

-- Q3. Length Check (LEN vs. DATALENGTH)
SELECT 
    r.order_id,
    r.city,
    LEN(r.city)                AS city_len,
    DATALENGTH(r.city)         AS city_bytes,
    r.customer_name,
    LEN(r.customer_name)       AS name_len,
    DATALENGTH(r.customer_name) AS name_bytes
FROM raw_orders AS r;

-- Q4. Extract Prefix & Suffix (LEFT, RIGHT)
SELECT 
    product_code,
    LEFT(product_code, 3)  AS category_code,
    RIGHT(product_code, 2) AS country_code
FROM raw_orders;

-- Q5. Extract Middle Text (SUBSTRING)
SELECT 
    product_code,
    LEFT(product_code, 3)     AS category_code,
    RIGHT(product_code, 2)    AS country_code,
    SUBSTRING(product_code, 5, 3) AS middle_code
FROM raw_orders;

-- Q6. Find Position & Extract Email Domain (CHARINDEX + SUBSTRING)
SELECT 
    order_id,
    email,
    CHARINDEX('@', email) AS at_position,
    CASE 
        WHEN CHARINDEX('@', email) > 0 
        THEN SUBSTRING(email, CHARINDEX('@', email) + 1, LEN(email))
        ELSE NULL 
    END AS email_domain
FROM raw_orders;

-- Q7. Replace Text (REPLACE)
SELECT 
    customer_name,
    REPLACE(TRIM(customer_name), '  ', ' ') AS fixed_name,
    product_code,
    REPLACE(REPLACE(product_code, '-IN', '-INDIA'), '-US', '-USA') AS updated_product_code
FROM raw_orders;

-- Q8. Concatenation (CONCAT vs. CONCAT_WS)
SELECT 
    order_id,
    CONCAT(UPPER(TRIM(customer_name)), ' | ', UPPER(TRIM(city)))    AS concat_result,
    CONCAT_WS(' | ', UPPER(TRIM(customer_name)), UPPER(TRIM(city))) AS concat_ws_result
FROM raw_orders;

-- Q9. Aggregate Strings (STRING_AGG)
SELECT 
    STRING_AGG(TRIM(customer_name), ', ') 
        WITHIN GROUP (ORDER BY TRIM(customer_name) ASC) AS all_customers
FROM raw_orders
WHERE NULLIF(TRIM(customer_name), '') IS NOT NULL;



-- ============================================================================
-- DAY 05 — SECTION 2: NUMBER FUNCTIONS (Q10–Q14)
-- ============================================================================

-- Q10. Rounding (ROUND)
SELECT 
    order_id,
    unit_price,
    ROUND(unit_price, 2) AS rounded_2_dec,
    ROUND(unit_price, 0) AS rounded_0_dec
FROM raw_orders;

-- Q11. CEILING vs. FLOOR
SELECT 
    order_id,
    unit_price,
    CEILING(unit_price) AS rounded_up,
    FLOOR(unit_price)   AS rounded_down
FROM raw_orders;

-- Q12. Absolute Value (ABS)
SELECT 
    order_id,
    quantity,
    quantity - 3      AS diff_from_3,
    ABS(quantity - 3) AS abs_diff_from_3
FROM raw_orders;

-- Q13. Power & Square Root (POWER, SQRT)
SELECT 
    order_id,
    quantity,
    POWER(quantity, 2)         AS qty_squared,
    unit_price,
    ROUND(SQRT(unit_price), 2) AS price_sqrt
FROM raw_orders;

-- Q14. Line Total with Discount Math
SELECT 
    order_id,
    quantity,
    unit_price,
    discount_pct,
    ROUND((quantity * unit_price) * (1 - discount_pct / 100.0), 2) AS net_total
FROM raw_orders;

-- ============================================================================
-- DAY 05 — SECTION 3: DATE & TIME FUNCTIONS (Q15–Q22)
-- ============================================================================

-- Q15. Current System Date/Time
SELECT 
    GETDATE()               AS today_date,
    SYSDATETIME()           AS system_datetime,
    CAST(GETDATE() AS DATE) AS current_date_only;

-- Q16. Extract Date Parts (YEAR, MONTH, DAY)
SELECT 
    order_id,
    order_date,
    YEAR(order_date)  AS order_year,
    MONTH(order_date) AS order_month,
    DAY(order_date)   AS order_day
FROM raw_orders;

-- Q17. DATEPART vs. DATENAME
SELECT 
    order_id,
    order_date,
    DATEPART(MONTH, order_date)   AS month_number,
    DATENAME(MONTH, order_date)   AS month_name,
    DATENAME(WEEKDAY, order_date) AS weekday_name,
    DATENAME(DAYOFYEAR, order_date) AS day_of_year,
    DATEPART(YEAR, order_date)    AS year_part
FROM raw_orders;

-- Q18. Shipping Duration (DATEDIFF)
SELECT 
    order_id,
    order_date,
    ship_date,
    DATEDIFF(DAY, order_date, ship_date) AS days_to_ship
FROM raw_orders;

-- Q19. Estimated Delivery Date (DATEADD)
SELECT 
    order_id,
    order_date,
    DATEADD(DAY, 7, order_date) AS expected_delivery
FROM raw_orders;

-- Q20. End of Month (EOMONTH)
SELECT 
    order_id,
    order_date,
    EOMONTH(order_date)    AS current_month_end,
    EOMONTH(order_date, 1) AS next_month_end
FROM raw_orders;

-- Q21. Orders by Month Name (GROUP BY + DATENAME)
SELECT 
    DATENAME(MONTH, order_date) AS month_name,
    COUNT(*)                    AS total_orders
FROM raw_orders
GROUP BY DATENAME(MONTH, order_date)
ORDER BY MIN(order_date);

-- Q22. Build & Validate Dates (DATEFROMPARTS, ISDATE)
SELECT 
   -- DATEFROMPARTS(2026, 12, 31) AS built_date,
  --  ISDATE('2026-02-30')        AS is_feb_30_valid, -- Returns 0 (Invalid)
   --ISDATE('2026-02-28')        AS is_feb_28_valid; -- Returns 1 (Valid)
    ISDATE(order_date)
    from raw_orders


-- ============================================================================
-- DAY 05 — SECTION 4: TYPE CONVERSION & FORMATTING (Q23–Q28)
-- ============================================================================

-- Q23. CAST Integer to Decimal (Fix Integer Division)
SELECT 
    order_id,
    quantity,
    quantity / 3                          AS integer_division,
    CAST(quantity AS DECIMAL(10, 2)) / 3  AS decimal_division
FROM raw_orders;

-- Q24. CAST DateTime to Date
SELECT 
    order_id,
    order_date,
    CAST(order_date AS DATE) AS order_date_only
FROM raw_orders;

-- Q25. CONVERT Date Styles (103 = dd/mm/yyyy, 101 = mm/dd/yyyy, 120 = ISO yyyy-mm-dd hh:mi:ss)
SELECT 
    order_id,
    order_date,
    CONVERT(VARCHAR(10), order_date, 103) AS uk_india_format_103,
    CONVERT(VARCHAR(10), order_date, 101) AS us_format_101,
    CONVERT(VARCHAR(19), order_date, 120) AS iso_format_120
FROM raw_orders;

-- Q26. CONVERT Numeric to String (Readable Sentence)
SELECT 
    order_id,
    'Order #' + CONVERT(VARCHAR(10), order_id) 
    + ' total: ' 
    + CONVERT(VARCHAR(20), CAST(quantity * unit_price AS DECIMAL(10, 2))) AS order_summary
FROM raw_orders;

-- Q27. FORMAT Currency (INR)
SELECT 
    order_id,
    unit_price,
    FORMAT(unit_price, 'C', 'en-IN') AS price_inr
FROM raw_orders;

-- Q28. FORMAT Custom Date Pattern ('05-Jan-2026')
SELECT 
    order_id,
    order_date,
    FORMAT(order_date, 'dd-MMM-yyyy') AS formatted_date
FROM raw_orders;

-- ============================================================================
-- DAY 05 — SECTION 5: NULL FUNCTIONS & NULL vs. '' vs. '   ' (Q29–Q35)
-- ============================================================================

-- Q29. Spot NULL vs. '' vs. '   ' in phone
SELECT 
    order_id,
    customer_name,
    phone,
    DATALENGTH(phone) AS phone_bytes,
    CASE 
        WHEN phone IS NULL THEN 'NULL'
        WHEN DATALENGTH(phone) = 0 THEN 'Empty String'
        WHEN TRIM(phone) = '' THEN 'Blank Spaces'
    END AS missing_type
FROM raw_orders
WHERE phone IS NULL 
   OR phone = '' 
   OR TRIM(phone) = '';

-- Q30. Count Each Missing Type in notes
SELECT 
    SUM(CASE WHEN notes IS NULL THEN 1 ELSE 0 END)                               AS null_count,
    SUM(CASE WHEN notes = '' AND DATALENGTH(notes) = 0 THEN 1 ELSE 0 END)        AS empty_string_count,
    SUM(CASE WHEN DATALENGTH(notes) > 0 AND TRIM(notes) = '' THEN 1 ELSE 0 END)  AS blank_space_count
FROM raw_orders;

-- Q31. ISNULL (2 Arguments)
SELECT 
    order_id,
    ship_date,
    ISNULL(ship_date, '1900-01-01') AS clean_ship_date
FROM raw_orders;

-- Q32. COALESCE (Multi-Fallback)
SELECT 
    order_id,
    email,
    phone,
    COALESCE(
        NULLIF(TRIM(email), ''), 
        NULLIF(TRIM(phone), ''), 
        'No Contact Info'
    ) AS primary_contact
FROM raw_orders;

-- Q33. NULLIF to Prevent Divide-by-Zero
SELECT 
    order_id,
    unit_price,
    quantity,
    unit_price / NULLIF(quantity, 0) AS price_per_unit
FROM raw_orders;

-- Q34. Clean Blank Strings into True NULL
SELECT 
    order_id,
    city,
    NULLIF(TRIM(city), '')  AS clean_city,
    notes,
    NULLIF(TRIM(notes), '') AS clean_notes
FROM raw_orders;

-- Q35. Day 05 Combined Cleanup Report
SELECT 
    order_id,
    UPPER(TRIM(customer_name))                               AS clean_name,
    COALESCE(NULLIF(TRIM(city), ''), 'UNKNOWN')              AS clean_city,
    FORMAT(ROUND(quantity * unit_price, 2), 'C', 'en-IN')    AS total_inr,
    CONVERT(VARCHAR(10), order_date, 103)                    AS order_date_ddmmyyyy,
    COALESCE(DATEDIFF(DAY, order_date, ship_date), -1)       AS days_to_ship
FROM raw_orders;