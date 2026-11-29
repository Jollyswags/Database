# Write your MySQL query statement below
with cte as (
    select book_id, count(record_id) as cnt
    from borrowing_records
    where return_date is null
    group by book_id   
)
select cte.book_id, l.title, l.author, l.genre, l.publication_year, cte.cnt as current_borrowers
from cte
left join
library_books l
on cte.book_id=l.book_id
where l.total_copies-cte.cnt=0
order by cte.cnt desc, l.title