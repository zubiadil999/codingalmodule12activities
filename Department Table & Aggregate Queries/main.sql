CREATE TABLE Department (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    department TEXT,
    salary REAL
);

INSERT INTO Department (emp_name, department, salary)
VALUES
('Amit', 'IT', 60000),
('Neha', 'HR', 45000),
('Rohan', 'IT', 70000),
('Priya', 'Finance', 50000),
('Karan', 'HR', 48000);

SELECT department, AVG(salary) AS avg_salary
FROM Department
GROUP BY department;

SELECT department, SUM(salary) AS total_salary
FROM Department
GROUP BY department;

SELECT department, AVG(salary) AS avg_salary
FROM Department
GROUP BY department
HAVING AVG(salary) > 50000;


SELECT department, AVG(salary) AS avg_salary
FROM Department
GROUP BY department
ORDER BY avg_salary DESC;