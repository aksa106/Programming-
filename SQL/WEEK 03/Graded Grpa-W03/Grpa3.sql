--  Problem Statement: 
--  Write an SQL statement to find the name of the player who belongs from the team name 'Amigos'. flisdb:



select p.name

from players p 

join teams t 

on p.team_id = t.team_id 

where t.name  = 'Amigos'












