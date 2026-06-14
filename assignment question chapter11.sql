--Drop the tabe if it already exists 
DROP table if exists employ;
--Create the employ table
create table employ(
employ_id BIGSERIAL primary key,
first_name VARCHAR (50)NOT NULL,
last_name VARCHAR (50) NOT NULL,
department VARCHAR(50),
salary DECIMAL (10,2)CHECK (salary>0),
joining_date DATE NOT NULL,
age INT CHeck (age>=18)
);

select * from employ;

--ENTERING SOME SIMPLE DATA INTO THE EMPLOYEES TABLE 
INSERT INTO employ (first_name,last_name,department,salary,joining_date,age)VALUES 
('Amit','Sharma','IT',600000.00,'2022-05-01',29),
('Ravi','kumar','Finance',700000.00,'2020-03-10',35),
('Neha','Patel','HR',55000.00,'2021-08-15',32),
('Anjali','Verma','IT',65000.00,'2019-11-22',28),
('Suresh','Reddy','Operation',50000.00,'2013-01-10',26);


--Practice Assignment Question with Answer 
-- Que-1 Retrive all employe first_names and their department 

select first_name, department
from employ;

--Que-2 Update the salary of all the employ in the IT department by increasing it by 10%

update employ
set salary =salary +(salary*0.10)
where department='IT';

--Que-3 Delete all employ who are older then 34 years.
delete from employ
where age>34;

--Que-4 Add a new column 'email' to the employ table
Alter table employ 
add column email varchar(100);

--Que-5 Rename the department column to dept_name.
Alter table employ
Rename department to dept_name;


--Que-6 Retrive the names of employ who joined after january 1,2021.
Select first_name 
from employ 
where joining_date <'2021-01-01';


--Que-7 Change the data type of the salary column to interger
Alter table employ
Alter column salary type integer;


--Que-8 List all employ with their age and salary in decending order of salary 
select age, salary 
from employ
Order by salary DESC;


--Que-9 Insert a new employ with the following detail: 'Raj','Singh','Marketing',60000,'2023-09-15',30.
INSERT INTO employ 
(first_name, last_name, dept_name, salary, joining_date, age)
VALUES 
('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30);


--Que-10 Update age of employ +1 to every employ 

Update employ 
Set age=age+1;
