create table trainers(
    id int primary key,
    name varchar(20),
    salary int,
    email varchar(30)
);
INSERT INTO trainers(id,name,salary,email) values(1,'pavan',50000,'pavan@thub.com');
INSERT INTO trainers(id,name,salary,email) values(2,'ashok',50000,'ashok@thub.com');

--create table courses(
--    id INT,
--    name VARCHAR(30),
--    trainer_id INT REFERENCES trainers(id)
--);
create table courses(
    id INT,
    name VARCHAR(30),
    trainer_id INT,
    FOREIGN KEY(trainer_id) REFERENCES trainers(id)
    );

INSERT INTO courses(id,name,trainer_id) values(123,'java',2);
INSERT INTO courses(id,name,trainer_id) values(234,'DSA',1);
drop table courses;
drop table trainers;