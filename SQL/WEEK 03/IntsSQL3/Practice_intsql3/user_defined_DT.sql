


-- BEFORE CREATING OUR TABLES LET US DEFINE A CUSTOM DATA TYPE FOR AN EMPLOYEE'S EMPLOYMENT STATUS




------------------------------------------------------
------------------------------------------------------



Create type employement_status AS ENUM(

    'Permanent',
    'Contract',
    'Intern'

)



------------------------------------------------------
------------------------------------------------------


-- We have created a reuable  data type that accepts only accepts these three values ,(permanent, contract, intern) 


-- * CREATE TYPE : defines a custom data type
-- * ENUM : ENUM is an SQL keyword used to define an enumerated data type with a fixed set of permitted values.




















