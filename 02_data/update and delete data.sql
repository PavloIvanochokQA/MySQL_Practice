-- =========================================
-- DATA CLEANUP & STATUS NORMALIZATION
-- =========================================

-- Close all low-severity open bugs (basic QA cleanup rule)
UPDATE Bugs 
SET bugStatus = 'Closed'
WHERE bugStatus = 'Open' AND severity = 'Low';


-- =========================================
-- BUSINESS LOGIC UPDATE: SALARY ADJUSTMENTS
-- =========================================

-- Apply salary raise based on position level
-- Junior (+10%), Middle (+15%), Senior (+20%)
UPDATE Employees 
SET salary = 
CASE
    WHEN positionID = 1 THEN salary * 1.10
    WHEN positionID = 2 THEN salary * 1.15
    WHEN positionID = 3 THEN salary * 1.20
    ELSE salary
END;


-- =========================================
-- CLIENT DATA REBRANDING / CORRECTION
-- =========================================

-- Update renamed client entity after rebranding
UPDATE Clients 
SET clientName = 'SoftVision Global'
WHERE clientName = 'SoftVision Ltd';


-- =========================================
-- PROJECT STATUS SYNCHRONIZATION RULES
-- =========================================

-- Mark all bugs in a specific project as In Progress
-- (simulating active development phase)
UPDATE Bugs
JOIN Projects ON Bugs.projectID = Projects.projectID
SET Bugs.bugStatus = 'In Progress'
WHERE Projects.projectName = 'Bug Tracking System';


-- =========================================
-- DATA CLEANUP (REMOVAL OF RESOLVED ISSUES)
-- =========================================

-- Remove low-severity bugs that are already closed
DELETE FROM Bugs
WHERE severity = 'Low' AND bugStatus = 'Closed';