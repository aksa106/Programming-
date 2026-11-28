
-- Cross join combines every row of one table with every row of another table no jining condition requried and its also called Cartesian Product


----------------------------------------------------------------------

-- Question 1/3
-- Scenario: A football league is organizing a referee assignment program.

-- Before assigning referees to matches, the organizers want to generate a list of every possible team–referee pairing to review potential assignments.

-- Your task: Write an SQL query using CROSS JOIN to display:
-- - Team name
-- - Referee name
-- Tables: teams, referees

-- Important: Every referee must be paired with every team, regardless of existing match assignments.


-----------------------------------------------------------------------

select teams.name as team_name , referees.name as referee_name
from referees
cross join teams

-----------------------------------------------------------------------







