--DROP TABLE department;
CREATE TABLE department(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);
--SELECT * FROM employee;
--DROP TABLE employee;
CREATE TABLE employee(
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    dept_id INT
);

DROP TABLE professor;
CREATE TABLE professor(
    prof_id INT PRIMARY KEY,
    prof_name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    hod_id INT
);

 --DROP TABLE worker;
CREATE TABLE worker(
    worker_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL
);
--DROP TABLE payment;
CREATE TABLE payment(
    min_salary INT,
    max_salary INT,
    grade VARCHAR(2)
);

-- INSERTS on department table
INSERT INTO department VALUES(101, 'HR');
INSERT INTO department VALUES(102, 'IT');
INSERT INTO department VALUES(103, 'Finance');
INSERT INTO department VALUES(104, 'Marketing');

-- INSERTS on employee table
INSERT INTO employee VALUES(1, 'Alice', 50000, 101);
INSERT INTO employee VALUES(2, 'Bob', 45000, 102);
INSERT INTO employee VALUES(3, 'Charlie', 60000, NULL);
INSERT INTO employee VALUES(4, 'Diana', 48000, 101);
INSERT INTO employee VALUES(5, 'Eve', 70000, 103);
INSERT INTO employee VALUES(6, 'Frank', 65000, 105);

-- INSERTS on professor table
INSERT INTO professor VALUES(1, 'Alice', 50000, 3);
INSERT INTO professor VALUES(2, 'Bob', 45000, NULL);
INSERT INTO professor VALUES(3, 'Charlie', 60000, NULL);
INSERT INTO professor VALUES(4, 'Diana', 48000, 2);
INSERT INTO professor VALUES(5, 'Eve', 70000, NULL);
INSERT INTO professor VALUES(6, 'Frank', 65000, 5);
INSERT INTO professor VALUES(7, 'Henry', 55000, 3);


-- INSERTs on worker table
INSERT INTO worker VALUES(1, 'Alice', 24500);
INSERT INTO worker VALUES(2, 'Bob', 16900);
INSERT INTO worker VALUES(3, 'Charlie', 40000);
INSERT INTO worker VALUES(4, 'Diana', 35650);
INSERT INTO worker VALUES(5, 'Eve', 12000);
INSERT INTO worker VALUES(6, 'Frank', 29990);
INSERT INTO worker VALUES(7, 'Henry', 47670);

-- INSERTs on payment table
INSERT INTO payment VALUES(40000, 49999, 'A');
INSERT INTO payment VALUES(30000, 39999, 'B');
INSERT INTO payment VALUES(20000, 29999, 'C');
INSERT INTO payment VALUES(10000, 19999, 'D');

SELECT * FROM employee;
SELECT * FROM department;
SELECT * FROM professor;
SELECT * FROM worker;
SELECT * FROM payment;

--INNER JOIN 
select e.emp_id, e.name,
d.dept_name
from employee e join department d
on e.dept_id = d.dept_id;

--LEFT OUTER JOIN
select e.emp_id, e.name,
d.dept_id,d.dept_name
from employee e left join department d
on e.dept_id = d.dept_id;

--RIGHT OUTER JOIN
select e.emp_id, e.name,
d.dept_id,d.dept_name
from employee e right join department d
on e.dept_id = d.dept_id;

--FULL OUTER JOIN
select e.emp_id, e.name,
d.dept_id,d.dept_name
from employee e full join department d
on e.dept_id = d.dept_id;

--SELF JOIN
select p1.prof_id as prof_id, p1.prof_name as prof_name, p2.prof_id as hod_id, p2.prof_name as hod_name
from professor p1 join professor p2
on p1.hod_id = p2.prof_id;

--THETA JOIN
select w.worker_id, w.name, w.salary, p.grade
from worker w join payment p
on w.salary>=p.min_salary and w.salary <= p.max_salary;

--CROSS JOIN
select * from employee cross join department;
select * from department cross join employee;

--NATURAL JOIN
select e.emp_id, e.name,
d.dept_name
from employee e natural join department d;

