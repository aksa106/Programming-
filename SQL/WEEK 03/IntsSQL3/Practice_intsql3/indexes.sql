

-- CREATE INDEX


-- An index helps PostgreSQL find records faster without necessarily scanning the entire table.


--------------------------------------------------------
--------------------------------------------------------

-- Create Index idx_employee_name
-- on employees(name)


-- 1. Why do we need an index?
-- Suppose our employees table contains 1 million employees, and we want to find Rahul.
-- SELECT * FROM employees
-- WHERE name = 'Rahul';

-- Without an index, PostgreSQL may have to examine every row.

-- With an index, PostgreSQL can locate matching records more efficiently.

-- Think of an index as the alphabetical index at the back of a textbook.
-- 2. How does an index work?
-- Consider our existing employee records:


-- | emp_id | name | salary |
-- |---|---|---|
-- | 101 | Rahul | 45000 |
-- | 102 | Priya | 35000 |
-- | 103 | Aman | 15000 |



-- Conceptually, an index on name maintains a separate, searchable structure:
-- INDEX ON name             EMPLOYEES TABLE

-- Aman  ──────────────────► Record 103
-- Priya ──────────────────► Record 102
-- Rahul ──────────────────► Record 101

-- 3. Creating an index
-- We have already executed this in indexes.sql:
-- CREATE INDEX idx_employee_name
-- ON employees(name);

-- Component	Meaning
-- CREATE INDEX	Creates an index
-- idx_employee_name	Index name
-- employees	Target table
-- name	Column being indexed


-- 4. Using an index
-- You simply write your normal SQL query.
-- SELECT * FROM employees
-- WHERE name = 'Rahul';

-- You don't explicitly call an index. PostgreSQL automatically decides whether using it is beneficial.
-- 5. Why didn't our index improve performance?
-- Our table contains only three records. Searching three records directly is inexpensive, so an index provides little benefit.

-- The earlier demonstration forced PostgreSQL to prefer an index, which showed how it works but did not demonstrate a genuine performance improvement.
-- ⭐ Must-remember points
-- - An index is a separate data structure, not another table.
-- - It can speed up searching, filtering, sorting and joining.
-- - It does not change the original table's data.
-- - It consumes additional storage.
-- - It introduces maintenance overhead during INSERT, UPDATE and DELETE.
-- - Creating indexes on every column is bad practice.
-- Next practical step: We can temporarily populate our existing employee table with thousands of records and observe a meaningful difference between searching with and without an index





BEGIN;

INSERT INTO employees (
    emp_id, name, salary, status, shift,
    joining_date, shift_start, shift_duration, dept_id
)
SELECT
    n, 'Employee ' || n, 30000, 'Permanent', 'Morning',
    '2025-01-01', '09:00:00', INTERVAL '8 hours', 1
FROM generate_series(1000, 10999) AS n;