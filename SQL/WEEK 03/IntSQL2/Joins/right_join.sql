-- Scenario: The football league wants to review referee assignments for all matches, including matches that have no referee assigned yet.

-- Tables: match_referees, matches

-- Write an SQL query displaying:
-- - Match number (match_num)
-- - Match date (match_date)
-- - Referee ID (referee)



select 
    m.match_num,
    m.match_date,
    mr.referee 

from match_referees  mr
right join matches m

on m.match_num = mr.match_num








