USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'window_interview_db')
BEGIN
    ALTER DATABASE window_interview_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE window_interview_db;
END
GO

CREATE DATABASE window_interview_db;
GO

USE window_interview_db;
GO

-- 1. Employees Table (deliberate salary ties inside departments)
CREATE TABLE emp_salaries (
    emp_id INT PRIMARY KEY IDENTITY(1,1),
    emp_name VARCHAR(50),
    department VARCHAR(40),
    salary DECIMAL(10,2),
    join_date DATE
);
GO

INSERT INTO emp_salaries (emp_name, department, salary, join_date) VALUES
('Aarav', 'Engineering', 120000.00, '2023-01-10'),
('Priya', 'Engineering', 105000.00, '2023-04-15'),
('Rohan', 'Engineering', 105000.00, '2023-07-01'), -- Tie with Priya
('Ananya', 'Engineering', 90000.00, '2024-02-20'),
('Vikram', 'Engineering', 90000.00, '2024-06-12'), -- Tie with Ananya
('Sneha', 'Data', 115000.00, '2022-11-05'),
('Kabir', 'Data', 98000.00, '2023-03-18'),
('Meera', 'Data', 98000.00, '2023-08-22'),         -- Tie with Kabir
('Arjun', 'Data', 82000.00, '2024-09-01'),
('Neha', 'HR', 75000.00, '2023-05-10'),
('Karan', 'HR', 65000.00, '2024-01-14'),
('Divya', 'HR', 65000.00, '2024-04-03');           -- Tie with Karan
GO

-- 2. Daily Sales Table (duplicate dates + gaps for ROWS vs RANGE & moving avg)
CREATE TABLE daily_sales (
    sale_id INT PRIMARY KEY IDENTITY(1,1),
    region VARCHAR(20),
    sale_date DATE,
    amount DECIMAL(10,2)
);
GO

INSERT INTO daily_sales (region, sale_date, amount) VALUES
('West', '2026-01-01', 1000.00),
('West', '2026-01-02', 1500.00),
('West', '2026-01-02', 500.00),  -- Same day tie for ROWS vs RANGE
('West', '2026-01-03', 2000.00),
('West', '2026-01-05', 2500.00), -- Gap (Jan 4 missing)
('West', '2026-01-06', 1800.00),
('South', '2026-01-01', 1200.00),
('South', '2026-01-02', 1800.00),
('South', '2026-01-04', 2200.00),
('South', '2026-01-05', 900.00),
('South', '2026-01-06', 3100.00);
GO

-- 3. User Logins Table (for Gaps & Islands streak problem + deduplication)
CREATE TABLE user_logins (
    login_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    login_date DATE,
    device VARCHAR(20)
);
GO

INSERT INTO user_logins (user_id, login_date, device) VALUES
(101, '2026-02-01', 'Mobile'),
(101, '2026-02-02', 'Mobile'),
(101, '2026-02-03', 'Laptop'),
(101, '2026-02-03', 'Mobile'), -- Duplicate same-day login
(101, '2026-02-05', 'Laptop'),
(101, '2026-02-06', 'Laptop'),
(102, '2026-02-01', 'Mobile'),
(102, '2026-02-02', 'Mobile'),
(102, '2026-02-04', 'Tablet');
GO

--level 01---

SELECT 
    *,
    CASE 
        WHEN salary >= 105000 THEN 'High'
        WHEN salary >= 80000  THEN 'Medium'
        ELSE 'Entry'
    END AS salary_band
FROM emp_salaries;


SELECT 
    emp_id,
    emp_name,
    department,
    salary,
    CAST(salary * CASE department
        WHEN 'Engineering' THEN 0.15
        WHEN 'Data'        THEN 0.12
        WHEN 'HR'          THEN 0.10
        ELSE 0.00
    END AS DECIMAL(10, 2)) AS projected_bonus
FROM emp_salaries;

SELECT 
    SUM(CASE WHEN department = 'Engineering' THEN 1 ELSE 0 END) AS engineering_count,
    SUM(CASE WHEN department = 'Data'        THEN 1 ELSE 0 END) AS data_count,
    SUM(CASE WHEN department = 'HR'          THEN 1 ELSE 0 END) AS hr_count
FROM emp_salaries;

SELECT 
    region,
    SUM(CASE WHEN amount >= 1500 THEN amount ELSE 0 END) AS high_value_sales,
    SUM(CASE WHEN amount < 1500  THEN amount ELSE 0 END) AS low_value_sales
FROM daily_sales
GROUP BY region;

SELECT 
    emp_id,
    emp_name,
    department,
    salary
FROM emp_salaries
ORDER BY 
    CASE department
        WHEN 'Data'        THEN 1
        WHEN 'Engineering' THEN 2
        WHEN 'HR'          THEN 3
        ELSE 4
    END,
    salary DESC;

 SELECT 
    sale_id,
    region,
    sale_date,
    DATENAME(WEEKDAY, sale_date) AS day_name,
    CASE 
        WHEN DATENAME(WEEKDAY, sale_date) IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type
FROM daily_sales;/


SELECT 
    sale_id,
    amount,
    amount / CASE WHEN amount = 0 THEN NULL ELSE 100.0 END AS scaled_amount
FROM daily_sales;

SELECT 
    department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN salary >= 95000 THEN 1 ELSE 0 END) AS high_earners,
    CAST(
        100.0 * SUM(CASE WHEN salary >= 95000 THEN 1 ELSE 0 END) / COUNT(*) 
        AS DECIMAL(5, 2)
    ) AS high_earner_pct
FROM emp_salaries
GROUP BY department;

SELECT 
    emp_id,
    emp_name,
    department,
    salary,
    SUM(salary) OVER() AS company_total_salary
FROM emp_salaries;


SELECT 
    emp_id,
    emp_name,
    department,
    salary,
    SUM(salary) OVER (PARTITION BY department) AS dept_total_salary,
    CAST(AVG(salary) OVER (PARTITION BY department) AS DECIMAL(10, 2)) AS dept_avg_salary
FROM emp_salaries;

SELECT 
    emp_id,
    emp_name,
    department,
    salary,
    CAST(AVG(salary) OVER (PARTITION BY department) AS DECIMAL(10, 2)) AS dept_avg_salary,
    CAST(salary - AVG(salary) OVER (PARTITION BY department) AS DECIMAL(10, 2)) AS diff_from_dept_avg
FROM emp_salaries;