
--              TRANSACTIONS AND INTEGRITY CONSTRAINTS




-----------------------------------------------------------------------

-- Transactions
-- A transaction is a group of SQL operations treated as one unit.

-- Golden rule: Either all operations succeed, or none of them takes effect.




--      Suppose we want to change a player's jersey number.


-- player_id : P1001
-- jersey_no : 99

-- BEGIN;

-- UPDATE players 
-- SET jersey_no = 10 
-- WHERE player_id = 'P1001';

-- COMMIT;


select player_id, jersey_no 
from players 
where player_id = 'P1001'



-- BEGIN;

-- UPDATE players 
-- SET jersey_no = 10
-- WHERE player_id = 'P1002';


-- ROLLBACK;

