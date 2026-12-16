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
