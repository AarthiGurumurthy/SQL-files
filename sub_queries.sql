use hr;
-- sub query:
/*select col_name from table_name
  where col_name condition conditonal statement
  (select col_name from table_name where condition)*/
  
-- fetch employee earning maximum salary:
select employee_id,first_name,department_id,salary
from employees
where salary =
(select max(salary) from employees);

-- single row subquery or scalar sub query"
-- fetch all the employees who earn more than companies average salary:
select employee_id,first_name,department_id,salary
from employees
where salary >
(select avg(salary)from employees);

-- fetch employee who earn the salary range of the employee in department=50
select 
    employee_id,first_name,
    department_id,
    salary
from employees
where salary in (
    SELECT salary 
    FROM employees 
    WHERE department_id = 50
)
ORDER BY salary ASC, employee_id ASC;

-- finding employees who work in department located in london
select first_name,department_id
from employees
where department_id in (
select department_id from departments
where location_id =
(select location_id from locations
 where city ='London')
 )
order by employee_id asc;

-- find employee whose salary is atleast an employee in department 50 using ANY:
select 
    employee_id,first_name,
    department_id,
    salary
from employees
where salary > any 
(
    select salary 
    from employees 
    where department_id = 50
)
order by  employee_id ASC;

-- find the employee who salary is greater than ALL an employee in department =50:
select 
    employee_id,first_name,
    department_id,
    salary
from employees
where salary > all (
    select salary 
    from employees 
    where department_id = 50
)
order by salary asc, employee_id asc;

--   EXISTS
-- checking if any employee in department id is 50
select first_name,salary
from employees
where exists (
 select 1  from employees
 where department_id = 50
 );
 
 -- NOT EXISTS
 select  first_name,last_name,salary
 from employees
 where not exists (
 select 1 from employees
 where department_id = 50
 );
 
 -- CORERELATED SUB QUERY:
 -- employee salary greater than avg salary their department
 select e1.employee_id,e1.first_name,e1.salary,e1.department_id
 from employees e1 
 where salary > (select avg(salary) as avg_salary
 from employees e2
 where 
 e2.department_id=e1.department_id);
 
--     SUB QUERY TASK
use bankingdb;
select avg(amount) 
from transaction;

select *
FROM Transactions
WHERE Amount >
(
    SELECT AVG(Amount)
    FROM Transactions
);

-- Identify Accounts with Above-Average Balance
SELECT
    Account_ID,
    Account_Type,
    Balance,
    Customer_ID
FROM Accounts
WHERE Balance >
(
    SELECT AVG(Balance)
    FROM Accounts
)
ORDER BY Balance DESC;

--  Identify Deposit Accounts Using a Multi-Row Subquery:
SELECT
    Account_ID,
    Account_Type,
    Balance,
    Customer_ID
FROM Accounts
WHERE Account_ID IN
(
    SELECT Account_ID
    FROM Transactions
    WHERE Transaction_Type = 'Deposit'
);

-- Identify the Account with the Highest Balance:
SELECT
    Account_ID,
    Account_Type,
    Balance,
    Customer_ID
FROM Accounts
WHERE Balance =
(
    SELECT MAX(Balance)
    FROM Accounts
);