create table employee(
	employee_id SERIAL PRIMARY KEY,
	name VARCHAR (100) NOT NULL,
	position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	salary NUMERIC (10,3)
);



SELECT * FROM employee;




insert into employee (name,degistination,department,hire_date,salary)values 
('Amit','Manager','Human Resourace','2026-01-07',300000.00),
('Soham','Team leader','Human Resourace','2026-03-17',250000.00);




alter table employee rename column position  to Degistination;


TRUNCATE table employee;   #serial no. fir starting se start na ho ke continues aage badhata hai
TRUNCATE table employee restart identity;  #Isme counting starting se hoti hai serial no. mein



