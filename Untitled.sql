--create table student(
--    id INT GENERATED AS IDENTITY PRIMARY KEY,
--    name VARCHAR(50) NOT NULL
--    );
--INSERT INTO student(name) VALUES('Alice');
--INSERT INTO student(name) VALUES('Bob');
--drop table student;
create table employe(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    joining_date DATE
    );

SELECT value
FROM nls_session_parameters
WHERE parameter = 'NLS_DATE_FORMAT';

INSERT INTO employee
VALUES(1,'Alice',50000,'02-01-25');
--Changing current NLS_DATE_FORMAT
ALTER SESSION SET NLS_DATE_FORMAT = 'DD/MM/RR';
INSERT INTO employe VALUES(2,'Bob',60000,'12/12/12');
select * from employe where salary=60000;
drop table employe;