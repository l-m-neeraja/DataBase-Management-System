--Scalar Subqueries
-- Writing a query inside another query
-- Return single row single column as result
-- Q. Find out all the employees from your table who are earning more than the average salary of all the employees
-- Q. Find out the second hoghest salary (distinct) from your table

select avg(salary) from employee;

