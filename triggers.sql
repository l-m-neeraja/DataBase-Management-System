-- Triggers
-- Triggers in PL/SQL are stored procedures that are automatically fired upon some DML actions
-- UPDATE/INSERT/DELETE
-- Triggers are of two types
-- 1. Statement Level Trigger (Execute once per statement)
-- 2. Row Level Trigger (Execute once per a row)
-- Using Triggers we can,
-- 1. Automatically calculate some values based on others
-- 2. Used to do logging
-- 3. Used to validate the data before insertion
-- Triggerd can be fired in two ways
-- 1. Before the execution of DML command
-- 2. After the execution of DML command
-- Syntax of writing a trigger:
-- CREATE OR REPLACE TRIGGER trigger_name
-- [BEFORE | AFTER][INSERTE | DELETE | UPDATE]
-- ON table_name
-- [FOR EACH ROW] -> Optional , only use for row level triggers
-- DECLARE
     -- declare your variable
-- BEGIN
    -- write executable code
-- END;

-- Employee table
select * from employee;
-- Writing a trigger that prints 'Trigger is Fired'
-- Whenever  there is an update taking place on employee
update employee set age=30 where id=46;

-- Statement level trigger
create or replace trigger sample_trigger 
before update on employee
begin
    dbms_output.put_line('Trigger is fired');
end;
/
set serveroutput on;

select * from employee;

update employee set gender='Male' where id=3;

update employee set department='SW' where id=41;

select * from employee;

-- To fill date_of_joining
update employee set date_of_joining=
to_date('17-03-2024','dd-mm-yyyy') where date_of_joining is null;

select count(*) from employee where date_of_joining is null;

-- Triggers For each row(Row level Trigger)
create or replace trigger sample_trigger 
before update on employee
for each row
begin
    dbms_output.put_line('Trigger is fired');
end;
/

select count(*) from employee where department is null;

update employee set department='sw' where department is null;


--computing age from dob
-- before inseertingthe data
--into employee table
CREATE TABLE dummy_employee(
e_id INT PRIMARY KEY,
e_name VARCHAR(50),
e_salary INT,
dob DATE,
age INT
);
drop table dummy_employee;
SELECT * FROM dummy_employee;
-- using a trigger caompute age from the data of birth
CREATE OR REPLACE TRIGGER cal_emp_age
BEFORE INSERT On dummy_employee
FOR EACH ROW
BEGIN
    --pseduo record
    --:NEW
    --ARE present in FOR EACH ROW trigger
    :NEW.age:=FLOOR(MONTHS_BETWEEN(SYSDATE, :NEW.dob)/12);
END;
/
SELECT months_between(SYSDATE, to_date('20-03-2020','DD-MM-YYYY'))FROM dual;
INSERT INTO dummy_employee (e_id,e_name,e_salary,dob) VALUES (1,'Alice',50000,TO_DATE('12-08-1998','DD-MM-YYYY'));
INSERT INTO dummy_employee (e_id,e_name,e_salary,dob) VALUES (2,'BOb',54000,TO_DATE('27-06-1996','DD-MM-YYYY'));

-- Task
CREATE TABLE student1(
    s_id INT PRIMARY KEY,
    s_name VARCHAR(50),
    branch VARCHAR(50),
    fees INT,
    ss_fees INT
);

CREATE OR REPLACE TRIGGER cal_fees
BEFORE INSERT ON student1
FOR EACH ROW
BEGIN
    :NEW.ss_fees := :NEW.fees*0.1;
END;
/

INSERT INTO student1 (s_id,s_name,branch,fees) VALUES (1,'Alice','AIML',60000);
INSERT INTO student1 (s_id,s_name,branch,fees) VALUES (2,'BOB','CSE',75000);
INSERT INTO student1 (s_id,s_name,branch,fees) VALUES (3,'Charlie','ECE',54000);

SELECT * FROM student1;

--2. Used to do logging (Data Analytics)
-- Maintain employee salary log
-- Keep the track of changes whenever the emoloyee salary is updated in employee table
create table salary_log_table(
    emp_id int,
    old_sal int,
    new_sal int,
    updated_on date default sysdate
);
set serveroutput on;

-- Trigger that inserts a new row
-- salary_log_table whenever there is a update opeartion takes place on employee table
create or replace trigger emp_sal_change
after update on employee
for each row
begin
    -- Pseudo record
    --:NEW , :OLD
    insert into salary_log_table(emp_id,old_sal,new_sal)
    values(:NEW.id,:OLD.salary,:NEW.salary);
end;
/

-- Trigger working testing
select * from employee;
update employee set salary=100000 where id=46;
select * from employee where id=46;
select * from salary_log_table;