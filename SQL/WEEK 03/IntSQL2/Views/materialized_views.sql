

-- Materialized Views in SQL


-- A materialized view stores the result of a SQL query physically in the database, unlike a regular view.



-- Create a Materialized View


-- CREATE MATERIALIZED VIEW team_player_count as 
-- select team_id , Count(*) as total_players 
-- from players 
-- group by team_id 




-- Query the Materialized View

-- select * from team_player_count


-- It retrieves the stored results rather than recalculating the original query each time.


------------------------------------------------------

--Refresh the Materialized View

Refresh  MATERIALIZED VIEW  team_player_count

--This recalculates and stores the latest results.

------------------------------------------------------