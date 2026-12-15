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
