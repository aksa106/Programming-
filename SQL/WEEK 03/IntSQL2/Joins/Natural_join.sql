----------------------------------------------------------


--               NATURAL JOIN





-- automatically joins two tables  that have identical names.

-- No ON condition is required.
-- Common columns appear only once in the result.
-- If multiple columns share the same name, SQL matches all of them.
--Can produce unexpected results if unrelated columns share names.
----------------------------------------------------------


-- Scenario: The league wants to combine match information with referee assignments.

-- Using matches and match_referees, display:
-- - Match number
-- - Match date
-- - Main referee's ID (referee)
-- Use NATURAL JOIN.




SELECT
    match_num,
    match_date,
    referee
FROM matches
NATURAL JOIN match_referees;









----------------------------------------------------------
----------------------------------------------------------
----------------------------------------------------------










