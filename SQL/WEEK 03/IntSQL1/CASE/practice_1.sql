-- Using the matches table, write an SQL query to display each match number, the guest team's score, and its performance category.

-- Classify the performance as follows:
-- - Excellent: Guest team scored 3 or more goals.
-- - Average: Guest team scored 1 or 2 goals.
-- - Poor: Guest team scored 0 goals.
-- Name the new calculated column performance






-----------------------------------------------------------------------


-- select match_num , guest_team_score ,

-- case 
--     when guest_team_score >= 3
--     then 'Excellent'

--     when guest_team_score >= 1 and guest_team_score <= 2
--     then 'Average'



--     else 'Poor'

-- end as Performance

-- from matches






-----------------------------------------------------------------------


-- Using the matches table, display the match number, host-team score, guest-team score, and a new column called result.

-- Classify each match as:
-- - Home Win: Host team scored more than the guest team.
-- - Away Win: Guest team scored more than the host team.
-- - Draw: Both teams scored equally.


select match_num, host_team_score, guest_team_score,

case 

    when host_team_score = guest_team_score
    then 'Draw'

    when host_team_score > guest_team_score
    then 'Home Win'

    when host_team_score < guest_team_score
    then 'Away Win'

end as result

from matches







