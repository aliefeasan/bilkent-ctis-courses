drop table my_employee;

CREATE TABLE my_employee
  (id  NUMBER(4) CONSTRAINT my_employee_id_pk PRIMARY Key,
   last_name VARCHAR2(25),
   first_name VARCHAR2(25),
   userid  VARCHAR2(8),
   salary  NUMBER(9,2));

desc my_employee;

select * from my_employee;

INSERT INTO my_employee 
values(1,'Patel','Ralph','rpate1',895);

INSERT INTO my_employee 
values(2,'Dancs','Betty','bdancs',860);

INSERT INTO my_employee 
values(3,'Biri','Ben','bbiri',1100);

INSERT INTO my_employee
values(4,'Newman','Chad','cnewman',750);

select * from my_employee;


UPDATE my_employee
set last_name='Drexler'
where id=3;

UPDATE my_employee
set salary=1000
where salary<900;

select * from my_employee;
////
DELETE my_employee
where id=2;

commit;


INSERT  INTO my_employee
values(5,'Ropeburn','Audrey','aropebur',1550);

savepoint ali1;

delete my_employee;

select * from my_employee;

rollback  to savepoint ali1;


select * from my_employee;


commit;


INSERT  INTO my_employee
values(6,'&&lastname','&&firstname',lower(SUBSTR('&lastname',1,1)||SUBSTR('&firstname',1,7)),1230);


select * from employees;
CREATE VIEW EMPLOYEES_VU
as
    select employee_id,last_name,department_id
    from employees;
    
    
select * from EMPLOYEES_VU;

select last_name,department_id
from employees_vu;

select * from departments;
select * from locations;

create view locations_view 
as
    select department_id,department_name,l.location_id,city
    from departments,locations l;

select * from locations_view;

create table dept
as
select department_id id, department_name name
from departments;

alter table dept add constraint dept_pk primary key(id);

create sequence dept_deptid_seq
                increment by 10
                start with 200
                maxvalue 1000;

select dept_deptid_seq.CURRVAL
from dual;
            
insert into dept values(dept_deptid_seq.NEXTVAL,'Education');
insert into dept values(dept_deptid_seq.NEXTVAL,'Administration');

SELECT dept_deptid_seq.CURRVAL FROM dual;

select * from dept;

select * from employees;



