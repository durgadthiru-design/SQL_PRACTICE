create database hcl;
use hcl;

create table details
(emp_id int,
name varchar(50),
department varchar(50),
salary int,
city varchar(50),
bonus int );

select *from details;

insert into details 
values
(101,'arun','it',50000,'chennai',5000),
(102,'priya','hr',45000,'bangalore',null),
(103,'rahul','it',60000,'bangalore',7000),
(104,'divya','sales',40000,'chennai',4000),
(105,'kiran','it',55000,'hyderabad',null);

select *from details;

-- where--

select *from details
where department ='IT';

select *from details
where salary>50000;

select *from details
where salary<50000;

select 
*from details
where city ='chennai';

select 
*from details
where salary=45000;
-- AND----
select 
*from details
where salary>50000 and department ='IT';

select 
*from details
where city='Bangalore' and salary>50000;

select 
*from details
where city='Bangalore' and department='IT';



-- OR-----------------------------------------------------------------
select 
*from details
where department = 'hr' or department='IT';

select 
*from details
where city='Bangalore' OR city = 'chennai';

select 
*from details
where salary=40000 or salary=60000;


--------------- NOT ------------------------


select 
*from details
where not department='IT';

select 
*from details
where not city='chennai';

select 
*from details
where not salary=50000;


--------- BETWEEN----------

select 
*from details
where salary between 40000 and 50000;


select 
*from details
where emp_id between 102 and 104;

------------------ IN ------------

select 
*from details
where city in('chennai','Bangalore','Hyderabad');


select 
*from details
where department in('IT','Sales');

select 
*from details
where salary in(40000,50000,60000);


------------- Like------------------

select 
*from details
where name like 'A%';

select 
*from details
where name like 'P%';

select 
*from details
where name like '%n';

select 
*from details
where name like '%i%';

select
*from details
where city like '%A%';

------------ Wildcards%and_----------------

select 
*from details
where name like 'A%';


select 
*from details
where name like 'a___';

-------------- isnull------------------

select
*from details
where bonus  is null;

select bonus,name
from details
where bonus  is null;

--------------- isnot null--------------
select
*from details
where bonus  is not null;

select  bonus,name
from details
where bonus  is not null;

--------------- orderby-----------------

select 
*from details
order by salary ;

select 
*from details
order by salary asc ;

select 
*from details
order by salary desc;


select 
*from details
order by name desc;

select 
*from details
order by department asc , salary desc;

---------------- aggreate functions-------------

select count(*)
from details;


select count(bonus)
from details;

select count(department)
from details
where department = 'it';


select sum(bonus)
from details;

select avg(salary)
from details;

select avg(salary)
from details
where department = 'it';

select min(salary)
from details;

select min(bonus)
from details;

select max(salary)
from details;

select max(bonus)
from details;

-------------- groupby-----------------
select department,count(*)
from details
group by department;

select department ,sum(salary)
from details
group by department;


select department ,avg(salary)
from details
group by department;

select department ,min(salary)
from details
group by department;

select department ,max(salary)
from details
group by department;

select city , count(*)
from details
group by city;

select city , sum(salary)
from details
group by city;


------------ having ----------------

select department,count(*)
from details
group by department
having count(*)>1;

select department,sum(salary)
from details
group by department
having sum(salary)>100000;


select department,max(salary)
from details
group by department
having max(salary)>55000;

select city,count(*)
from details
group by city
having count(*)>1;
---------------------------------------------------------------------
select *
from details 
where department = 'it' and salary >50000
order by salary desc;

select department, avg(salary)
from details
group by department
having avg(salary)>45000;

select department,sum(salary)
from details
group by department 
order by sum(salary) desc;

select city,count(*)
from details
group by city
having count(*) >1;

select *
from details
where salary between 45000 and 60000
order by salary desc;

select *
from details
where (city = 'chennai' or city='bangalore') and salary >45000;


select department,max(salary)
from details
group by department
order by max(salary)desc;


