CREATE TABLE if not exists users1 (
    user_id serial PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) Not Null,
    age INT,
    city varchar(50)
);


select*from users1;

insert into users1(username,email,age,city)
values ('manish','princevinodmaurya45@gmail.com', 28, 'mumbai'),
('mohan','manishvinodmaurya45@gmail.com', 18, 'navi mumbai'),
('priya','priyamaurya45@gmail.com', 38, 'kolkata'),
('manikashi','manikashimaurya45@gmail.com', 23, 'lucknow');

DELETE FROM USERS1
WHERE
USER_ID = 2;

select user_id,username,age from users1; 

--using the update command for updating the age 

update users1
set age=25
where user_id=3;


--using the order by command in age

select * from users1 order by user_id ASC;


--using the update command for updating the city
update users1
set city= 'Uttarpredesh'
where age<=25; 


--updating 2item at a time city and age

update users1
set age=26,city='west bengal'
where user_id=6;


--updating but by using like command 
--yadi % sign staring mein hai to wo last ka match karega and last mein hai to staring mein dekhega 

update users1
set age=age+2
where username like '%Mohan';



--CHAPTER 10 
--Reanaming the ussername column to Full_Name

Alter table users1 
Rename column username to Full_Name;


--Changing the age column data type integer to small int 

Alter table users1 
Alter column age type smallint;


--Selecting the whole table 
select*from users1;

-- Adding the NOT NULL Constraint to city column 
Alter table users1
Alter column city set NOT NULL;

-- Adding the CHECK Constraint to AGE column                        @@@@  CONFUSING ALWAYS CARE ON THIS 
Alter table users1
Add constraint age check (age>=18);


--Renaming the table users1 to customer
Alter table users1
Rename to Customer;

--Selecting all the column from customer table 
select*from customer;








