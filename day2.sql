same employee and deparment table

employee table
+--------+-------+---------+--------+------------+------------+
| emp_id | name  | dept_id | salary | manager_id | hire_date  |
+--------+-------+---------+--------+------------+------------+
|      1 | Asha  |       1 |  40000 |          5 | 2021-03-15 |
|      2 | Ravi  |       2 |  75000 |       NULL | 2019-07-01 |
|      3 | Meena |       2 |  60000 |          2 | 2022-01-10 |
|      4 | Karan |       3 |  50000 |          2 | 2020-11-25 |
|      5 | Divya |       1 |  45000 |          2 | 2023-02-05 |
|      6 | Arjun |    NULL |  55000 |          2 | 2022-06-20 |
|      7 | Nisha |       3 |  50000 |          4 | 2021-09-12 |
|      8 | Vijay |       2 |  80000 |          3 | 2023-08-01 |
+--------+-------+---------+--------+------------+------------+

deparment table

+---------+-----------+
| dept_id | dept_name |
+---------+-----------+
|       1 | HR        |
|       2 | IT        |
|       3 | Sales     |
|       4 | Finance   |
+---------+-----------+


Q1 (Easy-Medium). Show employees who earn more than the average salary of the whole company. Show name and salary.
 select name,salary from employees where salary > (select avg(salary) from employees);

| name  | salary |
+-------+--------+
| Ravi  |  75000 |
| Meena |  60000 |
| Vijay |  80000 |
+-------+--------+


Q2 (Medium). Show how many employees were hired in each year (hire_year, emp_count). Hint: YEAR(hire_date).

 select year(hire_date) as hire_year , count(emp_id) from employees group by hire_year order by hire_year;
+-----------+---------------+
| hire_year | count(emp_id) |
+-----------+---------------+
|      2019 |             1 |
|      2020 |             1 |
|      2021 |             2 |
|      2022 |             2 |
|      2023 |             2 |
+-----------+---------------+


Q3 (Medium). Find the departments that have no employees. Use a join, not NOT IN.

MariaDB [solitonsql]> select d.dept_name as no_emp_dept from departments as d left join employees as e on e.dept_id = d.dept_id where e.dept_id is NULL;
+-------------+
| no_emp_dept |
+-------------+
| Finance     |
+-------------+

Q4. (Medium-Hard). Find employees who earn more than their own manager. Show employee name, employee salary, manager name, manager salary. (Carried over from Set 3: self join with e.manager_id = m.emp_id.)

MariaDB [solitonsql]> select e.name as emp_name,e.salary as emp_salary , m.name as managaer_name ,m.salary as manager_salary  from  employees as e join employees as m on e.emp_id = m.manager
_id where e.salary > m.salary;
+----------+------------+---------------+----------------+
| emp_name | emp_salary | managaer_name | manager_salary |
+----------+------------+---------------+----------------+
| Divya    |      45000 | Asha          |          40000 |
| Ravi     |      75000 | Meena         |          60000 |
| Ravi     |      75000 | Karan         |          50000 |
| Ravi     |      75000 | Divya         |          45000 |
| Ravi     |      75000 | Arjun         |          55000 |
+----------+------------+---------------+----------------+
5 rows in set (0.001 sec)


Q5.(Hard). Using DENSE_RANK(), show the top 2 highest-paid employees in each department. Show dept_name, name, salary. (Hint: rank in a subquery or CTE, then filter rnk <= 2 outside.)


MariaDB [solitonsql]> select d.dept_name, e.name,e.salary, dense_rank() over (partition by d.dept_id order by e.salary desc) as rank from employees as e join department as d on d.dept_id = e.dept_id where d.dept_id = e.dept_id;
+-----------+-------+--------+------+
| dept_name | name  | salary | rank |
+-----------+-------+--------+------+
| HR        | Divya |  45000 |    1 |
| HR        | Asha  |  40000 |    2 |
| IT        | Vijay |  80000 |    1 |
| IT        | Ravi  |  75000 |    2 |
| IT        | Meena |  60000 |    3 |
| Sales     | Karan |  50000 |    1 |
| Sales     | Nisha |  50000 |    1 |
+-----------+-------+--------+------+

(or)

MariaDB [solitonsql]> WITH RankedSalaries AS (
    ->     SELECT 
    ->         d.dept_name, 
    ->         e.name, 
    ->         e.salary, 
    ->         DENSE_RANK() OVER (PARTITION BY d.dept_id ORDER BY e.salary DESC) AS salary_rank
    ->     FROM employees AS e
    ->     JOIN department AS d ON d.dept_id = e.dept_id
    -> )
    -> SELECT dept_name, name, salary
    -> FROM RankedSalaries
    -> WHERE salary_rank = 2;
    
+-----------+------+--------+
| dept_name | name | salary |
+-----------+------+--------+
| HR        | Asha |  40000 |
| IT        | Ravi |  75000 |
+-----------+------+--------+
