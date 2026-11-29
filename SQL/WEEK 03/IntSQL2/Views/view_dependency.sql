
--


--                VIEW DEPENDENCY


-------------------------------------------------------


--View dependency means one view relies on another view or table to retrieve its data.




------------------------------------------------------

-- 1. Direct Dependency: A view directly references another view.


-- Create view player_info as 
-- select name, jersey_no
-- from players 



-- Create view low_jersey_players as 
-- select name 
-- from player_info 
-- where jersey_no < 10


--Here low jersey players view directly depends onto the player info view 

-- select * from low_jersey_players



------------------------------------------------------

-- 2. Transitive Dependency: A view indirectly depends on another table or view through an intermediate view.


-- low_jersey
--     ↓
-- player_info
--     ↓
-- players (original table)


-- Here low jersey is indirectly dependent on players




------------------------------------------------------

-- Direct: View A references View B.
-- Transitive: View A references View B, which references Table C.
-- Important: Dropping a view that other views depend on can cause dependency errors. PostgreSQL normally prevents this unless you use CASCADE.


------------------------------------------------------


-- CASCADE 

-- CASCADE automatically removes dependent objects when dropping a database object.



------------------------------------------------------





-- Drop without CASCADE


--Drop View player_info



-- PostgreSQL gives an error because low_jersey depends on player_info.

------------------------------------------------------

-- Drop with CASCADE

Drop View player_info CASCADE

-- Postgre removes 
-- player_info
-- low_jersey


--The original players table remains unchanged.


