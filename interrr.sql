--1
--. Write the SQL queries using the following DDL commands 
--a. CREATE 
--b. ALTER 
--i. ALTER + ADD 
--ii. ALTER + MODIFY 
--iii. ALTER + DROP 
--c. RENAME 
--d. DROP 
--e. TRUNCATE 

create table employ(
    emp_id int primary key,
    name varchar(50),
    dept varchar(50),
    salary int,
    email varchar(50)
    );
    
alter table employ add(age int);
alter table employ modify(email varchar(20));
alter table employ drop column age;
alter table employ rename column salary to emp_sal;
alter table employ rename to emp;

select * from emp;
truncate table emp;
drop table emp;


--2
-- Write the SQL queries using the following DML/DQL commands on a Table. 
--Give at least 3 example queries for each command listed 
--a. INSERT 
--b. UPDATE 
--c. DELETE 
--d. SELECT

create table employ(
    emp_id int primary key,
    name varchar(50),
    dept varchar(50),
    salary int,
    email varchar(50)
    );
insert into employ(emp_id, name, dept, salary, email) values(1,'john', 'HR',60000,'fsds@fkjskd') ;
insert into employ(emp_id, name, dept, salary, email) values(2,'bob', 'CR',50000,'fsds@fkjskd') ;
insert into employ(emp_id, name, dept, salary, email) values(3,'charlie', 'SW',70000,'fsds@fkjskd') ;

update employ set salary=40000 where emp_id=1;
update employ set email='bob@x.com' where emp_id=2;
update employ set name='charlyy' where emp_id=3;

delete from employ where emp_id=3;

select * from employ;

--3
--Write the SQL query to CREATE a table with the following CONSTRAINTS. Also 
--write the INSERT queries on the created table to illustrate the scenarios that 
--violate the CONSTRAINTS 
--a. NOT NULL 
--b. UNIQUE 
--c. CHECK 
--d. DEFAULT 

drop table employ;
create table employ(
    emp_id int unique,
    name varchar(50) not null,
    dept varchar(50) ,
    salary int default 10000,
    age int check (age>18 and age<60)
    );

insert into employ(emp_id,dept,age) values(1,'hr',12);


--4
--Write the SQL query to CREATE a table with the following CONSTRAINTS. Also 
--write the INSERT queries on the created table to illustrate the scenarios that 
--violate the constraints 
--a. PRIMARY KEY 
--b. FOREIGN KEY 
--c. CHECK

create table employ(
    emp_id int primary key,
    name varchar(50),
    dep_id int references dept(id),
    age int check (age>18 and age<60)
    );
drop table dept;   
create table dept(
    id int primary key,
    name varchar(20)
    );
insert into dept values(1,'SW');
insert into dept values(1,'hr');
insert into employ values (2, 'klin',1,2);
--5. Write the SQL queries using the following SET operators. Give at least 2 
--example queries for each operator listed 
--a. UNION 
--b. UNION ALL 
--c. INTERSECT 
--d. MINUS/EXCEPT

--a. UNION 
select name from employ union select name from dept;
select name from employ union select name from dept;

--b. UNION ALL - gives duplicates also
select name from employ union all select name from dept;
select dept from employ union all select name from dept;

--c. INTERSECT 
select name from employ intersect select name from dept;
select dept from employ intersect select name from dept;

--d. MINUS/EXCEPT 
select name from employ except select name from dept;
select dept from employ except select name from dept;

--6. Write the following SQL sub-queries with at least 2 examples for each 
--a. Single Row Single Column (Scalar) Sub-query 
select name from employ where salary = (select max(salary) from employ);
select dept from employ where emp_id = (select min(emp_id) from employ);

--b. Multiple Row (Single Column or Multiple Column) Sub-query 
select name from employ where salary in (select salary from employ where salary>50000);
select emp_id, name from employ where emp_id in (select emp_id from employ where dept='HR');

--7. Write the following SQL sub-query with at least 2 examples 
--a. Co-related sub-query 
select name from employ e1 where salary > (select avg(salary) from employ e2 where e1.dept=e2.dept);
select emp_id, name from employ e1 where salary = (select max(salary) from employ e2 where e1.dept=e2.dept);

--8. Write the SQL queries to CREATE a table with FOREIGN KEY constraint with 
--the following ON DELETE operations 
--a. ON DELETE CASCADE 
create table dept(
    id int primary key,
    name varchar(20)
);
create table employ(
    emp_id int primary key,
    name varchar(50),
    dep_id int references dept(id) on delete cascade
);

--b. ON DELETE SET NULL 
create table dept(
    id int primary key,
    name varchar(20)
);
create table employ(
    emp_id int primary key,
    name varchar(50),
    dep_id int references dept(id) on delete set null
);



--9
-- Create the students table
CREATE TABLE students (
    roll_number NUMBER PRIMARY KEY,
    name VARCHAR(50),
    math NUMBER,
    phy NUMBER,
    che NUMBER,
    cs NUMBER,
    es NUMBER,
    eng NUMBER
);

-- Insert 10 records into the students table
INSERT INTO students VALUES (1, 'Alice', 90, 85, 80, 70, 75, 95);
INSERT INTO students VALUES (2, 'Bob', 88, 80, 78, 85, 82, 91);
INSERT INTO students VALUES (3, 'Charlie', 92, 87, 85, 88, 80, 90);
INSERT INTO students VALUES (4, 'David', 85, 79, 83, 76, 88, 87);
INSERT INTO students VALUES (5, 'Emma', 91, 89, 86, 90, 78, 92);
INSERT INTO students VALUES (6, 'Frank', 84, 77, 79, 74, 86, 83);
INSERT INTO students VALUES (7, 'Grace', 95, 92, 89, 93, 91, 97);
INSERT INTO students VALUES (8, 'Hank', 89, 84, 81, 79, 77, 85);
INSERT INTO students VALUES (9, 'Ivy', 87, 82, 79, 75, 80, 86);
INSERT INTO students VALUES (10, 'Jack', 93, 88, 87, 92, 90, 94);

-- Retrieve students with the 4th rank based on total_score
SELECT name, total_score, rank_val
FROM (
    SELECT name, 
           (math + phy + che + cs + es + eng) AS total_score,
           RANK() OVER (ORDER BY (math + phy + che + cs + es + eng) DESC) AS rank_val
    FROM students
) ranked_students
WHERE rank_val = 4;

--10. Write the SQL queries using the following Aggregate Functions. The queries 
--must be written on the data inside a table (Such as Employee or Student, etc.). Write at least 2 queries for each aggregate function listed 
--a. SUM() 
select sum(salary) from employ;
select sum(math + phy + che) from students;

--b. AVG() 
select avg(salary) from employ;
select avg(math) from students;

--c. MIN() 
select min(salary) from employ;
select min(math) from students;

--d. MAX() 
select max(salary) from employ;
select max(math) from students;

--e. COUNT() 
select count(*) from employ;
select count(roll_number) from students;

--11. Write the SQL queries using the following Clauses. The queries must be 
--written on the data inside a table (Such as Employee or Student, etc.). Write 
--at least 2 queries using each clause listed 
--a. WHERE 
select * from employ where salary > 50000;
select * from students where math > 80;

--b. ORDER BY 
select * from employ order by salary desc;
select * from students order by math asc;

--c. GROUP BY 
select dept, avg(salary) from employ group by dept;
select cs, count(*) from students group by cs;

--d. HAVING 
select dept, avg(salary) from employ group by dept having avg(salary) > 50000;
select cs, count() from students group by cs having count() > 2;

--12. Write the SQL queries for the following on a table 
--a. CREATE VIEW (An Updatable VIEW) 
create view emp_view as select emp_id, name, salary from employ;

--b. CREATE VIEW (A Non-Updatable VIEW) 
create view student_avg as select name, (math + phy + che)/3 as avg_marks from students;

--c. DROP A VIEW 
drop view emp_view;

--13. Write the SQL queries that illustrate the use of the following String Functions. 
--Write at least 2 queries for each function listed 
--a. CONCAT() 
select concat(name, ' works in ', dept) from employ;
select concat(name, ' scored ', math) from students;

--b. UPPER() 
select upper(name) from employ;
select upper(name) from students;

--c. LENGTH() 
select length(name) from employ;
select length(name) from students;

--d. LTRIM() 
select ltrim('   Hello') from dual;
select ltrim(name) from employ;

--e. REPLACE() 
select replace(name, 'a', 'A') from employ;
select replace(name, 'o', '0') from students;

--f. SUBSTR() 
select substr(name, 1, 3) from employ;
select substr(name, 2, 4) from students;

--14. Write the SQL queries that illustrate the use of the following String Functions. 
--Write at least 2 queries for each function listed 
--a. INITCAP() 
select initcap(name) from employ;
select initcap(name) from students;

--b. RTRIM() 
select rtrim('Hello   ') from dual;
select rtrim(name) from employ;

--c. REVERSE() 
select reverse(name) from employ;
select reverse(name) from students;

--d. INSTR() 
select instr(name, 'a') from employ;
select instr(name, 'e') from students;

--e. LPAD() 
select lpad(name, 10, '*') from employ;
select lpad(name, 12, '-') from students;

--f. LOWER() 
select lower(name) from employ;
select lower(name) from students;

--15. Write the SQL queries that illustrate the use of the following Numeric 
--Functions. Write at least 2 queries for each function listed 
--a. ABS() 
select abs(-10) from dual;
select abs(salary) from employ;

--b. CEIL() and FLOOR() 
select ceil(12.3) from dual;
select floor(12.7) from dual;

--c. MOD() 
select mod(10,3) from dual;
select mod(salary, 1000) from employ;

--d. POWER() 
select power(2,3) from dual;
select power(salary,2) from employ;

--e. ROUND() 
select round(12.345, 2) from dual;
select round(salary, -3) from employ;

--f. TRUNCATE() 
select trunc(12.567, 2) from dual;
select trunc(salary, -2) from employ;

--g. SQRT() 
select sqrt(25) from dual;
select sqrt(salary) from employ;

--16. Write the SQL queries that illustrate the use of the following Date Functions. 
--Write at least 3 queries for each function listed 
--a. EXTRACT() 
select extract(year from sysdate) from dual;
select extract(month from hire_date) from employ;

--b. ADD_MONTHS() 
select add_months(sysdate, 6) from dual;
select add_months(hire_date, 12) from employ;

--c. LAST_DAY() 
select last_day(sysdate) from dual;
select last_day(hire_date) from employ;

--17. Write the SQL queries that illustrate the use of the following Date Functions. 
--Write at least 3 queries for each function listed 
--a. MONTHS_BETWEEN() 
select months_between(sysdate, hire_date) from employ;
select months_between('2025-01-01', '2024-06-01') from dual;

--b. TO_CHAR() 
select to_char(sysdate, 'DD-MON-YYYY') from dual;
select to_char(hire_date, 'Month YYYY') from employ;

--c. NEXT_DAY() 
select next_day(sysdate, 'Monday') from dual;
select next_day(hire_date, 'Friday') from employ;


--18. Create a simple PL/SQL program which includes declaration section,
--executable section and exception –Handling section
DECLARE
    num NUMBER := 10;
    divisor NUMBER := &divisor;
    result NUMBER;
BEGIN
    result := num / divisor;
    DBMS_OUTPUT.PUT_LINE('Result: ' || result);
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Division by zero is not allowed.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
END;
/


CREATE TABLE students (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    math NUMBER,
    science NUMBER,
    english NUMBER
);
--19. Insert data into student table and use COMMIT, ROLLBACK and SAVEPOINT in PL/SQL block
BEGIN
    INSERT INTO students VALUES (11, 'Liam', 78, 85, 80);
    SAVEPOINT sp1;
    INSERT INTO students VALUES (12, 'Noah', 90, 88, 85);
    ROLLBACK TO sp1; --removes noah
    COMMIT;
END;
/
select * from students;




--20. Write PL/SQL programs to illustrate the use of 
--a. IF-ELSIF-ELSE 
--b. Simple CASE (Look ups) 
--c. Searched CASE (Using Conditions)
set SERVEROUTPUT on;

DECLARE
    sal int := 50000;
BEGIN
    IF sal > 60000 THEN
        DBMS_OUTPUT.PUT_LINE('High Salary');
    ELSIF sal BETWEEN 40000 AND 60000 THEN
        DBMS_OUTPUT.PUT_LINE('Medium Salary');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Low Salary');
    END IF;
END;
/

--b

--21. Write the following PL/SQL programs 
--a. A PL/SQL program to print all the numbers from A to B using simple 
--loop 
declare
    A int:= &A;
    B int := &B;
begin
   for i in A..B loop
         dbms_output.put_line('Number: '||i);
        END LOOP;
END;
/

--b. A PL/SQL program to print the factors of given number N using while 
--loop 

declare
  cnt int := 0;
  num int := 10;
  i int :=1;
begin 
    while i!=num+1 loop
      if mod(num, i) = 0 then cnt := cnt+1; 
      dbms_output.put_line(i || ' ');
      end if;
      i := i+1;
      end loop;
               dbms_output.put_line(cnt);

end;
/





--22. Write the following PL/SQL programs 
--a. A PL/SQL program to print the sum of first N natural numbers using 
--simple loop 
declare
   n int := &n;
   s int :=0;
begin
    for i in 1..n loop
    s := s+i;
    end loop;
    dbms_output.put_line(s);
end;
/
--b. A PL/SQL program to check whether given number is Prime or Not 
--using for loop 
declare 
    cnt int := 0;
    num int:= &num;
    i int := 1;
begin
    while i<= num loop
    if mod(num,i)=0 then
    cnt :=cnt + 1;
    end if;
    i := i+1;
    end loop;
    if cnt=2 then
    dbms_output.put_line('Primeeee ');
    else dbms_output.put_line('not ');
    end if;
    end;
    /
    

--23. Write two PL/SQL programs that use nested for loop 

DECLARE
    i NUMBER;
    j NUMBER;
BEGIN
    FOR i IN 1..3 LOOP
        FOR j IN 1..3 LOOP
            DBMS_OUTPUT.PUT_LINE(i || ' ' || j);
        END LOOP;
    END LOOP;
END;
/


--24. Write two PL/SQL programs with EXCEPTION section 

--1
DECLARE
    num NUMBER := 10;
    divisor NUMBER := 0;
    result NUMBER;
BEGIN
    result := 12 / 0;  -- ❌ This will cause a division by zero error
    DBMS_OUTPUT.PUT_LINE('Result: ' || result);
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Cannot divide by zero.');
END;
/


--2
DECLARE
    num NUMBER;
BEGIN
    num := TO_NUMBER('ABC');  -- ❌ Trying to convert a string to a number
    DBMS_OUTPUT.PUT_LINE('Number: ' || num);
EXCEPTION
    WHEN VALUE_ERROR THEN
        DBMS_OUTPUT.PUT_LINE('Error: Invalid number format.');
END;
/



--25. Define and call a PL/SQL stored FUNCTION that returns the Sum of factors of 
--a given number N 

-- Creating the function
-- Creating the function
-- Creating the function
CREATE OR REPLACE FUNCTION sum_factors(n NUMBER) RETURN NUMBER IS
    total NUMBER := 0;  -- 'sum' is a reserved keyword, so using 'total' instead
BEGIN
    FOR i IN 1 .. n LOOP
        IF MOD(n, i) = 0 THEN
            total := total + i;
        END IF;
    END LOOP;
    RETURN total;
END sum_factors;
/

-- Calling the function
DECLARE
    result NUMBER;
BEGIN
    result := sum_factors(10);  -- Calling function with input 10
    DBMS_OUTPUT.PUT_LINE('Sum of factors: ' || result);
END;
/


--26. Define and call a PL/SQL stored FUNCTION that takes date of birth and 
--returns the age 

CREATE OR REPLACE FUNCTION calculate_age(dob DATE) RETURN NUMBER IS
BEGIN
    RETURN TRUNC(MONTHS_BETWEEN(SYSDATE, dob) / 12);
END;
/

DECLARE
    age NUMBER;
BEGIN
    age := calculate_age(TO_DATE('2005-11-5', 'YYYY-MM-DD'));  -- Example DOB
    DBMS_OUTPUT.PUT_LINE('Age: ' || age);
END;
/






--27. Define and call a PL/SQL stored PROCEDURE that takes two numbers and 
--prints all the numbers in that range. Use EXEC command to call the 
--PROCEDURE. 


CREATE OR REPLACE PROCEDURE print_range(start_num NUMBER, end_num NUMBER) IS
BEGIN
    FOR i IN start_num .. end_num LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END print_range;
/

EXEC print_range(5, 10);








--28. Assume that you have an employee table. Define and call a PL/SQL stored 
--PROCEDURE that takes emp_id and new_salary and updates the salary of 
--specified employee to new_salary. Call the PROCEDURE using EXEC 
--command 

create or replace procedure emp_salchange(emp_id in int,new_salary in int)
is
begin 
    update employee
    set salary = new_salary
    where id = emp_id;
end;
/

exec emp_salchange(3,80000);
select * from employee;



--29. Write a PL/SQL stored PROCEDURE that illustrates the use of IN and OUT 
--parameters 

create or replace procedure sum_of_two(a in int, b in int, c out int)
is
begin
    c:=a+b;
end;
/

declare 
    c int;
begin
    sum_of_two(10,20,c);
    dbms_output.put_line('The sum of two numbers:'|| c);
end;
/


--30. Write a PL/SQL TRIGGER that fires BEFORE an INSERT / UPDATE operation on 
--a table
CREATE OR REPLACE TRIGGER sam_trigger
BEFORE UPDATE ON employee
FOR EACH ROW
BEGIN 
    DBMS_OUTPUT.PUT_LINE('trigger is fired ');
END;
/

set SERVEROUTPUT ON;

SELECT * FROM employee;
UPDATE employee set age=900 where id=7;