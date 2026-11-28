select * from employees;

select job_id,max(salary) maximum,min(salary) minimum,avg(salary) average
from employees
group by job_id;

select job_id,count(*)
from employees
group by job_id;

select job_id,count(*)
from employees
where job_id='&enterId'
group by job_id;

select count(distinct manager_id)
from employees;


select max(salary) - min(salary) diffirence
from employees;


select manager_id,min(salary)
from employees
where manager_id is not null 
group by(manager_id)
having min(salary) > 6000
order by min(salary) desc;

