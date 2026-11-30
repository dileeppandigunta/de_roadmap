--Q1 Show each employee's first_name, last_name, dept_name and the department budget
select e.first_name,e.last_name,d.dept_name,d.budget
from employees e
inner join departments d
on e.department=d.dept_name;
--Q2 Employees in departments with a budget above 2,000,000.
select e.department,count(e.department)
from employees e
inner join departments d
on e.department=d.dept_name
where d.budget >2000000
group by e.department;

--you answered a different question. It asked for the employees in those departments, 
--and you returned a count per department. Your join and WHERE are right, since only IT and Sales have a budget above 2,000,000 
--(Finance is exactly 2,000,000, so it's excluded). Just select the employee columns instead of grouping: 
select e.first_name, e.last_name, e.department, d.budget
from employees e
inner join departments d
  on e.department = d.dept_name
where d.budget > 2000000;
--Q3 For each department, show the dept_name and the head's full name. Join departments.head_emp_id to employees.emp_id.
select d.dept_name,e.first_name|| ' ' ||last_name as full_name
from employees e
inner join departments d
on d.head_emp_id=e.emp_id;
--Q4 For each department, show dept_name, employee count and total salary, sorted by total salary descending.
select department,count(*),sum(salary)as total_salary
from employees
group by department;

--start from departments and LEFT JOIN. This also shows departments with no employees:


select d.dept_name,
       count(e.emp_id) as emp_count,
       sum(e.salary) as total_salary
from departments d
left join employees e
  on e.department = d.dept_name
group by d.dept_name
order by total_salary desc nulls last;


--Q5 Show every department with its employee count, including 
--departments with zero employees. (Use COUNT(e.emp_id), not COUNT(*).)
select d.dept_name,count(e.emp_id)
from employees e
left join departments d
on e.department=d.dept_name
group by d.dept_name;

--You wrote from employees e left join departments d. A LEFT JOIN 
--keeps every row from the table after FROM. Your left table is employees, 
--so every employee is kept, and departments with no employees (Marketing and Legal) never appear. You get 5 rows and not 7.

--The question says to keep all departments, so departments must come first:


select d.dept_name, count(e.emp_id) as emp_count
from departments d
left join employees e
  on e.department = d.dept_name
group by d.dept_name
order by d.dept_name;
