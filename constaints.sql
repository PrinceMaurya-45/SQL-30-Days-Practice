CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

insert into users (user_id,name,email,age)
values(001,'Ramu','vinodmaurya45@gmail.com', 25),
(002,'Samu','Maheshvinodmaurya45@gmail.com', 18),
(003,'Rahul','princemaurya45@gmail.com', 26),
(004,'Manish','princevinodkushawa5@gmail.com', 19),
(005,'Sanju','sanjushawa5@gmail.com', 20);

select * from users;

delete from users 
where user_id=101;