--Procedures in PL/SQL
--Procedures doesn't return a value
--Procedures are mainly intented for doing DML (UPDATE / DELETE / INSERT)
--in a block of reusable code
--Procdures cannot be called directly from a SELECT statement
--A procedure can be called in two ways
--1. Using a command called EXEC
--2. Using PL/SQL block

--SYNTAX
--CREATE OR REPLACE PROCEDURE procedure_name(parameters) IS/AS
--use this part in declaration of variables
--BEGIN
    --executable code
--END
set serveroutput on;
CREATE OR REPLACE PROCEDURE say_hello is
BEGIN
    DBMS_OUTPUT.PUT_LINE('HEY ALLLLL');
END;
/
--Using EXEC
EXEC say_hello();
--Using PL/SQL block
BEGIN
    say_hello();
END;
/
--Procedure that prints numbers from 1 to N, whenever called
CREATE OR REPLACE PROCEDURE print_nums(n int) is
begin
    for i in 1..n loop
        dbms_output.put_line(i);
    end loop;
end;
/

EXEC print_nums(8);

--Procedure to update salary
CREATE OR REPLACE PROCEDURE upd_sal(
emp_id int, new_sal int) is
begin
    update employee set salary = new_sal where id = emp_id;
end;
/

select * from employee;

EXEC upd_sal(9,100000);

select * from employee;

--