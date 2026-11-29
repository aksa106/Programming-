
--                               CASCASDE

-- when a reference chanegs casacde tells us what happens to related records 


--  ON DELETE CASCADE
--If a team is deleted, its related players are automatically deleted.



-- ON UPDATE CASCADE
-- If a team's ID changes, corresponding player records automatically receive the updated ID.


Create Table player_demo(
    player_id VARCHAR(10) PRIMARY KEY,
    team_id VARCHAR(10) ,

    FOREIGN KEY(team_id) 
    REFERENCES teams(team_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE

)

--These cascading actions occur only if they are defined in the foreign-key constraint.



-- | Action | Meaning |
-- |---     |---      |
-- | `CASCADE` | Propagate the deletion or update |

-- | `SET NULL` | Replace referencing values with NULL |

-- | `SET DEFAULT` | Replace referencing values with their default |

-- | `NO ACTION` | Reject an operation if it leaves a constraint violation |





