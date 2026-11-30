

--                  DOMAINS 


-- A domain is a custom data type based on an existing data type with reusable constraints.




-- For our employees table, we want to ensure that salaries are always positive 



---------------------------------------------------------



-- Create Domain valid_salary AS Numeric(10,2)
-- Check(Value > 0)


---------------------------------------------------------

-- * Valid_salary : Name of our domain

-- * Numeric(10,2) : Underlying data type 

-- * Value : keyword representing the value being checked

-- * Check(Value > 0) : Prevents zero and negative salaries






-- | ENUM | DOMAIN |
-- |---|---|
-- | Fixed list of allowed values | Existing data type with constraints |
-- | `employment_status` | `valid_salary` |




-- Create a domain named valid_name that:
-- - Uses VARCHAR(80) as its base data type.
-- - Does not allow NULL values.
-- - Requires the name to contain at least 3 characters.
------------------------------------------------------------------------------------------------------------------




-- Create Domain valid_name AS 
-- VARCHAR(80) 
-- NOT NULL 
-- CHECK(LENGTH(VALUE) >=3)




---------------------------------------------------------
---------------------------------------------------------












