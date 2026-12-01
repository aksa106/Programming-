


-- LET US CREATE A SALARY UPDATE TRACKWER USING OUR EMPLOYEES TABLE.






--------------------------------------------------------------------


--STEP 1 : CREATE A COMMON TRIGGER FUNCTION


-------------------------------------------------------------------




-- Create Function track_salary()
-- Returns  TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN 
--     RAISE NOTICE '% % trigger executed', TG_WHEN, TG_LEVEL;

--     RETURN NEW;

-- END;
-- $$;



-------------------------------------------------------------------



--            STEP - 2 BEFORE ROW-LEVEL TRIGGER



-------------------------------------------------------------------




-- Create Trigger salary_before_row
-- Before update on employees
-- for each row  
-- Execute Function track_salary()





-------------------------------------------------------------------




--            STEP - 3 AFTER  ROW-LEVEL TRIGGER




-------------------------------------------------------------------




-- Create Trigger salary_after_row
-- After Update on employees
-- For each row
-- execute function track_salary()





-------------------------------------------------------------------




--        STEP - 4 Testing both row level before/after triggers




-------------------------------------------------------------------


Begin;

    UPDATE employees
    SET salary = salary + 10000
    WHERE emp_id = 101;


Rollback;


-------------------------------------------------------------------




--        STEP - 5  BEFORE Statement-Level Trigger




-------------------------------------------------------------------




-- CREATE TRIGGER salary_before_statement
-- BEFORE UPDATE ON employees
-- FOR EACH STATEMENT
-- EXECUTE FUNCTION track_salary();




-------------------------------------------------------------------




--        STEP - 5  BEFORE Statement-Level Trigger




-------------------------------------------------------------------


-- CREATE TRIGGER salary_after_statement
-- AFTER UPDATE ON employees
-- FOR EACH STATEMENT
-- EXECUTE FUNCTION track_salary();






-------------------------------------------------------------------




--        STEP - 6  Test all 4 of them




-------------------------------------------------------------------

BEGIN;

UPDATE employees
SET salary = salary + 1000;

ROLLBACK;
