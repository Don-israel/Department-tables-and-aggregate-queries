-- Create the DEPARTMENT table if it does not exist
CREATE TABLE IF NOT EXISTS DEPARTMENT (
  EMPLOYEE_ID TEXT,
  NAME TEXT,
  DEPARTMENT_ID TEXT,
  MANAGER_ID TEXT,
  SALARY REAL
);

-- Insert sample data into the DEPARTMENT table
INSERT INTO DEPARTMENT (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES
('101', 'STEVEN KING', '90', '100', 24000),
('102', 'NEENA KOCHHAR', '90', '100', 17000),
('103', 'LEX DE HAAN', '90', '100', 17000),
('104', 'ALEX HUNOLD', '60', '103', 9000),
('105', 'DAVID AUSTIN', '60', '103', 4800),
('106', 'VALLI PATOL', '60', '103', 4800),
('107', 'DIANA LORENTZ', '60', '103', 4200),
('108', 'DAVID AUSTIN', '50', '101', 4800);

-- Query to count the number of employees in each department
SELECT department_id AS "Department Code",
       COUNT(*) AS "No of Employees"
FROM DEPARTMENT
GROUP BY department_id;

-- Query to sum the salary in each department
SELECT department_id, SUM(salary)
FROM DEPARTMENT
GROUP BY department_id;


-- Query to count the number of employees and sum the salary in each department
SELECT department_id AS "Department Code",
COUNT(*) AS "No. of Employees",
SUM(salary) AS "Total Salary"
FROM DEPARTMENT
GROUP BY department_id;

-- Query to sum the salary of employees with a specific manager
SELECT department_id AS "Department Code",
SUM(salary) AS "Total Salary"
FROM DEPARTMENT
WHERE MANAGER_ID = 103
GROUP BY department_id;

-- Query to find departments with more than 2 employees
SELECT department_id, COUNT(*) AS "No. of Employees"
FROM DEPARTMENT
GROUP BY department_id
HAVING COUNT(*) > 2;

