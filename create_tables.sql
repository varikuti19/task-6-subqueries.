-- create_tables.sql
-- Employees and Departments schema + sample data for Task 6 (Subqueries)

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT
);

CREATE TABLE Employees (
    emp_id INTEGER PRIMARY KEY,
    name TEXT,
    salary REAL,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Departments
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Sales');

-- Employees (note: one employee has NULL dept_id to test EXISTS/IN behavior)
INSERT INTO Employees (emp_id, name, salary, dept_id) VALUES
(1, 'Asha', 50000, 2),
(2, 'Ravi', 70000, 2),
(3, 'Neha', 45000, 1),
(4, 'Karan', 60000, 3),
(5, 'Meera', 55000, NULL),
(6, 'Deepak', 72000, 2),
(7, 'Lina', 38000, 1);