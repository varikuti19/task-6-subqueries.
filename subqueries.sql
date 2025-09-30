-- subqueries.sql
-- Examples of scalar, correlated, nested subqueries, EXISTS, IN, and derived tables

-- 1) Scalar subquery in WHERE: employees earning above the company average
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- 2) Correlated subquery: highest paid employee in each department
SELECT e.emp_id, e.name, e.salary, e.dept_id
FROM Employees e
WHERE e.salary = (
    SELECT MAX(salary) FROM Employees WHERE dept_id = e.dept_id
) AND e.dept_id IS NOT NULL;

-- 3) Subquery in FROM (derived table): average salary per department joined with Departments
SELECT d.dept_name, dt.avg_salary
FROM Departments d
JOIN (
    SELECT dept_id, ROUND(AVG(salary),2) AS avg_salary
    FROM Employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) dt ON d.dept_id = dt.dept_id;

-- 4) EXISTS: employees who have a department record (dept_id matches Departments)
SELECT name
FROM Employees e
WHERE EXISTS (SELECT 1 FROM Departments d WHERE d.dept_id = e.dept_id);

-- 5) IN: employees working in HR or Sales (using subquery in IN)
SELECT name, salary
FROM Employees
WHERE dept_id IN (SELECT dept_id FROM Departments WHERE dept_name IN ('HR','Sales'));

-- 6) Scalar subquery in SELECT: lookup dept_name per employee (returns NULL if no dept)
SELECT name, salary,
       (SELECT dept_name FROM Departments d WHERE d.dept_id = e.dept_id) AS dept_name
FROM Employees e;

-- 7) Correlated subquery with COUNT: departments having more than 1 employee
SELECT dept_name
FROM Departments d
WHERE (
    SELECT COUNT(*) FROM Employees e WHERE e.dept_id = d.dept_id
) > 1;

-- 8) Using EXISTS to find employees without a department (negated)
SELECT name
FROM Employees e
WHERE NOT EXISTS (SELECT 1 FROM Departments d WHERE d.dept_id = e.dept_id);

-- 9) Subquery with multiple columns (IN with tuple is not supported in SQLite,
--    so use a JOIN or concatenation as alternative). Example uses JOIN instead:
SELECT e.name, d.dept_name
FROM Employees e
LEFT JOIN Departments d ON e.dept_id = d.dept_id;

-- 10) Derived table + filter: departments where avg salary > overall average
SELECT dt.dept_id, dt.avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM Employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) dt
WHERE dt.avg_salary > (SELECT AVG(salary) FROM Employees WHERE dept_id IS NOT NULL);