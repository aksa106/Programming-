-----------------------------------------------------------

--CREATING VIEWS 






-- create a view containing players names and jersey numbers 



-- CREATE VIEW player_detail AS
-- select name, jersey_no
-- from players 


--This creates a view named player_details, containing two columns.



-----------------------------------------------------------


-- QUERYING A VIEW
-- once a view is created you can query a view juist like a table. 


--select * from player_detail


-----------------------------------------------------------




--you can also filterr it 

-- select * from player_detail
-- where jersey_no = 99


-----------------------------------------------------------


-- Views with Calculated Values
-- Views can contain aggregate functions such as AVG(), SUM(), and COUNT().



--Create a view showing the avg host team score


-- CREATE VIEW average_host_score as(
--     select avg(host_team_score) as avg
--     from matches
-- ) 


-- select * from average_host_score



----------------------------------------------------------


-- DROP VIEW view_name; removes the view without deleting the underlying table.


-----------------------------------------------------------





















