-- Views
--- Views are called as virtual tables in databases
-- Views are helpful when you repeatedly fetch the data from either one table or multiple tables
-- In those cases instead of writing queries again and again you can create a view
-- Further you can query the view
-- Syntax of creating a view
-- CREATE VIEW view_name AS SELECT
--Create a view called hr_employees
CREATE VIEW hr_employees AS
SELECT * FROM employee WHERE department='HR';
-- Fetch the data through view
SELECT * FROM hr_employees;
-- Creating more views to save some query writing time
-- employee(hr,sw,testing)
create view  dept_wise_employee_count as
select department,count(*) as dept_emp_count
from employee group by department;
-- Fetch the data from view
select * from dept_wise_employee_count;
-- Creating different database users
--GRANT privileges to users created
--Oracle Developer
show user;

-- Create a view with all the highest salaried employees
-- from their department

create view dept_maxs as 
with cte as 
(select  id,name,department,salary, rank() over(partition by department order by salary desc) as rank_
from employee where salary is not null)
select * from cte where rank_=1;

select * from dept_maxs;

DROP TABLE users CASCADE CONSTRAINTS;
CREATE TABLE users
(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    email VARCHAR(50) NOT NULL,
    contest_rating INT NOT NULL
);

 drop table users;
CREATE TABLE star_rating 
(
    start_ INT NOT NULL,
    stop_ INT NOT NULL,
    star INT NOT NULL
);


-- TRUNCATE TABLE users;
INSERT INTO users (id, name, age, email, contest_rating) VALUES (1, 'Alice Johnson', 22, 'alice.johnson@email.com', 1250);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (2, 'Bob Williams', 24, 'bob.williams@email.com', 1750);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (3, 'Charlie Brown', 21, 'charlie.brown@email.com', 2005);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (4, 'David Smith', 23, 'david.smith@email.com', 2900);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (5, 'Eve Carter', 20, 'eve.carter@email.com', 1400);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (6, 'Frank White', 25, 'frank.white@email.com', 3250);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (7, 'Grace Hall', 27, 'grace.hall@email.com', 900);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (8, 'Henry Adams', 22, 'henry.adams@email.com', 1600);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (9, 'Ivy Scott', 19, 'ivy.scott@email.com', 2200);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (10, 'Jack Turner', 26, 'jack.turner@email.com', 1450);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (11, 'Katherine Lee', 21, 'katherine.lee@email.com', 3100);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (12, 'Liam Martin', 23, 'liam.martin@email.com', 1850);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (13, 'Mia Robinson', 24, 'mia.robinson@email.com', 2500);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (14, 'Nathan Walker', 22, 'nathan.walker@email.com', 1300);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (15, 'Olivia King', 20, 'olivia.king@email.com', 1750);
INSERT INTO users (id, name, age, email, contest_rating) VALUES (16, 'Paul Harris', 28, 'paul.harris@email.com', 2950);




INSERT INTO star_rating (start_, stop_, star) VALUES (0, 1399, 1);
INSERT INTO star_rating (start_, stop_, star) VALUES (1400, 1599, 2);
INSERT INTO star_rating (start_, stop_, star) VALUES (1600, 1799, 3);
INSERT INTO star_rating (start_, stop_, star) VALUES (1800, 1999, 4);
INSERT INTO star_rating (start_, stop_, star) VALUES (2000, 2199, 5);
INSERT INTO star_rating (start_, stop_, star) VALUES (2200, 2899, 6);
INSERT INTO star_rating (start_, stop_, star) VALUES (2900, 3500, 7);

create view users_star as
select u.id, u.name,u.age, u.contest_rating , s.star from users u
join star_rating s 
on u.contest_rating between s.start_ and s.stop_;

select * from users_star;

-- A view to check how many users fall under each star_rating
create view rating_users_count as
select s.star,count(u.id) as total_users 
from
star_rating s
left join 
users u
on u.contest_rating between s.start_ and s.stop_
group by s.star
order by s.star;
-- fetches 
select * from rating_users_count;
insert into users values(17,'xyz',25,'xyz@example.com',2225);

-- Types of views
-- 1.Updated Views
-- a.It must be created on a single table
-- b. The source query that constructs the view should not contain DISTINCT,UNION,UNION ALL , INTERSECT,EXCEPT/MINUS
--c. It sholud not be created using a JOIN
-- d. It should not contain any single row or aggregate functions
-- e. It should not contain GROUP BY
-- Adv:
-- Updatable views can be updated using UPDATE query
-- When a view is UPDATED the underlying source table data is updated
select * from hr_employees;
-- The below update changes the data in source table (employee)
update hr_employees set gender='Male' where id=5;
-- second advantage of updatable query
select * from employee where id=5;
-- 2. Non-Updatele Views
-- ex: dept_wise_employee_count coz it has aggregate function and count
select * from dept_wise_employee_count;
update dept_wise_employee_count set dept_emp_count=40 
where department='Opeartions';

-- 1. Saving some time of query writing
-- 2. Data hiding
-- 3. Restricted Access
select * from rating_users_count;
-- Having multiple database users
-- DBADMIN -- > takes care of every users
-- different data base users, provides each user with their own responsibilities
--DBADMIN - Cannot maintain the data of 10 or 20 departments
-- department_operates are created 
-- each department operator is provided with access of data of their department
-- hr_employees --> hr_dept_operator

-- Creating different database users
-- How can we check all the current database users

select * from all_users;

-- COMMAND TO check all the tables from current user
select * from user_tables;
-- COMMAND TO check all the tables from current user
select table_name from user_tables;
-- Command to check all the views from current user
select view_name from user_views;--thisssss


-- STEPS:
-- 1. Only system user has the power to create more users
-- 2. If you want to create more database users you need to login as system
-- 3. After logging as system
--     CREATE USER identified BY password
-- 4. Creating a new user doesn't give any privileges to the user
-- 5. 

-- Inspecting the privileges SYSTEM is having
select * from session_privs;
-- Creating a user called hdo(hr_dept_operator)
create user c##hdo identified by 1234;

grant create session to c##hdo;
grant create table to c##hdo;

-- To verify how many tables are created in present use
show user;
select table_name from user_tables;
select * from hr_employees;
-- Giving access to hr_employees to c##hdo
GRANT SELECT ON system.hr_employees TO c##hdo;

select * from session_privs;