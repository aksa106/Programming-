
-- Scenario: The football league wants a complete list of all teams, including those that currently have no registered players.

-- Write a query displaying:
-- - Team name
-- - Player name
-- - Player jersey number
-- Tables: teams, players

-- Requirement: Every team must appear, even if it has no players.

select 

    t.name as team_name,
    p.name as player_name,
    p.jersey_no as player_jersey

from teams t
left join players p

on t.team_id = p.team_id











