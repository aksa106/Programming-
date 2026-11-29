-- Integrity Constraints
-- Integrity constraints are rules that prevent invalid data from entering the database.
-- Constraint	Meaning
-- NOT NULL	Value cannot be NULL
-- UNIQUE	Prevents duplicate values
-- PRIMARY KEY	Unique identifier; cannot be NULL
-- FOREIGN KEY	Ensures a reference points to a valid record
-- CHECK	Allows values satisfying a specified condition





-- CREATE TABLE player_demo (
--     player_id VARCHAR(10) PRIMARY KEY,
--     name VARCHAR(80) NOT NULL,
--     jersey_no INTEGER CHECK (jersey_no > 0),
--     team_id VARCHAR(10) REFERENCES teams(team_id)
-- );


----------------------------------------------------------------------

-- REFERENTIAL INTEGRITY 


-- A foreign key maintains a valid relationship between two tables.



-- teams
--   team_id (PRIMARY KEY)
--      ↑
--      |
-- players
--   team_id (FOREIGN KEY)



----------------------------------------------------------------------
