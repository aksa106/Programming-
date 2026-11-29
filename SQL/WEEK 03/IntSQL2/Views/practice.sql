
----------------------------------------------------

--        SEE ALL VIEWS CREATED IN ANY TABLE


-- SELECT table_name
-- FROM information_schema.views
-- WHERE table_schema = 'public';


-- select viewname, definition
-- from pg_views 
-- where schemaname = 'public'
  


-- Drop view player_detail 

-- Drop view average_host_score

-- Drop view  low_jersey_players

-- Drop view team_locations


----------------------------------------------------


-- Create view team_location as 
-- select name, city
-- from teams 


-- select * from team_location



-- Create view london_team as
-- select name , city 
-- from team_location
-- where city = 'London'



-- select * from london_team


