

-- Step 1: Creating a Role
-- Authorization determines who can access the database and what operations they can perform.

-- For example, an HR employee might be allowed to read employee records but not delete them.





-- Create Role hr_staff





-- A role is a database identity to which we can assign permissions.

-- Currently, we have created a role but haven't granted it any permissions.




---------------------------------------------------------

-- Step 2: GRANT
-- GRANT is used to give permissions to a user or role


-- Grant select on employees to hr_staff


-- Understanding the syntax:
-- - GRANT SELECT — Gives permission to read records.
-- - ON employees — Specifies the table.
-- - TO hr_staff — Specifies who receives permission.





-- Privilege	Permission

-- SELECT	    Read data

-- INSERT	    Add records

-- UPDATE	    Modify records

-- DELETE	    Delete records

-- ALL PRIVILEGES	    All applicable privileges


---------------------------------------------------


-- Give hr_staff permission to read, update and delete records from the employees table.



--Create Role hr_staff

-- Grant select , update, delete 
-- on employees 
-- to hr_staff







---------------------------------------------------------

-- Step 3: REVOKE
-- REVOKE removes previously granted permissions from a user or role.



--Revoke Delete on employees from hr_staff


-- Remove both SELECT and UPDATE permissions on the employees table from hr_staff using a single SQL statement.

-- Revoke Select, Update on employees from hr_staff












-----------------------------------------------------------

-- WITH GRANT OPTION
-- Normally, a role receiving a privilege cannot pass it to others unless authorized to do so.





-- Grant select on employees 
-- to hr_staff
-- with grant option





-- Now hr_staff can:
-- - Read employee records.
-- - Grant that same SELECT permission to other roles.
-- Remember: GRANT gives permission; WITH GRANT OPTION also allows the recipient to pass that permission to others.


---------------------------------------------------------

-- Step 4: Role Hierarchy
-- Instead of granting the same permissions to multiple users individually, we can create a hierarchy of roles.


-- CREATE ROLE hr_manager;

-- GRANT hr_staff TO hr_manager;

-- Now hr_manager inherits the privileges of hr_staff by default.

-- hr_manager
--     ↓ inherits
-- hr_staff
--     ↓
-- SELECT ON employees



-- Important: The inheritance is one-directional. hr_staff does not receive the permissions of hr_manager.



-- Authorization on Views
-- Instead of giving hr_staff access to the entire employees table, we can restrict access to selected columns using a view.


-- CREATE VIEW employee_public AS
-- SELECT emp_id, name, status
-- FROM employees;

-- GRANT SELECT ON employee_public TO hr_st










