CREATE TABLE STUDENT (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    major VARCHAR(50),
    gpa NUMBER(3,2)
);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (1, 'Alice', 'Johnson', 'AIML', 8.5);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (2, 'Bob', 'Smith', 'CSE', 7.9);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (3, 'Carol', 'Williams', 'IT', 8.2);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (4, 'David', 'Brown', 'ECE', 7.5);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (5, 'Eva', 'Taylor', 'AIML', 9.1);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (6, 'Frank', 'Davis', 'IT', 8.9);
INSERT INTO STUDENT (student_id, first_name, last_name, major, gpa) VALUES (7, 'Grace', 'Martin', 'CSE', 8.6);

drop table student;
SELECT first_name, last_name
FROM STUDENT
WHERE major IN ('AIML', 'IT');
SELECT first_name, last_name, gpa, major
FROM STUDENT
WHERE gpa > ANY (
    SELECT gpa
    FROM STUDENT
    WHERE major = 'AIML'
);
SELECT s1.first_name, s1.last_name
FROM STUDENT s1
WHERE EXISTS (
    SELECT 1
    FROM STUDENT s2
    WHERE s1.major = s2.major
    AND s1.student_id <> s2.student_id
);
