-- TABLE: students_2023

DROP TABLE IF EXISTS students_2023;

CREATE TABLE students_2023 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course VARCHAR(50)
);

INSERT INTO students_2023 (student_id, student_name, course) VALUES
(1, 'Aarav Sharma', 'Computer Science'),
(2, 'Ishita Verma', 'Mechanical Engineering'),
(3, 'Kabir Patel', 'Electronics'),
(4, 'Ananya Desai', 'Civil Engineering'),
(5, 'Rahul Gupta', 'Computer Science');

SELECT * FROM students_2023;






-- TABLE: students_2024

DROP TABLE IF EXISTS students_2024;

CREATE TABLE students_2024 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course VARCHAR(50)
);

INSERT INTO students_2024 (student_id, student_name, course) VALUES
(1, 'Aarav Sharma', 'Computer Science'),
(2, 'Ishita Verma', 'Mechanical Engineering'),
(3, 'Kabir Patel', 'Electronics'),
(4, 'Ananya Desai', 'Civil Engineering'),
(5, 'Rahul Gupta', 'Computer Science');

SELECT * FROM students_2024;


-- UNION --- Combine result but remove the duplicate 

Select student_name, course
from students_2023
UNION 
Select student_name, course
from students_2024;


-- UNION ALL --- Combine result but keep the deplicate


Select student_name, course
from students_2023
UNION ALl
Select student_name, course
from students_2024;

-- INTERSECT --- retuns common result in both tables 

Select student_name, course
from students_2023
INTERSECT
Select student_name, course
from students_2024;


--EXCEPT-- return result in first table but not in second table 

Select student_name, course
from students_2023
EXCEPT 
Select student_name, course
from students_2024;


