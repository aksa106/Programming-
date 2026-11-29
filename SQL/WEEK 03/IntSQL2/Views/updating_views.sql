--


--            UPDATING VIEWS



-- INSERT , UPDATE , DELETE


--simple view

-- Create view team_locations as 
-- select team_id, name, city 
-- from teams 



-- update team_locations 
-- set city = 'London'
-- Where team_id = 'T01'


select city
from team_locations
where team_id = 'T01'






