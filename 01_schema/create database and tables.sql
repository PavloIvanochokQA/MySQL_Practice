-- =========================================
-- DATABASE INITIALIZATION
-- =========================================

CREATE DATABASE company_management;
USE company_management;
SET SQL_SAFE_UPDATES = 0;

-- =========================================
-- CORE REFERENCE TABLES
-- =========================================

CREATE TABLE Departments (
    departmentID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    departmentName VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Positions (
    positionID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    positionName VARCHAR(50) NOT NULL UNIQUE
);

-- =========================================
-- MAIN BUSINESS ENTITIES
-- =========================================

CREATE TABLE Employees(
    employeeID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2),
    departmentID INT,
    positionID INT, 
    FOREIGN KEY (departmentID) REFERENCES Departments(departmentID),
    FOREIGN KEY (positionID) REFERENCES Positions(positionID)
);

CREATE TABLE Clients (
    clientID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    clientName VARCHAR(30) UNIQUE NOT NULL,
    country VARCHAR(50),
    contractValue DECIMAL(10,2)
);

CREATE TABLE Projects (
    projectID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    projectName VARCHAR(50) NOT NULL UNIQUE,
    creationDate DATE,
    budget DECIMAL(12,2),
    clientID INT NOT NULL,
    FOREIGN KEY (clientID) REFERENCES Clients(clientID)
);

-- =========================================
-- RELATIONSHIP TABLES (MANY-TO-MANY)
-- =========================================

CREATE TABLE EmployeeProjects (
    employeeProjectID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    employeeID INT NOT NULL,
    projectID INT NOT NULL,
    FOREIGN KEY (employeeID) REFERENCES Employees(employeeID),
    FOREIGN KEY (projectID) REFERENCES Projects(projectID)
);

-- =========================================
-- DEFECT TRACKING MODULE
-- =========================================

CREATE TABLE Bugs (
    bugID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    severity ENUM('Low', 'Medium', 'High', 'Critical') NOT NULL,
    bugStatus VARCHAR(20) NOT NULL,
    employeeID INT NOT NULL,    
    projectID INT NOT NULL,
    FOREIGN KEY (employeeID) REFERENCES Employees(employeeID),
    FOREIGN KEY (projectID) REFERENCES Projects(projectID)
);

-- =========================================
-- HR HISTORY MODULE
-- =========================================

CREATE TABLE SalariesHistory (
    salaryHistoryID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    employeeID INT NOT NULL,
    oldSalary DECIMAL(10,2) NOT NULL,
    newSalary DECIMAL(10,2) NOT NULL,
    changeDate DATETIME NOT NULL,
    FOREIGN KEY (employeeID) REFERENCES Employees(employeeID)
);