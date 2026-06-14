create table employee2(
	employee_id INT PRIMARY KEY,
	name VARCHAR (100) NOT NULL,
	position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	salary NUMERIC (10,3)
);



SELECT * FROM employee2;




insert into employee2 (employee_id, name, position,department,hire_date,salary)values 
(111, 'Amit','Manager','Human Resourace','2026-01-07',300000.00),
(112, 'Mohit','Assist Manager','Human Resourace','2024-03-17',280000.00),
(103, 'Soham','Team leader','Human Resourace','2026-03-17',250000.00);


delete from employee2
Where employee_id=112;

alter table employee2
Drop column salary;

Drop table if exists employee3;

Drop database if exists student1;
