-- =========================================
-- BASIC DATA EXPLORATION
-- =========================================

-- Task 1: Retrieve all employees from the system.
SELECT * FROM Employees;

-- Task 2: Display first name, last name and salary of all employees.
SELECT firstName, lastName, salary FROM Employees;

-- Task 3: Retrieve all unique department names.
SELECT DISTINCT departmentName FROM Departments;

-- Task 4: Get a list of all clients.
SELECT clientName FROM Clients;

-- Task 5: Retrieve all project names.
SELECT projectName FROM Projects;

-- Task 6: Get all bug titles from the system.
SELECT title FROM Bugs;


-- =========================================
-- FILTERING DATA (WHERE, IN, BETWEEN, LIKE)
-- =========================================

-- Task 7: Find employees with salary greater than 2500.
SELECT firstName, lastName, salary 
FROM Employees
WHERE salary > 2500;

-- Task 8: Find employees aged between 25 and 30.
SELECT firstName, lastName, age 
FROM Employees
WHERE age BETWEEN 25 AND 30;

-- Task 9: Retrieve all critical bugs.
SELECT * FROM Bugs
WHERE severity = 'Critical';

-- Task 10: Get clients from USA, UK, or Germany.
SELECT clientName, country 
FROM Clients
WHERE country IN ('USA', 'UK', 'Germany');

-- Task 11: Find employees whose email contains 'test'.
SELECT firstName, lastName, email 
FROM Employees
WHERE email LIKE '%test%';

-- Task 12: Find all high severity bugs that are currently open.
SELECT title, severity, bugStatus 
FROM Bugs
WHERE severity = 'High' AND bugStatus = 'Open';


-- =========================================
-- STRING MANIPULATION AND FORMATTING
-- =========================================

-- Task 13: Display employee salary with label formatting.
SELECT firstName, salary AS 'Employee Salary' 
FROM Employees;

-- Task 14: Display full name of employees using concatenation.
SELECT CONCAT(firstName, ' ', lastName) AS fullName
FROM Employees;


-- =========================================
-- SORTING AND LIMITING RESULTS
-- =========================================

-- Task 15: Get top 5 highest paid employees.
SELECT firstName, lastName, salary 
FROM Employees
ORDER BY salary DESC
LIMIT 5;

-- Task 16: Get top 3 most expensive projects by budget.
SELECT projectName, budget 
FROM Projects
ORDER BY budget DESC
LIMIT 3;

-- Task 17: Sort bugs by severity priority (Critical → Low).
SELECT title, severity 
FROM Bugs
ORDER BY
CASE severity
    WHEN 'Critical' THEN 1
    WHEN 'High' THEN 2
    WHEN 'Medium' THEN 3
    WHEN 'Low' THEN 4
END;


-- =========================================
-- AGGREGATION FUNCTIONS
-- =========================================

-- Task 18: Count total number of employees.
SELECT COUNT(employeeID) AS 'Total employee amount' 
FROM Employees;

-- Task 19: Count total number of bugs.
SELECT COUNT(title) AS 'Total bugs amount' 
FROM Bugs;

-- Task 20: Find minimum salary among employees.
SELECT MIN(salary) AS 'Min salary' 
FROM Employees;

-- Task 21: Find maximum salary among employees.
SELECT MAX(salary) AS 'Max salary' 
FROM Employees;

-- Task 22: Calculate average employee salary.
SELECT AVG(salary) AS 'Avg salary' 
FROM Employees;

-- Task 23: Calculate total budget of all projects.
SELECT SUM(budget) AS 'Sum budget' 
FROM Projects;


-- =========================================
-- GROUP BY AND HAVING
-- =========================================

-- Task 24: Count number of bugs per project.
SELECT projectID, COUNT(bugID) AS 'Total amount of bugs'
FROM Bugs
GROUP BY projectID;

-- Task 25: Count number of employees per department.
SELECT departmentID, COUNT(employeeID) AS 'Total employee amount'
FROM Employees
GROUP BY departmentID;

-- Task 26: Show departments with more than 3 employees.
SELECT departmentID, COUNT(employeeID) AS 'Employee in department'
FROM Employees
GROUP BY departmentID
HAVING COUNT(employeeID) > 3;


-- =========================================
-- JOINS (RELATIONAL QUERIES)
-- =========================================

-- Task 27: Display employees with their department names.
SELECT Employees.firstName, Employees.lastName, Departments.departmentName
FROM Employees
JOIN Departments ON Employees.departmentID = Departments.departmentID;

-- Task 28: Show bug details with assigned employee and project.
SELECT Bugs.bugID, Bugs.title, Employees.firstName, Employees.lastName, Projects.projectName
FROM Bugs
JOIN Employees ON Bugs.employeeID = Employees.employeeID
JOIN Projects ON Bugs.projectID = Projects.projectID;

-- Task 29: Show number of bugs per employee per project.
SELECT Employees.firstName, Employees.lastName, Projects.projectName, COUNT(Bugs.bugID) AS 'Total amount of bugs'
FROM Employees
JOIN Bugs ON Employees.employeeID = Bugs.employeeID
JOIN Projects ON Bugs.projectID = Projects.projectID
GROUP BY Employees.employeeID, Projects.projectID, Employees.firstName, Employees.lastName, Projects.projectName;


-- =========================================
-- QA REPORTING QUERIES (ADVANCED)
-- =========================================

-- Task 30: Find top 5 projects with the highest number of bugs (only if more than 2 bugs exist).
SELECT Projects.projectName, COUNT(Bugs.bugID) AS 'Total amount of bugs'
FROM Projects
JOIN Bugs ON Bugs.projectID = Projects.projectID
GROUP BY Projects.projectID
HAVING COUNT(Bugs.bugID) > 2
ORDER BY COUNT(Bugs.bugID) DESC
LIMIT 5;

-- Task 31: Show employees with more than 1 assigned bug.
SELECT Employees.firstName, Employees.lastName, COUNT(Bugs.BugID) AS 'Bug count'
FROM Employees
JOIN Bugs ON Bugs.employeeID = Employees.employeeID
GROUP BY Employees.firstName, Employees.lastName
HAVING COUNT(Bugs.BugID) > 1
ORDER BY COUNT(Bugs.BugID) DESC;

-- Task 32: Show bug distribution by severity per project (Critical, High, Medium only).
SELECT Projects.projectName, Bugs.severity, COUNT(Bugs.bugID) AS 'Bug count'
FROM Projects
JOIN Bugs ON Bugs.projectID = Projects.projectID
WHERE Bugs.severity IN ('Critical', 'High', 'Medium')
GROUP BY Projects.projectName, Bugs.severity
ORDER BY
CASE Bugs.severity
    WHEN 'Critical' THEN 1
    WHEN 'High' THEN 2
    WHEN 'Medium' THEN 3
    WHEN 'Low' THEN 4
END, Projects.projectName;