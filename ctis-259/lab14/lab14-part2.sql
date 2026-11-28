select stuid,count(bisbn)
from borrowing
group by(stuid);

select country,count(aid)
from authors
group by(country)
order by count(country) desc;

select aid,aname,asurname,count(isbn) "number of books"
from authors a, bookaut b
where a.aid=b.auid
group by(aid,aname,asurname);

select * from borrowing;

SELECT TO_CHAR(borrowdate, 'MM') AS borrow_month, COUNT(*) AS borrowing_count
FROM borrowing
WHERE TO_CHAR(borrowdate, 'YYYY')=2024
GROUP BY TO_CHAR(borrowdate, 'MM')
ORDER BY borrow_month;

select isbn,title,count(borrowdate) "number of borrowing times"
from books  left  outer join borrowing on bisbn=isbn
group by (isbn,title);

select title,count(borrowdate)
from borrowing left outer join books on bisbn=isbn
group by (title);

select * from authors;
select * from bookaut;
select * from borrowing;


select aid,aname,count(distinct isbn) "number of books written"
from bookaut,authors
where aid=auid
group by aid,aname
having  count(distinct isbn) >= 2;

select title,books.isbn ,count(auid) "number of authors"
from books,bookaut
where books.isbn=bookaut.isbn
group by(title,books.isbn);


select stid,stname,count(stuid)
from borrowing,students
where stuid = stid and returndate>duedate
group by(stid,stname);

select bisbn,stid,stname,returndate-duedate
from borrowing,students
where stuid = stid and returndate>duedate
group by(bisbn,stid,stname,returndate-duedate);

select bisbn,title,avg(returndate-borrowdate)
from borrowing,books
where bisbn=isbn and returndate is not null
group by(bisbn,title)
order by(avg(returndate-borrowdate)) desc;


select stuid,stname,stsurname,count(bisbn) "n of borrowed book"
from borrowing,students
where stuid=stid
group by (stuid,stname,stsurname)
having count(bisbn)>1;

select aid,aname,asurname,count(bookaut.isbn)
from bookaut,books,authors
where bookaut.isbn = books.isbn and authors.aid=bookaut.auid
group by (aid,aname,asurname)
having count(bookaut.isbn) >(select avg(count(isbn))
                    from bookaut
                    group by(auid));

select bisbn,count(borrowdate) "n of borrowing times"
from borrowing
group by(bisbn)
having count(borrowdate) = (select max(count(borrowdate))
                            from borrowing
                            group by(bisbn));
                            
select stid,stname,stsurname,max(borrowdate)
from students,borrowing,books
where bisbn=isbn and stuid=stid
group by(stid,stname,stsurname);


select * from borrowing order by borrowdate desc;

select stuid,bisbn,borrowdate
from borrowing 
where borrowdate > all (select borrowdate
                        from borrowing
                        where stuid=111);

