-- Scenario: The football league wants to review all teams and their managers, including teams without managers and managers without a matching team.

-- Tables: teams, managers

-- Write an SQL query displaying:
-- - Team name (teams.name)
-- - Manager name (managers.name)
-- - Manager joining date (managers.since)


select 

    t.name as team_name,
    m.name as manager_name,
    m.since as joining_date

from teams t
Full outer join managers m 
on m.team_id = t.team_id













