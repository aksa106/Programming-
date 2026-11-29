
-- Views Defined Using Other Views

-- you can create a new view from an exisiting view instead of directly querying the og table.


--Create a view containing player details 

-- CREATE VIEW player_detail AS(
--     select name, jersey_no
--     from players
-- )

-- create view low_jersey_players AS 
-- select name, jersey_no
-- from player_detail
-- where jersey_no < 10





----------------------------------------------------------


--              VIEW EXPANSION

-- it is the process of replacing a view reference with its underlying query


-- select * from low_jersey_players

-- Conceptually, SQL expands it into:
-- SELECT name, jersey_no
-- FROM players
-- WHERE jersey_no < 10;



-- Remember: View expansion continues until the query references the underlying tables



---------------------------------------------------------

-- VIEW DEPENDENCIES



--                   DIRECT DEPENDENCY















