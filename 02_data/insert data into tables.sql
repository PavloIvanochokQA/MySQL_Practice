-- =========================================
-- INITIAL DATA POPULATION
-- =========================================

-- Departments: company organizational structure
INSERT INTO Departments (departmentName) VALUES
('Quality Assurance'),
('Development'),
('DevOps'),
('Product Management'),
('UI/UX Design'),
('Human Resources');

-- Positions: employee roles in the company
INSERT INTO Positions (positionName) VALUES
('Junior QA Engineer'),
('Middle QA Engineer'),
('Senior QA Engineer'),
('Automation QA Engineer'),
('Frontend Developer'),
('Project Manager');

-- =========================================
-- EMPLOYEES: core workforce dataset
-- =========================================

INSERT INTO Employees (firstName, lastName, age, email, salary, departmentID, positionID) VALUES
('Ivan', 'Petrenko', 25, 'ivan.petrenko@test.com', 1200.00, 1, 1),
('Olena', 'Koval', 28, 'olena.koval@test.com', 1800.00, 1, 2),
('Dmytro', 'Shevchenko', 32, 'dmytro.shevchenko@test.com', 2500.00, 2, 4),
('Anna', 'Bondar', 29, 'anna.bondar@test.com', 2200.00, 1, 3),
('Serhii', 'Tkachenko', 35, 'serhii.tkachenko@test.com', 3000.00, 3, 6),
('Iryna', 'Melnyk', 24, 'iryna.melnyk@test.com', 1100.00, 1, 1),
('Viktor', 'Kravets', 27, 'viktor.kravets@test.com', 1700.00, 2, 2),
('Nataliia', 'Rudenko', 31, 'nataliia.rudenko@test.com', 2600.00, 2, 3),
('Andrii', 'Marchenko', 38, 'andrii.marchenko@test.com', 3500.00, 3, 6),
('Yurii', 'Hnatiuk', 26, 'yurii.hnatiuk@test.com', 2100.00, 4, 5),
('Kateryna', 'Danyliuk', 30, 'kateryna.danyliuk@test.com', 2400.00, 1, 4),
('Oleh', 'Lysenko', 33, 'oleh.lysenko@test.com', 2800.00, 2, 4),
('Svitlana', 'Havryliuk', 29, 'svitlana.havryliuk@test.com', 1900.00, 1, 2),
('Roman', 'Zinchenko', 36, 'roman.zinchenko@test.com', 4000.00, 3, 6),
('Maksym', 'Polishchuk', 27, 'maksym.polishchuk@test.com', 2300.00, 2, 5),
('Alina', 'Kozak', 25, 'alina.kozak@test.com', 1500.00, 1, 1),
('Bohdan', 'Savchuk', 34, 'bohdan.savchuk@test.com', 3200.00, 3, 6),
('Tetiana', 'Ivashko', 28, 'tetiana.ivashko@test.com', 2000.00, 4, 5),
('Mykola', 'Pavlenko', 31, 'mykola.pavlenko@test.com', 2700.00, 2, 3),
('Veronika', 'Fedoruk', 26, 'veronika.fedoruk@test.com', 1600.00, 1, 2);

-- =========================================
-- CLIENTS: external companies
-- =========================================

INSERT INTO Clients (clientName, country, contractValue) VALUES
('SoftVision Ltd', 'USA', 150000.00),
('BrightTech', 'Germany', 90000.00),
('Nexa Systems', 'UK', 120000.00),
('CodeCraft', 'Poland', 60000.00),
('InnoWare', 'Canada', 200000.00),
('DataPulse', 'USA', 175000.00),
('CloudNova', 'Netherlands', 110000.00),
('DevSphere', 'Ukraine', 80000.00),
('AI Horizons', 'Switzerland', 250000.00),
('NextGen Solutions', 'France', 95000.00);

-- =========================================
-- PROJECTS: business initiatives
-- =========================================

INSERT INTO Projects (projectName, creationDate, budget, clientID) VALUES
('CRM System', '2024-01-15', 50000.00, 1),
('E-Commerce Platform', '2024-02-10', 80000.00, 2),
('Banking App', '2024-03-05', 120000.00, 3),
('HR Management System', '2024-03-20', 45000.00, 4),
('AI Chatbot', '2024-04-01', 150000.00, 9),
('Cloud Migration Tool', '2024-04-18', 110000.00, 7),
('Mobile Banking App', '2024-05-02', 130000.00, 3),
('Analytics Dashboard', '2024-05-15', 70000.00, 6),
('DevOps Automation Suite', '2024-06-01', 95000.00, 5),
('Bug Tracking System', '2024-06-10', 60000.00, 8),
('Online Learning Platform', '2024-06-20', 85000.00, 10),
('Inventory Management System', '2024-07-01', 65000.00, 2);

-- =========================================
-- EMPLOYEE-PROJECT RELATIONS (M:N)
-- =========================================

INSERT INTO EmployeeProjects (employeeID, projectID) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 4),
(3, 2),
(3, 3),
(4, 1),
(4, 5),
(5, 3),
(6, 6),
(6, 1),
(7, 2),
(7, 8),
(8, 3),
(8, 7),
(9, 4),
(9, 9),
(10, 8),
(11, 1),
(11, 10),
(12, 2),
(12, 11),
(13, 3),
(13, 5),
(14, 6),
(14, 7),
(15, 12),
(16, 1),
(16, 2),
(17, 9),
(17, 10),
(18, 5),
(18, 6),
(19, 11),
(20, 12);

-- =========================================
-- BUG TRACKING DATASET (QA DOMAIN)
-- =========================================

INSERT INTO Bugs (title, severity, bugStatus, employeeID, projectID) VALUES
('Login page crashes on invalid input', 'Critical', 'Open', 1, 1),
('UI alignment issue on dashboard', 'Low', 'Closed', 2, 1),
('API returns 500 error on login', 'High', 'In Progress', 3, 2),
('Slow loading of reports page', 'Medium', 'Open', 4, 2),
('Payment gateway timeout', 'Critical', 'Open', 5, 3),
('Incorrect currency conversion', 'High', 'Closed', 6, 3),
('Profile update not saving data', 'High', 'Open', 7, 4),
('Notification emails not sent', 'Medium', 'Closed', 8, 4),
('Chatbot not responding', 'Critical', 'Open', 9, 5),
('AI response delay too high', 'Medium', 'In Progress', 10, 5),
('Cloud sync failure on large files', 'Critical', 'Open', 11, 6),
('Migration script timeout', 'High', 'Closed', 12, 6),
('Mobile crash on startup', 'Critical', 'Open', 13, 7),
('Login session expires too early', 'Medium', 'Closed', 14, 7),
('Dashboard filters not working', 'High', 'Open', 15, 8),
('Incorrect analytics charts', 'High', 'In Progress', 16, 8),
('DevOps pipeline failure', 'Critical', 'Open', 17, 9),
('Build takes too long', 'Medium', 'Closed', 18, 9),
('Bug tracking duplicate entries', 'Low', 'Open', 19, 10),
('Search function returns wrong results', 'High', 'Open', 20, 10),
('Video playback lag', 'Medium', 'Closed', 1, 11),
('Course progress not saving', 'High', 'Open', 2, 11),
('Inventory sync mismatch', 'Critical', 'Open', 3, 12),
('Stock update delay', 'Medium', 'Closed', 4, 12),
('Authentication bypass vulnerability', 'Critical', 'Open', 5, 1),
('Memory leak in service', 'High', 'In Progress', 6, 2),
('Incorrect sorting in table', 'Low', 'Closed', 7, 3),
('Broken link in footer', 'Low', 'Closed', 8, 4),
('Data export fails for large datasets', 'High', 'Open', 9, 5),
('UI freezes on scroll', 'Medium', 'Closed', 10, 6),
('Incorrect error message display', 'Low', 'Closed', 11, 7),
('Timezone mismatch in reports', 'High', 'Open', 12, 8),
('Session logout not working', 'Critical', 'Open', 13, 9),
('File upload limit not enforced', 'High', 'Closed', 14, 10),
('Notification badge not updating', 'Low', 'Closed', 15, 11),
('Search autocomplete broken', 'Medium', 'Open', 16, 12),
('Database deadlock issue', 'Critical', 'Open', 17, 1),
('Pagination skipping records', 'High', 'In Progress', 18, 2),
('Incorrect totals in dashboard', 'High', 'Open', 19, 3),
('UI text overlap in mobile view', 'Low', 'Closed', 20, 4);

-- =========================================
-- SALARY HISTORY (HR AUDIT DATA)
-- =========================================

INSERT INTO SalariesHistory (employeeID, oldSalary, newSalary, changeDate) VALUES
(1, 1000.00, 1200.00, '2024-01-10'),
(2, 1500.00, 1800.00, '2024-01-15'),
(3, 2200.00, 2500.00, '2024-02-01'),
(4, 2000.00, 2200.00, '2024-02-10'),
(5, 2700.00, 3000.00, '2024-02-20'),
(6, 900.00, 1100.00, '2024-03-01'),
(7, 1600.00, 1700.00, '2024-03-05'),
(8, 2400.00, 2600.00, '2024-03-10'),
(9, 3300.00, 3500.00, '2024-03-15'),
(10, 1900.00, 2100.00, '2024-03-20'),
(11, 2100.00, 2400.00, '2024-04-01'),
(12, 2500.00, 2800.00, '2024-04-05'),
(13, 1700.00, 1900.00, '2024-04-10'),
(14, 3600.00, 4000.00, '2024-04-15'),
(15, 2000.00, 2300.00, '2024-04-20');