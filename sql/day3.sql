--Q1 non-IT employees in Bengaluru or Pune, top 3 by salary.
select *
from employees
where department  not like '%IT%' and city in ('Bengaluru','Pune')
order by salary desc
limit 3;
--Q2 average salary per department, rounded, highest first.
select department,(round(avg(salary),2))
from employees
group by department
order by round(avg(salary),2) desc;
--Q3 employee count per department and city.
select department,city,count(*)
from employees
group by department,city;
--Q4 cities with at least 4 employees.
select city,count(*)
from employees
group by city
having count(*)>=4;
--Q5 the department with the highest total salary.
select department,sum(salary)
from employees
group by department
order by sum(salary) desc 
limit 1;
--Q6 Average salary by department for employees hired before 1 Jan 2020
select department,avg(salary)
from employees
where hire_date <'2020-01-01'
group by department;
--Q7 The top 3 cities by total salary.
select city,sum(salary)
from employees
group by city
order by sum(salary) desc
limit 3;
--Q8 Departments where the maximum salary is above 90000.
select department,max(salary)
from employees
group by department
having max(salary)>90000;
--Q9 Departments with at least 2 employees earning more than 50000. Show the department and that count.
select department,count(*)
from employees
where salary >50000
group by department
having count(*)>=2;
--Q10 Employees whose last name is Reddy or Kumar.
select *
from employees
where last_name like '%Reddy%' or last_name like '%Kumar%';

--Use <> or = for exact matches, not LIKE. Q1 and Q10 work on this data, but LIKE '%...%' matches anywhere inside the text.

-- Q1: use this instead of: department not like '%IT%'
where department <> 'IT' and city in ('Bengaluru', 'Pune')

-- Q10: use this instead of the two LIKE conditions
where last_name in ('Reddy', 'Kumar')

--Give every calculated column a readable alias. This matters most because it's what people see in reports and 
--dashboards. In Q2, Q4, Q6, Q7 and Q8, the output columns are named round, count, avg and sum.
