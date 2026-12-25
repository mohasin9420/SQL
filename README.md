# Microsoft SQL Server (T-SQL) Mastery — Combined Practice Guide (Day 01 & Day 02)

A unified, hands-on **T-SQL** reference and practice repository covering both **Data Retrieval / Query Coding Order (Day 01)** and **Data Definition & Manipulation Commands (Day 02)** in **Microsoft SQL Server**.

---

## Core Syntax Blueprint (Day 01 & Day 02 Combined)

```sql
-- ============================================================================
-- PART A: DAY 01 — QUERY CODING ORDER (DQL)
-- ============================================================================
SELECT DISTINCT TOP N
    column_1,
    AGGREGATE_FUNCTION(column_2)
FROM table_name
WHERE row_filter_condition
GROUP BY column_1
HAVING group_filter_condition
ORDER BY column_1 ASC | DESC;

-- ============================================================================
-- PART B: DAY 02 — SCHEMA STRUCTURE (DDL) & DATA MODIFICATION (DML)
-- ============================================================================
-- DDL: CREATE, ALTER, TRUNCATE, DROP
CREATE TABLE table_name (column_name DATA_TYPE CONSTRAINT);
ALTER TABLE  table_name ADD | ALTER COLUMN | DROP COLUMN ...;
TRUNCATE TABLE table_name;
DROP TABLE   table_name;

-- DML: INSERT, UPDATE, DELETE
INSERT INTO table_name (col1, col2) VALUES (val1, val2);
UPDATE      table_name SET col1 = val1 WHERE condition;
DELETE FROM table_name WHERE condition;

-- ============================================================================
-- PART A: DAY 01 — QUERY CODING ORDER (DQL)
-- ============================================================================
SELECT DISTINCT TOP N
    column_1,
    AGGREGATE_FUNCTION(column_2)
FROM table_name
WHERE row_filter_condition
GROUP BY column_1
HAVING group_filter_condition
ORDER BY column_1 ASC | DESC;

-- ============================================================================
-- PART B: DAY 02 — SCHEMA STRUCTURE (DDL) & DATA MODIFICATION (DML)
-- ============================================================================
-- DDL: CREATE, ALTER, TRUNCATE, DROP
CREATE TABLE table_name (column_name DATA_TYPE CONSTRAINT);
ALTER TABLE  table_name ADD | ALTER COLUMN | DROP COLUMN ...;
TRUNCATE TABLE table_name;
DROP TABLE   table_name;

-- DML: INSERT, UPDATE, DELETE
INSERT INTO table_name (col1, col2) VALUES (val1, val2);
UPDATE      table_name SET col1 = val1 WHERE condition;
DELETE FROM table_name WHERE condition;

# Day 03: T-SQL Operators & Basic Joins — 34 Step-by-Step Questions

This challenge covers core **T-SQL Operators** (arithmetic, comparison, logical, filter, pattern, and null-handling) and **Basic Joins** (`INNER`, `LEFT`, `RIGHT`, `FULL OUTER`, and multi-table chaining) in **Microsoft SQL Server** using `ecommerce_joins_db`.


-- Day 03 Core Syntax Box: Operators & Basic Joins
SELECT col1, col2
FROM table_a AS a
INNER | LEFT | RIGHT | FULL OUTER JOIN table_b AS b
    ON a.key_col = b.key_col
WHERE condition_1 AND (condition_2 OR condition_3);

---

### Day 04: Anti-Joins, Special Joins & Set Operators — 26 Practice Questions
**Folder:** [`./Day-04`](./Day-04) | **Questions Solved:** `26 / 26` | **Database:** `ecommerce_joins_db`


-- Anti-Join, Self Join & Set Operator Blueprint
SELECT a.col1, b.col2
FROM table_a AS a
LEFT JOIN table_b AS b ON a.key_col = b.key_col
WHERE b.key_col IS NULL;

SELECT city FROM customers
UNION | UNION ALL | INTERSECT | EXCEPT
SELECT city FROM staff;

---

### Day 05: T-SQL Functions, Formatting & Null Handling — 35 Practice Questions
**Folder:** [`./Day-05`](./Day-05) | **Questions Solved:** `35 / 35` | **Database:** `sql_functions_db`


-- String, Number, Date/Time, Conversion & Null Handling Blueprint
SELECT
    UPPER(TRIM(customer_name))                     AS clean_name,
    ROUND(quantity * unit_price, 2)                AS rounded_total,
    DATEDIFF(DAY, order_date, ship_date)           AS days_to_ship,
    CONVERT(VARCHAR(10), order_date, 103)          AS dd_mm_yyyy,
    COALESCE(NULLIF(TRIM(notes), ''), 'No Notes')  AS clean_notes
FROM raw_orders;


# Day 06: T-SQL `CASE WHEN`, Window Functions & Interview Patterns — 40 Practice Questions

This challenge covers **`CASE WHEN` & Conditional Aggregation**, **Window Aggregates (`OVER`, `PARTITION BY`, `ROWS` vs. `RANGE`)**, **Ranking Functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`)**, **Value Functions (`LAG`, `LEAD`, `FIRST_VALUE`, `LAST_VALUE`)**, and classic **SQL Interview Patterns** in **Microsoft SQL Server (T-SQL)** using `window_interview_db`.


-- Day 06 Core Syntax Box: CASE WHEN & Window Functions
SELECT
    emp_name,
    department,
    salary,
    CASE
        WHEN salary >= 105000 THEN 'High'
        WHEN salary >= 80000  THEN 'Medium'
        ELSE 'Entry'
    END AS salary_band,
    DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dept_rank,
    LAG(salary, 1, 0) OVER (PARTITION BY department ORDER BY salary DESC) AS prev_salary,
    SUM(salary) OVER (PARTITION BY department ORDER BY emp_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM emp_salaries;
