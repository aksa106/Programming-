--  Problem Statement: 
-- Q001lisdb: Write an SQL statement to find the book titles and the number of copies of the books which has the word 'Database' in their title.[Database: LIS] lisdb:




-- book titles
-- number of copies
--  title word : database 


-- tables 
-- book_catalogue (title) book titles, title word
-- book _copies(accession no)


select 
    b.title,
    count(bc.accession_no) as Number_of_copies

from book_catalogue b
join book_copies bc

    on b.ISBN_no = bc.ISBN_no

where b.title LIKE '%Database%'

group by  b.ISBN_no, b.title



-- Why group by ISBN_no as well?

-- Two different books can have the same title but different ISBN numbers. Grouping only by title could combine their copies incorrectly.
