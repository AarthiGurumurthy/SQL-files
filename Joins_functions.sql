use hr;
-- fetch employee name department name:
/* joins syntax:
 select 
 from  table 1
 join type table 2
 on
 table 1.common_col=table 2.common_col; */
 -- inner join:
 select E.EMPLOYEE_ID,D.department_name,E.first_name
 from employees E
 inner join departments D
 on
 E.department_id=D.department_id;
 -- right join:
 select E.employee_id,D.department_name,E.first_name
 from employees E
 right join departments D
 on 
 E.department_id=D.department_id;
 -- left join:
 select E.employee_id,D.department_name,E.first_name
 from employees E
 left join departments D
 on 
 E.department_id=D.department_id;
 -- full join using union:
 select E.employee_id,D.department_name,E.first_name
 from employees E
 right join departments D
 on 
 E.department_id=D.department_id
 union
 select E.employee_id,D.department_name,E.first_name
 from employees E
 left join departments D
 on 
 E.department_id=D.department_id;
 
 -- fetch the employees along with their managers:
 -- self join: it connect with same coulumn
 select E.employee_id,E.first_name,Emp.first_name as manager_name
 from employees E
 inner join employees Emp
 on 
 Emp.employee_id=E.manager_id;
 
 -- fetch employee working on 'seattle' city:
 select t1.employee_id,t2.department_id,t3.city,t1.first_name
 from employees t1
 inner join departments t2
 on 
 t1.employee_id=t2.department_id
 inner join locations t3 on
 t2.location_id=t3.location_id
 where t3.city='seattle';
 
 
 use bankingdb;
 select A.ACCOUNT_ID,A.ACCOUNT_TYPE,A.BALANCE,
  T.TRANSACTION_TYPE,T.TRANSACTION_DATE,T.TRANSACTION_ID,T.AMOUNT
 FROM ACCOUNTS A
 INNER JOIN  TRANSACTIONS T ON
 A.ACCOUNT_ID=T.TRANSACTION_ID;
 
 select A.ACCOUNT_ID,A.ACCOUNT_TYPE,A.BALANCE,
  T.TRANSACTION_ID,T.TRANSACTION_TYPE,T.TRANSACTION_DATE,T.AMOUNT
 FROM ACCOUNTS A
 LEFT JOIN  TRANSACTIONS T ON
 A.ACCOUNT_ID=T.TRANSACTION_ID;
 
 select A.ACCOUNT_ID,A.ACCOUNT_TYPE,A.BALANCE,
  T.TRANSACTION_ID,T.TRANSACTION_TYPE,T.TRANSACTION_DATE,T.AMOUNT
 FROM ACCOUNTS A
 RIGHT JOIN  TRANSACTIONS T ON
 A.ACCOUNT_ID=T.TRANSACTION_ID;
 
 SELECT
    A.ACCOUNT_ID, A.ACCOUNT_TYPE, A.BALANCE,
    T.TRANSACTION_ID,
   T.TRANSACTION_DATE,
    T.TRANSACTION_TYPE,
    T.AMOUNT
FROM ACCOUNTS A
INNER JOIN TRANSACTIONS T
ON A.ACCOUNT_ID = T.TRANSACTION_ID
WHERE T.TRANSACTION_TYPE = 'DEPOSITE';

SELECT
    A.ACCOUNT_ID, A.ACCOUNT_TYPE, A.BALANCE,
    T.TRANSACTION_ID,
   T.TRANSACTION_DATE,
    T.TRANSACTION_TYPE,
    T.AMOUNT
FROM ACCOUNTS A
INNER JOIN TRANSACTIONS T
ON A.ACCOUNT_ID = T.TRANSACTION_ID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;
 
 