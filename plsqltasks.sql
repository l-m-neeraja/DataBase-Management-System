--1
CREATE or replace FUNCTION sq(a int) 
RETURN INT IS
squ INT;
BEGIN
    squ := a*a ;
    RETURN squ;
end;
/

select sq(10) from dual;

--2 
create or replace Function factori(a int,b int)
return boolean is 
begin 
 if mod(b,a)=0 then return TRUE;
 else return FALSE;
 end if;
 end;
/
set serveroutput on;
begin
if factori(2,4)=TRUE then dbms_output.put_line('yes');
else dbms_output.put_line('no');
end if;
end;
/
--3
CREATE OR REPLACE FUNCTION max_three(a INT,b INT,c INT)
RETURN INT IS 
max_ INT;
BEGIN
    IF a>b and a>c THEN max_:=a;
    ELSIF b>a and b>c THEN max_:=b;
    ELSE max_:=c;
    END IF;
    RETURN max_ ;
END;
/

SELECT max_three(10,20,30) FROM dual;

--4
CREATE OR REPLACE FUNCTION fun(a varchar,b varchar)
RETURN varchar IS 
res varchar(50);
BEGIN
    IF b='Male' tHEN res:= a||'(M)';
    ELSE res:= a||'(F)';
    END IF;
    RETURN res;
END;
/
select fun('Alice','Female') from dual;

--5
CREATE OR REPLACE FUNCTION fun2(a varchar)
RETURN varchar IS 
res varchar(50);
BEGIN
    res:= substr(a,1,1)||substr(a,length(a),1);
    RETURN res;
END;
/
select fun2('Alice') from dual;

--6
CREATE OR REPLACE FUNCTION fun3(dob DATE)
RETURN int IS 
res int;
BEGIN
    res:= extract(year from sysdate)-extract(year from dob);
    RETURN res;
END;
/
select fun3('25-05-06') from dual;

--7
CREATE OR REPLACE FUNCTION fun4(doj DATE)
RETURN int IS 
res int;
BEGIN
    res:= extract(year from sysdate)-extract(year from doj);
    RETURN res;
END;
/
select fun4('31-05-02') from dual;

--8
CREATE OR REPLACE FUNCTION salary_class(salary INT)
RETURN VARCHAR IS
    sc VARCHAR(20);
BEGIN
    IF(salary > 80000) THEN sc := 'High Paid';
    ELSIF(salary < 50000) THEN sc := 'Low Paid';
    ELSE sc := 'Medium Paid';
    END IF;
    RETURN sc;
END;
/

SELECT id, name, salary, salary_class(salary) as Salary_class  FROM employee;


-- Task 9
CREATE OR REPLACE FUNCTION age_category(age INT)
RETURN VARCHAR IS
    ac VARCHAR(20);
BEGIN
    IF(age > 50) THEN ac := 'Old';
    ELSIF(age > 19) THEN ac := 'Adult';
    ELSIF(age > 12) THEN ac := 'Teen';
    ELSE ac := 'Child';
    END IF;
    RETURN ac;
END;
/

select id, name, age, age_category(age) as age_category from users;

-- Task 10
CREATE OR REPLACE FUNCTION get_bonus(dept VARCHAR, salary INT)
RETURN INT IS
    bonus INT;
BEGIN
    IF(dept = 'HR') THEN bonus := salary * 0.12;
    ELSIF(dept = 'Operations') THEN bonus := salary * 0.1;
    ELSIF(dept = 'SW') THEN bonus := salary * 0.15;
    ELSIF(dept = 'Testing') THEN bonus := salary * 0.08;
    ELSE bonus := salary * 0.05;
    END IF;
    RETURN bonus;
END;
/

select get_bonus('HR', 50000) from dual;
select id, name, salary, department, get_bonus(department, salary) as bonus from employee;

