--Using Tables
--Employee table -->Entity type
--Strong entity type
CREATE TABLE employee(
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);

-- Weak Entitiy Type
CREATE TABLE dependent(
    --The set of attributes that are used to uniquely identify a weak entity set is called the Partial key.
    dep_id INT, -- Partial Key 
    name VARCHAR(50),
    relation VARCHAR(50),
    emp_id INT,-- To represent to which employee does the dependent belong
    -- Foreign Key
    FOREIGN KEY(emp_id) REFERENCES employee(emp_id), -- Partial Key
    -- Composite Primary Key
    --A composite key is formed from multiple columns.
    --It ensures uniqueness when the combined values of the columns are considered together
    PRIMARY KEY(emp_id,dep_id)
    --1 1 (Father)  
    --1 2 (Wife)
    --1 3 3rd dependent of 1st employee(Mother)
    --2 1 1st dependent of 2nd employee
    --4 2 2nd dependent of 4th employee
);

DROP TABLE employee;
INSERT INTO employee VALUES(1,'Alice','alice@gmail.com');
INSERT INTO employee VALUES(2,'Bob','bob@gmail.com');

INSERT INTO dependent(dep_id,emp_id,name,relation) VALUES(1,1,'david','Father');
INSERT INTO dependent(dep_id,emp_id,name,relation) VALUES(2,1,'mary','Mother');
INSERT INTO dependent(dep_id,emp_id,name,relation) VALUES(1,2,'mary','Mother');

SELECT * FROM employee;
SELECT * FROM dependent;