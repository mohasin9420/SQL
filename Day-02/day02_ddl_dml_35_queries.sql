/*
CREATE  DATABASE company_hr_db;
USE company_hr_db;


CREATE TABLE departments (
    dept_id INT PRIMARY KEY IDENTITY(10,10),
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) DEFAULT 'Pune'
);
*/

CREATE TABLE employees (
    emp_id INT PRIMARY KEY IDENTITY(101, 1),
    full_name VARCHAR(60) NOT NULL,
    email VARCHAR(80) UNIQUE,
    gender CHAR(1) CHECK (gender IN ('M', 'F', 'O')),
    salary DECIMAL(10, 2) CHECK (salary >= 15000),
    hire_date DATE DEFAULT GETDATE(),
    is_active BIT DEFAULT 1,
    dept_id INT FOREIGN KEY REFERENCES departments(dept_id)
);


CREATE TABLE retired_employees_archive(
emp_id INT PRIMARY KEY,
full_name VARCHAR(60),
final_salary DECIMAL(10,2),
archived_date DATE DEFAULT GETDATE()
)

CREATE TABLE project_assignments (
    emp_id INT FOREIGN KEY REFERENCES employees(emp_id),
    project_code VARCHAR(20),
    hours_allocated INT DEFAULT 40,
    CONSTRAINT pk_project_assignments PRIMARY KEY (emp_id, project_code),
    CONSTRAINT chk_hours CHECK (hours_allocated BETWEEN 5 AND 60)
);
-- Negative test (will fail with: The INSERT statement conflicted with the CHECK constraint "chk_hours")
-- INSERT INTO project_assignments (emp_id, project_code, hours_allocated) VALUES (101, 'PRJ-TEST', 70);

EXEC sp_help 'project_assignments';

--PHASE 2---
INSERT INTO departments (dept_name, location)
VALUES 
    ('Engineering', 'Bengaluru'),
    ('Data & Analytics', 'Hyderabad'),
    ('Human Resources', 'Mumbai'),
    ('Operations', DEFAULT);
GO

-- Verify the generated dept_id values (10, 20, 30, 40) and default 'Pune'
SELECT * FROM departments;
GO
INSERT INTO employees (full_name, email, gender, salary, hire_date, is_active, dept_id)
VALUES ('Aarav Kulkarni', 'aarav@company.com', 'M', 75000.00, '2024-03-15', 1, 10);
GO

INSERT INTO employees (full_name, email, gender, salary, hire_date, is_active, dept_id)
VALUES
    ('Ananya Deshmukh', 'ananya@company.com', 'F', 92000.00, '2023-11-01', 1, 10),
    ('Rohan Verma', 'rohan@company.com', 'M', 64000.00, DEFAULT, 1, 20),
    ('Sneha Nair', NULL, 'F', 55000.00, '2024-06-10', 1, 20),
    ('Vikram Joshi', 'vikram@company.com', 'M', 48000.00, '2024-01-20', 1, 30),
    ('Priya Iyer', 'priya@company.com', 'F', 115000.00, '2022-08-05', 1, 10),
    ('Kabir Sharma', 'kabir@company.com', 'M', 28000.00, DEFAULT, 0, 40),
    ('Meera Rao', 'meera@company.com', 'O', 36000.00, '2025-02-14', DEFAULT, 30);
GO


-- Verify all 8 employees (emp_id 101 to 108)
SELECT * FROM employees;
GO

-- Q11. Constraint Violation Practice:
-- Intentionally violates CHECK (salary >= 15000) to observe the SQL Server error.
-- Run it once to see the error, then keep it commented out so the script runs cleanly.

 --INSERT INTO employees (full_name, email, gender, salary, hire_date, is_active, dept_id)
 --VALUES ('Test Low Salary', 'testlow@company.com', 'M', 10000.00, '2025-01-10', 1, 10);

-- Expected Error:
-- Msg 547, Level 16, State 0:
-- The INSERT statement conflicted with the CHECK constraint "CK__employees__salar__...".
-- The conflict occurred in database "company_hr_db", table "dbo.employees", column 'salary'.

-- Q12. Populate Child Table (project_assignments):
-- Assign 5 existing employees (101–108) to projects while respecting
-- the composite PK (emp_id, project_code) and CHECK (hours_allocated BETWEEN 5 AND 60).

-- Q12. Populate Child Table (project_assignments) using your actual emp_id values
INSERT INTO project_assignments (emp_id, project_code, hours_allocated)
VALUES
    (101, 'PRJ-ALPHA', 40),
    (101, 'PRJ-BETA', 20),
    (114, 'PRJ-ALPHA', 50),
    (116, 'PRJ-GAMMA', 35),
    (117, 'PRJ-BETA', DEFAULT); -- Vikram Joshi (HR, dept_id 30), uses DEFAULT 40 hours
GO



-- Verify all 5 project assignments
SELECT * FROM project_assignments;
GO
SELECT emp_id, full_name, dept_id FROM employees;
GO


-- Q13. Insert Using SELECT (INSERT INTO ... SELECT):
-- Copy all employees from department 10 earning more than 60000
-- directly into retired_employees_archive without typing VALUES.

INSERT INTO retired_employees_archive (emp_id, full_name, final_salary)
SELECT emp_id, full_name, salary
FROM employees
WHERE 
   salary > 60000;
GO

-- Verify the archived rows (should copy emp_id 101, 114, and 118)
SELECT * FROM retired_employees_archive;
GO
SELECT * FROM employees;