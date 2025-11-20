create table student(
    s_id int PRIMARY KEY,
    s_name varchar(50),
    s_age int
);
CREATE table course(
    c_id int PRIMARY KEY,
    c_name VARCHAR(50)
);
INSERT into student values(1,'Alice',19);
INSERT into STUDENT values(2,'Bob',21);
INSERT into STUDENT values(3,'Charlie',20);
select * from course;
drop table course;
insert into course values(101,'C');
insert into course values(102,'Java');
insert into course values(103,'Python');

create table enrolments(
    s_id int REFERENCES student(s_id),
    c_id int REFERENCES course(c_id),
    enrol_date date DEFAULT sysdate,
    grade char(1),
    price Int,
    PRIMARY KEY(s_id, c_id) --composite primary key
);

insert into enrolments(S_ID,C_ID,grade,price)
values(1,101,'A',5000);
insert into enrolments(S_ID,C_ID,grade,price)
values(2,103,'B',6000);
insert into enrolments(S_ID,C_ID,grade,price)
values(3,101,'C',5000);
insert into enrolments(S_ID,C_ID,grade,price)
values(1,102,'D',7000);
select * from ENROLMENTS;

--trying to normalize the enrolments table (into 2 NF)
--move the price column into course table
--with data
--Step-1: Add price column in the course table(ALTER+ADD) 
select * from course;
alter table course add price int;
-- Step-2: Bringing exact relevant price from enrolments to course table
select distinct c_id,price from enrolments;
update course c
set price=(select price from(
    select distinct c_id,price from enrolments) 
    where c.c_id=c_id);
select * from course;
-- Step - 3: Remove price column from enrolments
alter table enrolments drop column price;
select * from enrolments;
select * from course;









































































