-- Using matches and teams, find each match where the host scored more than the guest. Return the match number, host team name, host score, and guest score.




select 
    m.match_num,
    t.name,
    m.host_team_score,
    m.guest_team_score

from matches m
join teams t 
on m.host_team_id = t.team_id 

join teams t1 

on m.guest_team_id = t1.team_id 


where m.guest_team_score < m.host_team_score




