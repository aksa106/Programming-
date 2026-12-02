
-- What is a transaction? A group of SQL operations treated as a single unit of work.


Begin ;

Update employees
set salary = 55000
where emp_id = 101;


commit;















