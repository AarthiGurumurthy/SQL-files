use hr;
-- DQL
/* 01 / Salary shortlist 
List employee ID, full name and salary for employees in department 60 earning more than 5,000. Sort by
salary descending.*/
select employee_id,concat(first_name,'_',last_name) as Full_name,salary
from employees
where salary >5000 and department_id=60
order by salary desc;
/*02 / Recruitment records 
Find employees hired during 1997 who do not receive a recorded commission. Display employee ID,
name and hire date*/
select employee_id,first_name,hire_date
from employees
where commission_pct is null and year( hire_date)='1997';

/*03 / Department payroll 
For each assigned department, display employee count, total salary and average salary. Include only
departments with at least five employees.*/
select department_id,
sum(salary)as total_salary,
count(employee_id) as Employee_count,
avg(salary) as Average_salary
from employees
where department_id is not null
group by department_id
having count(employee_id)>=5;

/*04 / Hiring trend 
Show the number of employees hired in each calendar year from 1995 to 2000, including only years with
recorded hires. Sort chronologically.*/
select count(employee_id) as Employee_count,year(hire_date) as Hire_year
from employees
where year(hire_date) between '1995' and'2000'
group by year(hire_date)
order by Hire_year; 

/*05 / Salary band distribution 
For each assigned department, count employees in three salary bands: below 5,000; 5,000 to below
10,000; and 10,000 or above. Also display the percentage in the highest band, rounded to two decimals.
*/
select department_id,
sum(case when salary<5000 then 1 else 0 end) as Below_5000,
sum(case when salary>=5000 and salary<10000 then 1 else 0 end) as Between_5000to10000,
sum(case when salary>=10000 then 1 else 0 end) as Above_10000,
round(
sum(case when salary>=10000 then 1 else 0 end)*100/count(*),2) as Highest_band
from employees
where department_id is not null
group by department_id
order by department_id;

--  Joins
/*06 / Employee directory 
Display employee ID, full name and department name for every employee with an assigned department.*/
select e.employee_id,
concat(first_name,'-',last_name) as full_name,d.department_name
from employees e
join  departments d 
on
e.employee_id=d.department_id;

/*07 / Job profile 
Display each employee’s name, job title, salary and the minimum and 
maximum salary defined for that job.*/
select e.first_name,j.job_title,
j.max_salary,j.min_salary,e.salary
from employees e
inner join jobs j
on 
e.job_id=j.job_id
order by e.employee_id;

/*08 / Department staffing 
Display every department name and its employee count, including departments with no employees.*/
select count(e.employee_id)as Employee_count,d.department_name,d.department_id
from departments d
left outer join
employees e on
d.department_id=e.department_id
group by department_id,
department_name
order by department_id ;

/*09 / Manager directory 
Display every employee’s name and immediate manager’s name, including employees without a
manager.*/
select e.employee_id,concat (e.first_name,'_',e.last_name)as Employee_name,
e1.first_name as Manager_name
from employees e
inner join employees e1
on
e1.employee_id=e.manager_id;

/*10 / Geographical workforce report 
For each region with at least one assigned employee, report region name, number of distinct staffed
departments, employee count and average employee salary. Sort by employee count descending.*/
select count(e.employee_id) as Employee_count,
round(avg(e.salary))as Average_salary,r.region_name,
count(distinct d.department_id)as dis_staffed
from regions r
join countries c
on
 r.region_id=c.region_id
 join locations l
 on
 c.country_id=l.country_id
 join departments d
 on
 l.location_id=d.location_id
 join employees e
 on
 d.department_id=e.department_id
 group by
 r.region_id,r.region_name
 order by
 Employee_count desc;
 
 /*11 / Above-average earners 
Find employees earning more than the overall company average salary. Display name and salary*/
 select first_name,salary from employees
 where salary >
 (select avg(salary)as Avg_salary 
 from employees);

/*12 / IT employee list 
Retrieve employee ID, name and salary for employees in the department named IT, without using a join.*/
select employee_id,first_name,salary
from employees
where department_id in
(select department_id from departments
where department_name = 'IT');

/*13 / Department salary benchmark
Find employees earning more than the average salary of their own department. Exclude employees
without a department.*/
select e.first_name,e.department_id,e.salary
from employees e
where e.department_id is not null and 
e.salary >
(select avg(e1.salary) from employees e1
where 
e1.department_id=e.department_id
)
order by e.salary,e.department_id	desc;

/*14 / No recorded job history 
Identify employees who have no records in job_history. Display employee ID and full name.*/
select e.employee_id,concat(e.first_name,'_',e.last_name) as full_name
from employees e 
where not exists(
select 1 from job_history j
where
 j.employee_id=e.employee_id);
 
/*15 / Second-highest departmental salary 
Find employees receiving the second-highest distinct salary in their assigned department. Include ties
and omit departments with fewer than two distinct salaries.*/
select e.employee_id,e.first_name,e.department_id,e.salary
from employees e
where department_id is not null and
e.salary =
(select distinct e1.salary 
from employees e1
where e1.department_id=e.department_id
order by e1.salary desc
limit 1 offset 1);

--     windows Function:
/*16 / Company salary ranking EASY
Rank all employees by salary from highest to lowest. Equal salaries must share a rank, with no gaps in
ranking.*/
select first_name,salary,
dense_rank() over(order by salary desc) as Employee_Rank
from employees;

/*17 / Department average per employee 
Display employee name, department ID, salary and department average salary for each assigned
employee without collapsing individual rows.*/
select concat(first_name,'_',last_name) as Employees_name,department_id,salary,
avg (salary) over(partition by department_id ) as Dept_Avg_Salary
from employees
where department_id is not null;

/*Top three employees 
Return up to three highest-paid employees from each assigned department. Break salary ties using the
lower employee ID first.*/

select 
    concat(first_name,'_',last_name)as employee_name,
    department_id,salary,Employee_rank
from (
    select employee_id,department_id,
          first_name,last_name,salary,
        row_number() over (
            partition by department_id 
            order by salary desc, employee_id asc
        ) as Employee_rank
    from employees
    where department_id is not null
) ranked
where Employee_rank <= 3
order by 
    department_id asc, 
    Employee_rank asc;

/*19 / Hiring interval 
For each assigned department, display employees in hiring order, the previous employee’s hire date and
the number of days between the two hires. Break date ties by employee ID.*/

select first_name,department_id,salary,hire_date,
lag(hire_date) 
 over(partition by department_id order by hire_date) as prev_hire ,
datediff(hire_date,lag(hire_date)
   over (partition by department_id order by hire_date asc))as Diff_Between_Days
from employees
where department_id is not null
order by
department_id asc,
hire_date asc,employee_id asc;

/*20 / Payroll concentration 
Within each assigned department, order employees by salary descending and employee ID ascending.
Display each employee’s cumulative salary and cumulative percentage of department payroll.*/

select employee_id,department_id,salary,
sum(salary) over(partition by department_id order by salary desc,employee_id asc
rows between unbounded preceding and unbounded following)as cum_salary,
round(
cume_dist() 
over(partition by department_id order by salary desc)*100,2) as cum_percentage
from employees
where department_id is not null
order by department_id asc,employee_id asc;

 