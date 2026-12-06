use hr;
--  a query to display the all column from the region table
select region_id,region_name
from regions;
select* from regions
where region_id is not null;
-- retrive the firstname,lastname,salary from the employee table
select first_name,last_name,salary
from employees;

-- display the unique job id in employee table to see type of jobs
select distinct job_id,job_title 
from jobs;
select distinct job_id
from employees;

-- List all employees from the employees table who work in department 60.
select * from employees
where department_id = 60;

-- Find all countries in the countries table that belong to region 3.
select*from countries
where region_id=3;

-- Display the first_name and last_name of employees who earn a salary greater than $10,000.
select first_name,last_name,salary
from employees
where salary >=10000;

-- Retrieve all details of employees whose last_name starts with the letter 'k'
select last_name
from employees
where last_name like 'k%';

-- List the first_name and hire_date of employees hired between January 1, 1995,and December 31, 1997.
select first_name,hire_date
from employees
where hire_date between '1995-01-01' and '1997-12-31';

-- Find all locations in the locations table where the state_province is NULL.
select *from locations
where state_province is null;

-- Display the first_name and salary of employees who are either;Programmers;(IT_PROG);Sales Representatives (SA_REP).
select first_name,salary,job_id
from employees
where job_id in ('IT_PROG','SA_REP');

-- Show the first_name and salary of all employees, sorted by salary in descending order.
select  first_name,salary
from employees
order by salary desc;

-- Find the total number of employees currently working in the company.
select count(employee_id)
from employees;

-- Calculate the average salary of all employees in the employees table.
select avg(salary)
from employees;

-- Find the highest (MAX) and lowest (MIN) salary offered across all job roles.
select department_id, 
max(salary)as highest_salary,
min(salary)as lowest_salary
from employees
where department_id is not null
group by department_id;

-- Calculate the total salary (SUM) spent on employees in department 50.
select department_id,
sum (salary)as total_salary
from employees
where department_id is not null
group by department_id
having department_id =50;

-- Display the number of employees in each department.
select department_id, 
count(employee_id) as employee_count
from employees
group by department_id;

-- List the job_id and the average salary for each job, but only for those jobs where the average salary is above $8,000.
select job_id,avg(salary) as average_salary
from employees
group by job_id
having average_salary > 8000;

-- Display the first_name of employees concatenated with their last_name (separated by a space) and rename the column as Full Name;.
select concat(first_name,' ',last_name) as firstname
from employees;

-- Retrieve the first 5 records from the employees table.
select*from employees
limit 5;

-- Find the number of employees who receive a commission (where commission_pct is not NULL).
select count(commission_pct) as commission
from employees
where commission_pct is not null;