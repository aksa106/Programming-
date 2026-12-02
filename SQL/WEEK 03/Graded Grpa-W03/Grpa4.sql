
-- Problem Statement: 
-- Write an SQL statement to find student_fname and member_no of all students who have issued (borrowed) books on '2021-08-01'. lisdb: 



-- student f name
-- member no 

--- all students issued boos on 2021-8-1


--tables
-- students(student_fname)  
-- members(member_no)

-- book_issue(doi, member_no)


-- joining

-- students and members - roll_no
-- members and book_issue - member_no


select 
    DISTINCT 
    s.student_fname,
    m.member_no 

from students s
join members  m
on s.roll_no = m.roll_no

join book_issue b
on b.member_no = m.member_no

where b.doi = '2021-08-01'














