--  Problem Statement: 
-- Write an SQL statement to find the name and date of birth of the youngest player in the team named 'Arawali'.[Database: FLIS] flisdb:



-- name = youngest player & dob


-- team = arawali

--tables -- players -- name, dob
--       --   teams -- team name


select 
    p.name,
    p.dob

from players p 
join teams t
on p.team_id = t.team_id 

where t.name = 'Arawali'
and p.dob >= All(                  
    select 
        p1.dob
    from players p1
    join teams t1

    on p1.team_id = t1.team_id

    where t1.name = 'Arawali'
)

 -- filtered players from arawali and 

 -- subquery : retruves all dobs of playters from aerawlai team

 -- and p.dob >= all, becuase a younger perosn has most greates dob


-- | DOB | Age |
-- |---|---|
-- | `1995-01-01` | Oldest |
-- | `1998-01-01` | Middle |
-- | `2000-01-01` | Youngest |






