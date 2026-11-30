

--CREATE DATABASE intsql3_demo

-----------------------------------------------------


-- we will create 2 tables 

--  departments 
--  employees 


-- We have already created our custom domains and data types

-- | Data type        | Category |
-- |                  |          |
-- |employment_status | ENUM     |
-- |shift_type        | ENUM     |
-- |valid_salary      | DOMAIN   |
-- |valid_name        | DOMAIN   |



-------------------------------------------------------



--DEPARTMENTS TABLE

-- CREATE TABLE departments(

--     dept_id    INTEGER PRIMARY KEY CHECK(dept_id>0),
--     dept_name  valid_name UNIQUE,
--     location   VARCHAR(80) NOT NULL,
--     established_on DATE NOT NULL


-- )








-- EMPLOYEES TABLE 
-- CREATE TABLE employees(

--     emp_id INTEGER PRIMARY KEY,

--     name valid_name,

--     salary valid_salary NOT NULL,

--     status employement_status NOT NULL,

--     shift shift_type NOT NULL,

--     joining_date DATE NOT NULL,

--     shift_start TIME NOT NULL,

--     shift_duration INTERVAL CHECK(shift_duration > INTERVAL '0 hours'),

--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

--     profile_photo BYTEA,

--     biography TEXT,

--     dept_id   INTEGER NOT NULL,

--     FOREIGN KEY(dept_id)
--         REFERENCES departments(dept_id)
--         ON DELETE CASCADE
--         ON UPDATE CASCADE 

-- )







