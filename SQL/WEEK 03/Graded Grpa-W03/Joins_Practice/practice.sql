-- Using matches and teams, find each match where the host scored more than the guest. Return the match number, host team name, host score, and guest score.




-- select 
--     m.match_num,
--     t.name,
--     m.host_team_score,
--     m.guest_team_score

-- from matches m
-- join teams t 
-- on m.host_team_id = t.team_id 

-- join teams t1 

-- on m.guest_team_id = t1.team_id 


-- where m.guest_team_score < m.host_team_score




---------------------------------------------------------------

-- ind the IDs of teams that hosted every London team at least once.


select 
    m.host_team_id,
    t.city

from 
    teams t 
join  
    matches m
on  
    t.team_id = m.host_team_id

where t.city = 'London'

















