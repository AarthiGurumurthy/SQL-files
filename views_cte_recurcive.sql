use hr;
-- view :temperory table
create view dept_salary_summary as
select department_id,
 count(*)as employee_count,
 sum(salary)as total_payroll,
 avg(salary)as avg_salary
 from employees
 where department_id is not null
 group by department_id;
 
 -- access view:
 select*from dept_salary_summary;
 
 -- use the view for salary benchmarking
 select e.employee_id,
    e.first_name,e.salary,d.avg_salary
    from employees e
    join dept_salary_summary d
     on e.depatment_id=d.department_id
where e.salary > d.avg_salary;

-- identify department with more than 20 employees
select e.employee_id,e.first_name,d.department
from employees e
join depatment_salary_summary d;
select* from dept_salary_summary
where employee_count >20;

--    VIEW   TASK 
use bankingdb;
create view high_balance_accounts as 
select Account_ID,Account_type,Balance
from Accounts
where Balance > 30000;

select* from high_balance_accounts;

-- replace view:
create or replace view High_Balance_Accounts as
select a.Account_ID,a.Account_type,a.Balance,
    t.Transaction_ID,t.Transaction_type,t.Transaction_date,t.Amount
    from Accounts a
    inner join transactions t
    on a.Account_ID=t.Transaction_ID
    where a.Balance >30000;
select * from High_Balance_Accounts;

SELECT
    Account_ID,
    Account_Type,
    Balance,
    Customer_ID,
    Transaction_ID,
    Transaction_Date,
    Transaction_Type,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;

-- CTE:Approach 1-using sub query
select e.employee_id,e.first_name,e.salary,e.department_id
from employees e
where e.salary>(select avg(salary)
 from employees
 where department_id=e.department_id);
 
 -- approach 2:-using single CTE
 WITH DEPT_AVG AS
( 
SELECT DEPARTMENT_ID, AVG(SALARY) AS AVG_SALARY
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
GROUP BY DEPARTMENT_ID
)
SELECT E.EMPLOYEE_ID, E.FIRST_NAME, E.SALARY,E.DEPARTMENT_ID, AVG_SALARY
FROM EMPLOYEES AS E
JOIN DEPT_AVG AS D
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID
WHERE E.SALARY>D.AVG_SALARY;

 
/*
business problem 
the managrment want to identify dept  where:
- at least five emp are working
- the dept avg salary is higher tan the companys avg salary
- report should include dept_name,emp_count,tot_payroll and avg salary
*/
-- cte1=dept summary count,sum,avg
-- cte2=company avg(salary)

with dept_summary as
(
select department_id,
count(*)as  employee_count,
sum(salary)as tot_payroll,
avg(salary)as avg_salary
from employees
where department_id is not null
group by department_id
),
company_summary as 
(
select avg(salary)as company_avg from employees
)
select d.department_name,ds.employee_count,
ds.tot_payroll,
round(ds.avg_salary,2) as dept_avg,
round(cs.company_avg,2) as company_avg
from dept_summary ds
join departments d
  on ds.department_id=d.department_id
  cross join company_summary cs
  where ds.employee_count >= 5
  and ds.avg_salary > cs.company_avg;
-- case 2->cte with windows function

/*
business problem 
the hr manager wants to identify the top three salary rank
in every department for compansation analysis,
first,we calculate the salary rank of each employeenwith their depatment.
*/
with ranked_employee as 
(
select first_name,employee_id,department_id,salary,
dense_rank() over(partition by department_id order by salary desc) as salary_rank
from employees
where department_id is not null
)
select * from ranked_employees
where salary_rank <= 3
order by department_id,salary_rank;

/* recursive cte:
ceo ask:I want to se full reporting chain 
- every employee,how many levels deep they are from me ,and their path up to top */
with recursive org_chart as (
-- anchor:the starting point -the person with no manager(the president)
select employee_id,first_name,last_name,manager_id.job_id,
1 as org_level,
cast(first_name as char(1000)) as reporting_chain
from employees
where manager_id is not null
union all -- anchor query

-- recursive query
select e.employee_id,e.first_name,e.last_name,e.manager_id,e.job_id,
oc.rg_level+1,
concat(oc.reporting_chain,'->',e.first_name)
from employees e
inner join org_chart oc 
on e.manager_id =oc.employee_id
)
select org_level,first_name,last_name,job_id,
reporting_chain from org_chart
order by org_level,lasst_name;

-- generate the numbers using recursive cte:
with recursive generate_numbers as(
select 1 as numbers
union all
select numbers+1 from generate_numbers
where numbers < 50
)
select * from generate_numbers;

-- generate the date using recursive cte:

 WITH RECURSIVE generate_date AS (
    SELECT CAST('2024-01-01' AS DATE) AS days
    UNION ALL
    SELECT DATE_ADD(days, INTERVAL 5 DAY)
    FROM generate_date
    WHERE days < '2024-02-01'
)
SELECT * FROM generate_date;
-- find employee heirarchy in cte
WITH RECURSIVE employee_heirarchy AS (
    SELECT 
        employee_id,
        first_name,
        manager_id,
        1 AS Level
    FROM employees
    WHERE manager_id IS NULL
    
    UNION ALL
    
    SELECT 
        e.employee_id,
        e.first_name,
        e.manager_id,
        eh.Level + 1
    FROM employees e
    JOIN employee_heirarchy eh 
        ON e.manager_id = eh.employee_id
)
SELECT * FROM employee_heirarchy;
