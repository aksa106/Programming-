-----------------------------------------------------------------------


--                 INENR JOIN



-- combines rows from two tables only when the join condition macthes

---------------------------------------------------------


-- Scenario: The football league wants to prepare a report showing which players belong to which teams.

-- Write an SQL query to display each player's name, jersey number, and team name.

-- Tables: players, teams


-- select 
--     players.name as players_name,
--     players.jersey_no as players_jersey_no,
--     teams.name as team_name

-- from players 
-- join teams 
-- on players.team_id = teams.team_id



---------------------------------------------------------




-- Scenario: The football league wants to identify the managers responsible for each team.

-- Write an SQL query displaying:
-- - Manager's name
-- - Team's name
-- - Date the manager joined (since)
-- Tables: managers, teams




-- select 
--     managers.name as Manager_name,
--     teams.name as Team_name,
--     managers.since as Manager_Date_joined

-- from managers 
-- join teams 
-- on managers.team_id = teams.team_id





---------------------------------------------------------


-- Scenario: The football league wants a report showing which teams played against each other in each match.

-- Write an SQL query displaying:
-- - Match number
-- - Host team's name
-- - Guest team's name
-- Tables: matches, teams



-- select 

--     m.match_num,
--     h.name as host_team_name,
--     g.name as guest_team_name

-- from matches m 
-- join teams h
-- on m.host_team_id = h.team_id 

-- join teams g 
-- on m.guest_team_id = g.team_id



---------------------------------------------------------


-- Scenario: The football league wants a report showing the referees assigned to each match, including the main referee and the fourth referee.

-- Write an SQL query displaying:
-- 1. Match number
-- 2. Main referee's name
-- 3. Fourth referee's name
-- Tables: match_referees, referees

-- Challenge: Join the referees table twice, using different aliases.


select 

    m.match_num,
    mr.name as referee_name,
    fr.name as Fourth_referee_name

from match_referees m
join referees mr
on m.referee = mr.referee_id 

join referees fr 
on m.fourth_referee = fr.referee_id













