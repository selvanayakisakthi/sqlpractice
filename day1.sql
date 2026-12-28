create database solitonsql;
use solitonsql;
create table departments(
    dept_id int primary key,
    dept_name varchar(50)
);
insert into departments(dept_id,dept_name) values(1,'HR'),(2,'IT'),(3,'Sales'),(4,"Finance");
select * from departments;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    salary INT,
    manager_id INT,
    hire_date DATE
);

INSERT INTO employees VALUES
(1, 'Asha',  1,    40000, 5,    '2021-03-15'),
(2, 'Ravi',  2,    75000, NULL, '2019-07-01'),
(3, 'Meena', 2,    60000, 2,    '2022-01-10'),
(4, 'Karan', 3,    50000, 2,    '2020-11-25'),
(5, 'Divya', 1,    45000, 2,    '2023-02-05'),
(6, 'Arjun', NULL, 55000, 2,    '2022-06-20'),
(7, 'Nisha', 3,    50000, 4,    '2021-09-12'),
(8, 'Vijay', 2,    80000, 3,    '2023-08-01');

Q1 (Medium). For each department, show dept_name, employee count and average salary. Include only departments with more than 1 employee, highest average first.
select d.dept_name as dept_name, 
count(e.dept_id) as count_dept , 
avg(e.salary) as avg_salary from employees as e,
 departments as d where
e.dept_id = d.dept_id
 group by d.dept_name
  having count(e.emp_id)>1;


Q2 (Medium). Show every employee's name and dept_name, including employees with no department (show NULL).
 SELECT e.name AS employee_name, d.dept_name
    -> FROM employees AS e
    -> LEFT JOIN departments AS d
    -> ON e.dept_id = d.dept_id
    -> 
    -> UNION
    -> 
    -> SELECT e.name AS employee_name, d.dept_name
    -> FROM employees AS e
    -> RIGHT JOIN departments AS d
    -> ON e.dept_id = d.dept_id;


Q3 (Medium). Find the highest-paid employee in each department. Show dept_name, name, salary. (Hint: subquery with MAX per department, or a join on it.)
 SELECT d.dept_name, e.name, e.salary
    -> FROM employees AS e
    -> JOIN departments AS d
    -> ON e.dept_id = d.dept_id
    -> WHERE e.salary = (
    ->     SELECT MAX(e2.salary)
    ->     FROM employees AS e2
    ->     WHERE e2.dept_id = e.dept_id
    -> );
