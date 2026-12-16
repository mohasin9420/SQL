# \# Day 02: T-SQL DDL, DML \& Transaction Control — 35 Sequential Practice Queries

# 

# A complete end-to-end \*\*Microsoft SQL Server (T-SQL)\*\* workflow simulating an \*\*Employee \& Department Management System (`company\_hr\_db`)\*\*—covering database design, constraints, bulk inserts, live schema evolution (`ALTER`), conditional \& `JOIN`-based updates, transaction rollbacks, and dependency-safe teardown (`DELETE`, `TRUNCATE`, `DROP`).

# 

# \## Curriculum Progression (35 Sequential Tasks)

# 

# | Phase | Focus Area | Commands \& Concepts Covered | Range |

# | :--- | :--- | :--- | :--- |

# | \*\*Phase 1\*\* | \*\*DDL: Database \& Table Creation\*\* | `CREATE DATABASE`, `CREATE TABLE`, `IDENTITY`, `PRIMARY KEY`, Composite PK, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `FOREIGN KEY`, `sp\_help` | \*\*Q1–Q7\*\* |

# | \*\*Phase 2\*\* | \*\*DML: Data Insertion\*\* | `INSERT INTO` (single, multi-row, `DEFAULT`, `NULL`), `CHECK` violation testing, `INSERT INTO ... SELECT` | \*\*Q8–Q13\*\* |

# | \*\*Phase 3\*\* | \*\*DDL: Schema Evolution (`ALTER`)\*\* | `ALTER TABLE ADD`, `ALTER COLUMN` (widen type, `NULL` → `NOT NULL`), `sp\_rename`, `DROP CONSTRAINT`, `DROP COLUMN` | \*\*Q14–Q21\*\* |

# | \*\*Phase 4\*\* | \*\*DML: Data Modification (`UPDATE`)\*\* | Single/multi-column `UPDATE`, arithmetic hikes, `IS NULL` updates, `CASE WHEN` tiered updates, `UPDATE ... JOIN`, `BEGIN TRANSACTION` / `ROLLBACK` | \*\*Q22–Q28\*\* |

# | \*\*Phase 5\*\* | \*\*DML \& DDL: Deletion \& Teardown\*\* | `DELETE ... WHERE`, FK delete protection, `DELETE ... JOIN`, `TRUNCATE TABLE` vs `DELETE`, dependency-ordered `DROP TABLE`, `DROP DATABASE` | \*\*Q29–Q35\*\* |

# 

# \## Key Reference: `DELETE` vs. `TRUNCATE` vs. `DROP`

# 

# | Feature | `DELETE` (DML) | `TRUNCATE` (DDL) | `DROP` (DDL) |

# | :--- | :--- | :--- | :--- |

# | \*\*Scope\*\* | Specific rows (`WHERE`) or all rows | All rows only (deallocates data pages) | Entire table + data + schema + constraints |

# | \*\*`WHERE` Clause\*\* | Supported | Not supported | Not applicable |

# | \*\*`IDENTITY` Seed\*\* | Keeps current counter | Resets back to initial seed | Table removed |

# | \*\*Foreign Key Check\*\* | Allowed if no child rows exist | Blocked (`Msg 4712`) if referenced by any FK | Blocked (`Msg 3726`) until child tables drop |

# | \*\*Rollback Safety\*\* | Rollback inside `BEGIN TRANSACTION` | Rollback inside `BEGIN TRANSACTION` | Rollback inside `BEGIN TRANSACTION` |

# 

# \## 35 Practice Questions

# 

# \### Phase 1: DDL — Creating Databases, Tables \& Constraints (Q1–Q7)

# 1\. \*\*Create Database:\*\* Create `company\_hr\_db` (drop if exists) and switch to it via `USE`.

# 2\. \*\*Master Table (`departments`):\*\* Create `departments` with `dept\_id INT PRIMARY KEY IDENTITY(10,10)`, `dept\_name VARCHAR(50) NOT NULL UNIQUE`, and `location VARCHAR(50) DEFAULT 'Pune'`.

# 3\. \*\*Child Table (`employees`):\*\* Create `employees` with `emp\_id IDENTITY(101,1)`, `full\_name NOT NULL`, `email UNIQUE`, `gender CHECK ('M','F','O')`, `salary CHECK (>= 15000)`, `hire\_date DEFAULT GETDATE()`, `is\_active BIT DEFAULT 1`, and `dept\_id` Foreign Key.

# 4\. \*\*Verify Structure:\*\* Run `EXEC sp\_help 'employees';` to inspect columns, defaults, and constraints.

# 5\. \*\*Audit Table:\*\* Create `retired\_employees\_archive` with `emp\_id`, `full\_name`, `final\_salary`, and `archived\_date DEFAULT GETDATE()`.

# 6\. \*\*Composite Primary Key:\*\* Create `project\_assignments` with composite PK `(emp\_id, project\_code)` and `hours\_allocated DEFAULT 40`.

# 7\. \*\*Named `CHECK` Constraint:\*\* Add `CONSTRAINT chk\_hours CHECK (hours\_allocated BETWEEN 5 AND 60)` and verify violation blocking.

# 

# \### Phase 2: DML — Populating Data with `INSERT` (Q8–Q13)

# 8\. \*\*Multi-Row Bulk Insert:\*\* Insert 4 departments (`Engineering`, `Data \& Analytics`, `Human Resources`, `Operations` with `DEFAULT`).

# 9\. \*\*Full-Column Single Insert:\*\* Insert `Aarav Kulkarni` specifying every non-identity column explicitly.

# 10\. \*\*Multi-Row Insert with `DEFAULT` \& `NULL`:\*\* Insert 7 more employees across departments `10`–`40`, including `NULL` email and `DEFAULT` hire dates.

# 11\. \*\*Constraint Violation Practice:\*\* Test violating `CHECK (salary >= 15000)` (`Msg 547`) and document why it fails.

# 12\. \*\*Populate Child Table:\*\* Insert 5 project assignments into `project\_assignments`.

# 13\. \*\*Insert Using `SELECT`:\*\* Copy all employees in `dept\_id = 10` earning `> 60000` into `retired\_employees\_archive` using `INSERT INTO ... SELECT`.

# 

# \### Phase 3: DDL — Modifying Live Table Structures with `ALTER` (Q14–Q21)

# 14\. \*\*Add Column:\*\* Add `phone\_number VARCHAR(15)` to `employees`.

# 15\. \*\*Add Column with `DEFAULT`:\*\* Add `bonus\_pct DECIMAL(5,2) NOT NULL DEFAULT 5.00` to `employees`.

# 16\. \*\*Modify Data Type Length:\*\* Widen `full\_name` from `VARCHAR(60)` to `VARCHAR(100) NOT NULL`.

# 17\. \*\*Change Nullability (`NULL` → `NOT NULL`):\*\* Backfill `NULL` values in `phone\_number` with `'Not Provided'`, then alter column to `NOT NULL`.

# 18\. \*\*Rename Column:\*\* Rename `bonus\_pct` to `annual\_bonus\_pct` using `EXEC sp\_rename`.

# 19\. \*\*Add Named `CHECK` Constraint:\*\* Add `chk\_bonus\_range` enforcing `annual\_bonus\_pct BETWEEN 0 AND 50`.

# 20\. \*\*Drop Constraint:\*\* Drop `chk\_bonus\_range` using `ALTER TABLE ... DROP CONSTRAINT`.

# 21\. \*\*Drop Column:\*\* Remove `phone\_number` using `ALTER TABLE ... DROP COLUMN`.

# 

# \### Phase 4: DML — Updating Existing Records with `UPDATE` (Q22–Q28)

# 22\. \*\*Single-Record Targeted Update:\*\* Change `'Operations'` department location from `'Pune'` to `'Delhi'`.

# 23\. \*\*Multi-Column Update:\*\* Update `salary` to `82000.00` and `annual\_bonus\_pct` to `10.00` for `emp\_id = 101`.

# 24\. \*\*Arithmetic Calculation Update:\*\* Give a 12% salary hike (`salary \* 1.12`) to active employees (`is\_active = 1`) in `dept\_id = 20`.

# 25\. \*\*Handling `NULL` in `UPDATE`:\*\* Update rows where `email IS NULL` to `'pending.update@company.com'`.

# 26\. \*\*Conditional Tiered Update (`CASE WHEN`):\*\* Set `annual\_bonus\_pct` to `15.00` (`>= 80000`), `10.00` (`45000–79999`), or `5.00` (`ELSE`).

# 27\. \*\*Cross-Table `UPDATE` with `JOIN`:\*\* Increase `salary` by `3000` for employees whose department is in `'Bengaluru'`.

# 28\. \*\*Transaction Rollback Drill:\*\* Run an unfiltered `UPDATE` inside `BEGIN TRANSACTION`, inspect the preview, and undo it cleanly with `ROLLBACK TRANSACTION`.

# 

# \### Phase 5: DML \& DDL — Deleting Data \& Dropping Objects (Q29–Q35)

# 29\. \*\*Targeted Row Deletion:\*\* Delete inactive employees (`is\_active = 0`) from `employees`.

# 30\. \*\*Foreign Key Delete Protection:\*\* Verify that deleting `emp\_id = 101` directly fails (`Msg 547`) while referenced in `project\_assignments`.

# 31\. \*\*Cross-Table `DELETE` with `JOIN`:\*\* Delete all `project\_assignments` rows belonging to `'Human Resources'` employees.

# 32\. \*\*Fast Table Reset (`TRUNCATE`):\*\* Empty `retired\_employees\_archive` using `TRUNCATE TABLE`.

# 33\. \*\*`TRUNCATE` Foreign Key Limitation:\*\* Verify why `TRUNCATE TABLE departments` is blocked (`Msg 4712`) while referenced by `employees`.

# 34\. \*\*Dependency-Ordered `DROP TABLE`:\*\* Drop `project\_assignments`, `retired\_employees\_archive`, `employees`, and `departments` in child-to-parent order.

# 35\. \*\*Full Cleanup (`DROP DATABASE`):\*\* Switch to `USE master;` and drop `company\_hr\_db`.

# 

# \## Solutions

# All 35 executable T-SQL queries are available in \[`day02\_ddl\_dml\_35\_queries.sql`](./day02\_ddl\_dml\_35\_queries.sql).

