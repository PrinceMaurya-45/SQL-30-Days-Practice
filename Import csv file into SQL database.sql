CREATE TABLE import( 
    employ11_id INT PRIMARY KEY, 
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50),
    salary NUMERIC(10,2),
    joining_date DATE,
    age INT
);


select * from import;


--How to import CSV File into SQL   


-- SET datestyle = 'DMY';

-- \copy import(
--     employ11_id,
--     first_name,
--     last_name,
--     email,
--     department,
--     salary,
--     joining_date,
--     age
-- )
-- FROM 'C:/Users/princ/Downloads/import_employees (1).csv'
-- DELIMITER ','
-- CSV HEADER;




--ARITHMETIC OPERATIONS
--Que-1 Retrieve the first_name salary and calculate the 10% bonus on the salary

SELECT
	FIRST_NAME,
	SALARY,
    (SALARY * 0.10) AS BONUS
FROM IMPORT;


-- Que-2 Calculate the annual salary and the salary increment by 5%. Show the monthly new salary as well 
select first_name, last_name, salary,
(salary *12) As annual_salary,
(salary * 0.05) As increment_salary,
(salary+salary*0.05)As new_salary,    -- BOTH LINE 52 AND 53 ARE SAME BUT FORMULA IS DIFFERENT 
(salary*1.05)As second_new_salaRY     -- 100% SALARY * INCREMNENT SALARY = NEW_SALARY
from import;






--COMPARISON OPERATOR '=','!= OR <>', '>','<','>=','<='
--Que-1 Find the age of the people who greater then 30

SELECT * FROM IMPORT
WHERE AGE = 30;


--Que-2 Find the age group the people who is not greater then 30
SELECT * FROM IMPORT
WHERE AGE <> 30;
       --OR
SELECT * FROM IMPORT
WHERE AGE != 30;

--Find the peple who's salary is greater then 50000

Select first_name ,salary from import 
where salary >50000;








--CHAPTER-16 LOGICAL OPERATOR IN SQL -------------XX--------   'AND', 'OR', 'NOT '
--Using AND operation
--Que-1  Find the salary who's is greater then 50000.00 and age is more then or equal to 40

Select first_name, salary, age from import 
where salary >=50000.00 AND age>40;


--Using OR operater 
Select first_name, salary, age from import 
where salary >=700000.00 OR age>55;


--Using NOT Operator 
select * from import 
where NOT(department= 'IT')





--CHAPTER-17 BETWEEN LIKE AND IN OPERATOR IN SQL 

--1) Retrieve employe who salary is between 40000.00 and 60000.00 ------ Use between operator 

Select first_name, salary 
from import 
where salary between 40000.00 And 60000.00;

--2) Find employ who email address end with gmail.com ----- Use LIKE operator 

select first_name, email 
from import 
where email like '%gmail.com';

--3) Retrieve employ who belong to either the finance or marketing department ---- Use IN operator 

select first_name,last_name,department 
from import 
where department IN ('IT', 'Marketing ');





--CHAPTER-18 OTHER OPERATOR IN SQL
-- IS NULL Operator, LIMIT Operator, Distinct Operator & ORDER BY Operator 

--1) Find the employee where the email column is null (if applicable)

select * from import 
where email is null;


--2)Listed the employ shorted by salary in Decanding order 
select first_name, last_name, salary
from import 
order by salary DESC;


--3) Retrieve the top 5 highest paid employ 
select first_name, last_name, salary
from import 
order by salary DESC
LIMIT 5;

--4) Retrieve the list of unique department 
Select DISTINCT department
from import;

-- Useing count operator to find the unique department
select count (DISTINCT department)
from import;









