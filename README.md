# Day 01: T-SQL Query Coding Order — 50 Real-World Practice Questions

This challenge covers the SQL **Query Coding Order** in **Microsoft SQL Server (T-SQL)**:

```sql
SELECT DISTINCT TOP N
    column_1,
    AGGREGATE_FUNCTION(column_2)
FROM table_name
WHERE row_filter_condition
GROUP BY column_1
HAVING group_filter_condition
ORDER BY column_1 ASC | DESC;

# Day 02: T-SQL DDL & DML Commands — 35 Sequential Practice Tasks

This challenge covers **Data Definition Language (DDL)** and **Data Manipulation Language (DML)** in **Microsoft SQL Server (T-SQL)** using a continuous **Employee & Department Management System** (`company_hr_db`) workflow:

```sql
-- DDL (Structure): CREATE, ALTER, TRUNCATE, DROP
CREATE TABLE table_name (column_name DATA_TYPE CONSTRAINT);
ALTER TABLE  table_name ADD | ALTER COLUMN | DROP COLUMN ...;
TRUNCATE TABLE table_name;
DROP TABLE   table_name;

-- DML (Data): INSERT, UPDATE, DELETE
INSERT INTO table_name (col1, col2) VALUES (val1, val2);
UPDATE      table_name SET col1 = val1 WHERE condition;
DELETE FROM table_name WHERE condition;
