--  Problem Statement: 

--  Write an SQL statement to find the match number of the match held on '2020-05-15' and the name of the first assistant match referee who refereed that match. Print match_num first, followed by respective first assistant match referee name. Note: First assistant referee is to be obtained from the 'assistant_referee_1' attribute.[Database: FLIS] flisdb:


--------------------------------------------------------------------------

--match_num , held - 2020-05--15

-- name first ass eferee


select 
    m.match_num,
    r.name
    

from matches m 
join match_referees mr 

on m.match_num = mr.match_num 

join referees r 

on mr.assistant_referee_1 = r.referee_id

where m.match_date = '2020-05-15';
















