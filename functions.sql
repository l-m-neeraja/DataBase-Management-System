--Built-in Functions in sql

--Built in functions in SQL
-- Table dual SQL
-- Dua-> Singlr row,single column table (dummy table)
-- SQL is a declarative Languages
SELECT 10+20 from dual;
SELECT 10+20 AS SUM from dual;
SELECT * FROM dual;
-- one column more rows
SELECT
    10+20 AS sum,
    10*20 AS product,
    10 - 20 AS difference
FROM dual;
-- Character/ String Functions
-- UPPER(string): Converts all of its alphabets to uppercase
SELECT UPPER('technical hub') AS upper_case_string FROM dual;

-- LOWER(string): Converts all of its alphabets to lowercase
SELECT LOWER('technical hub') AS lower_case_string FROM dual;

--INITCAP(string): title() function in python
-- Converts the first letter of each word into uppercase
SELECT INITCAP('technical hub') FROM dual;

--LENGTH(string): Number of characters in that string
SELECT LENGTH('technical hub') FROM dual;

-- SUBSTRING(string.strat_pos,no_of_chars)
--Used to bring a substring from a original string
-- No indexes for strings
SELECT SUBSTR('technical hub',4) AS sub_string FROM dual;
SELECT SUBSTR('technical hub',-5) AS sub_string FROM dual;
SELECT SUBSTR('technical hub',4,3) AS sub_string FROM dual;
SELECT SUBSTR('technical hub',-5,2) AS sub_string FROM dual;


--Concatenation opeartor in SQL(||)
SELECT 'i' || 'love' || 'sql' AS concatenated_string FROM dual;

--find out the concatenation of first and last character from string technical hub
select substr('technical hub', 1, 1) || substr('technical hub', -1, 1)  as concatenated_string from dual;


--drop table student;
CREATE TABLE student(
     id INT PRIMARY KEY,
     name VARCHAR(50) NOT NULL
);
INSERT INTO student VALUES(1,'Alice');
INSERT INTO student VALUES(2,'Bob');
INSERT INTO student VALUES(3,'Charlie');
INSERT INTO student VALUES(4,'Diana');
INSERT INTO student VALUES(5,'Frank');

select name, length(name) from student;
select name, substr(name,1,1) || substr(name,-1) as sub_string from student;


--replace (string, sub_string,new_string)
--replaces every occurance of substring with new string
select replace('10-20-35','-',':') as time from dual;

--INSTR(string, sub_string, start_pos,occurance_no)
--used to fund the nth occurance of sub_string in a given string
--returns the first position of the substring found in nth occurence

select INSTR ('Oracle sql', 'sql' ) from dual;
select INSTR ('Oracle sql is an sql sservice from oracle', 'sql',9) from dual; --starts searching from 9th position
select INSTR ('Oracle sql is an sql', 'sql',1,2) from dual; --staring from frst position find out 2nd occuracne of sql

--Trim(character from string)
--trim the leading and trailing character appearances from the string

select TRIM('' from '*SQL' ) as trimmed_string from dual;

select TRIM(' ' from '   SQL          ' ) as trimmed_string from dual;
select length(TRIM('' from '*SQL' )) as trimmed_string_length from dual;

--LPAD (string, no_of_chars, pad_char)
--used to left pad the string into specified number of characters with the given pad character
select lpad('sql', 10, '*') as padded_string from dual;
select lpad('sql', 2, '*') as padded_string from dual;
select lpad('sql', 10, 'xyz') as padded_string from dual;

--Numeric Functions in sql
--ABS(), CEIL(), FLOOR(), ROUND(), TRUNC(), MOD(), SQRT(), POWER()

--ABS(number) : returns the absolute value of a given number
select abs(147), abs(-145), ABS(77.7), ABS(-77.7) FROM dual;


--ceil(number) : returns the smallest integer >= the given number
select ceil(47.100) ,ceil(-49.8) , ceil (45.00) from dual;

--floor(number) : returns the largest integer <= the given number
select floor(47.100) ,floor(-49.8) , floor (45.00) from dual;

--ROUND(number,decimal_places):Returns the result rounded to specified number of decimal_places
--TRUNC(number,decimal_places):Returns the result truncated to specified number of decimal_places
SELECT ROUND(123.4567,2) rounded_value,
       TRUNC(123.4567,2) trunc_value FROM dual;

--MOD(number,divisor):Returns the remainder you get,when you divide number with given divisor
--SQRT(number): Return the square root of a given number
--POWER(base,exponent):Returns the value obtained by base raised to the power of exponent
SELECT MOD(10,2),MOD(100,51),MOD(9,2) FROM dual;
SELECT SQRT(25),SQRT(130),SQRT(99) FROM dual;
SELECT POWER(2,3),POWER(100,0.5),POWER(2.5,3.5) FROM dual;

--Date and time 
-- SYSDATE-> Used to give current date and time
-- Sysdate representation will be dependent on current
-- nls_date_format set in the session
SELECT SYSDATE FROM dual;
--To check current nls_date_format
SELECT value FROM nls_session_parameters WHERE parameter='NLS_DATE_FORMAT';
--1.Change NLS_DATE_FORMAT such that it will show time also
-- 2. Use a function called TO_CHAR(date,'format') that converts date into any format you want and return a string representations
SELECT TO_CHAR(SYSDATE,'DD-MM-YYYY Day HH:MI:SS AM') FROM dual;
-- IST --> +5:30 TO GMT(Greenwich Mean Time) (in livesql)
-- US --> GMT - 8:00
select to_char(DATE '2006-05-25','Day') from dual;
SELECT TO_CHAR(SYSDATE,'YYYY') FROM dual;
SELECT TO_CHAR(SYSDATE,'MM') FROM dual;
SELECT TO_CHAR(SYSDATE,'MON') FROM dual;
SELECT TO_CHAR(SYSDATE,'MONTH') FROM dual;

drop table student;
CREATE TABLE student(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
DROP TABLE course;
CREATE TABLE course(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price INT NOT NULL
);
INSERT INTO STUDENT VALUES(1,'Alice');
INSERT INTO STUDENT VALUES(2,'Bob');
INSERT INTO course VALUES(101,'C Lang',6000);
INSERT INTO course VALUES(102,'Python',7000);
INSERT INTO course VALUES(103,'Java',8000);
-- enrollments table
CREATE TABLE enrolments(
    id INT PRIMARY KEY,
    stu_id INT REFERENCES student(id),
    course_id INT REFERENCES course(id),
    enrolment_date DATE
);
INSERT INTO enrolments VALUES(457,1,102,SYSDATE);
INSERT INTO enrolments VALUES(458,2,101,SYSDATE);
SELECT * FROM enrolments;                       
SELECT id,stu_id,course_id,TO_CHAR(enrolment_date,'DD-MM-YYYY HH:MI:SS') FROM enrolments;
drop table enrolments;
select s.name, c.name, c.price, to_char(e.enrolment_date, 'DD-MM-YYYY HH:MI:SS') as d_t
FROM
enrolments e
JOIN student s
ON e.stu_id = s.id
JOIN
course c ON e.course_id = c.id;

--SYSTIMESTAMP
--Date, Month, Year, Hours, Minutes, Seconds, Milliseconds, Timezone
--SYSTIMESTAMP can be viewed any TIME ZONE of our choice
select systimestamp from dual;

--ADD_MONTHS(date, no_of_months)
--Add specific number of months to a given date

select ADD_MONTHS(DATE '2020-07-14', 10) from dual;
select add_months(sysdate,11) from dual;

--MONTHS_BETWEEN()
--gives how many months are there in between two dates

select MONTHS_BETWEEN(DATE '2025-02-07', DATE '2023-02-07') as t_t
from dual;

select (MONTHS_BETWEEN(DATE '2025-07-07', DATE '2023-02-07'))/12 as t_t
from dual;

--NEXT_DAY()
--NEXT_DAY(date,'day_name')
--NEXT_DAY(SYSDATE,'SUNDAY')
SELECT NEXT_DAY(SYSDATE,'SUNDAY') FROM dual;
SELECT NEXT_DAY(DATE '1996-11-14','MONDAY') FROM dual;

--LAST_DAY()
-- LAST_DAY(date)
SELECT LAST_DAY(SYSDATE) FROM dual;
SELECT LAST_DAY(DATE '2024-02-07') FROM dual;

--SYSTIMESTAMP
SELECT SYSTIMESTAMP FROM dual;
--SYSTIMESTAMP at a specific time zone
SELECT SYSTIMESTAMP AT TIME ZONE 'Asia/Kolkata' FROM dual;
SELECT SYSTIMESTAMP AT TIME ZONE '+05:30' FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP,'HH') AS hours FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30','HH') AS hours FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30','MI') AS hours FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30','SS') AS hours FROM dual;
SELECT TO_CHAR(SYSTIMESTAMP AT TIME ZONE '+5:30','TZR') AS hours FROM dual; -- to get only time zone

SELECT SYSTIMESTAMP AT TIME ZONE 'US/Pacific' FROM dual;
SELECT SYSTIMESTAMP AT TIME ZONE '-08:00' FROM dual;