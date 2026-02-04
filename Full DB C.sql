USE CDB;

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL,
    ManagerID INT NULL
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    FullName AS (FirstName + ' ' + LastName),
    Position NVARCHAR(100) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE EmployeeProfile (
    EmployeeID INT PRIMARY KEY,
    Salary DECIMAL(10,2),
    DateOfBirth DATE,
    Age AS DATEDIFF(YEAR, DateOfBirth, GETDATE()),
    Address NVARCHAR(200),
    Hobby NVARCHAR(100),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    Date DATE NOT NULL,
    Status NVARCHAR(20),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Payroll (
    PayrollID INT PRIMARY KEY,
    Bonus DECIMAL(10,2),
    Month INT,
    Year INT,
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Training (
    TrainingID INT PRIMARY KEY,
    TrainingName NVARCHAR(100) NOT NULL,
    StartDate DATE,
    EndDate DATE,
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE LeaveRequests (
    LeaveID INT PRIMARY KEY,
    EmployeeID INT,
    StartDate DATE,
    EndDate DATE,
    LeaveType NVARCHAR(50),
    Status NVARCHAR(20),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName NVARCHAR(100) NOT NULL,
    StartDate DATE,
    EndDate DATE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE EmployeeProjects (
    EmployeeID INT,
    ProjectID INT,
    Role NVARCHAR(100),
    PRIMARY KEY (EmployeeID, ProjectID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID)
);

INSERT INTO Department (DepartmentID, DepartmentName, ManagerID)
VALUES
(1, 'IT'),
(2, 'Human Resources'),
(3, 'Finance'),
(4, 'Design');

INSERT INTO Employee (EmployeeID, FirstName, LastName, Position, DepartmentID)
VALUES
(1, 'Ahmed', 'Ali', 'Developer', 1),
(2, 'Sara', 'Hassan', 'HR Specialist', 2),
(3, 'Mohamed', 'Ibrahim', 'Accountant', 3),
(4, 'Nour', 'Khaled', 'Designer', 4),
(5, 'Omar', 'Youssef', 'Project Manager', 1),
(6, 'Mona', 'Adel', 'Recruiter', 2),
(7, 'Karim', 'Samir', 'Financial Analyst', 3),
(8, 'Laila', 'Mostafa', 'UI/UX Designer', 4),
(9, 'Hassan', 'Mahmoud', 'Software Engineer', 1),
(10, 'Dina', 'Farouk', 'HR Manager', 2),
(11, 'Tamer', 'Said', 'Auditor', 3),
(12, 'Aya', 'Gamal', 'Graphic Designer', 4),
(13, 'Youssef', 'Nabil', 'Backend Developer', 1),
(14, 'Heba', 'Reda', 'HR Coordinator', 2),
(15, 'Mahmoud', 'Lotfy', 'Finance Manager', 3),
(16, 'Salma', 'Hany', 'Creative Director', 4),
(17, 'Mostafa', 'Sherif', 'Frontend Developer', 1),
(18, 'Nadia', 'Kamal', 'HR Assistant', 2),
(19, 'Ali', 'Fouad', 'Payroll Officer', 3),
(20, 'Rania', 'Tarek', 'Marketing Specialist', 4);

INSERT INTO EmployeeProfile (EmployeeID, Salary, DateOfBirth, Address, Hobby)
VALUES
(1, 8000, '1990-05-12', 'Alexandria', 'Football'),
(2, 6500, '1992-07-20', 'Cairo', 'Reading'),
(3, 7000, '1988-03-15', 'Giza', 'Chess'),
(4, 6000, '1995-11-02', 'Alexandria', 'Drawing'),
(5, 12000, '1985-01-25', 'Cairo', 'Swimming'),
(6, 5500, '1993-09-18', 'Giza', 'Cooking'),
(7, 7500, '1989-04-10', 'Alexandria', 'Cycling'),
(8, 6800, '1994-06-30', 'Cairo', 'Photography'),
(9, 9000, '1991-12-05', 'Giza', 'Gaming'),
(10, 10000, '1987-08-22', 'Alexandria', 'Traveling'),
(11, 7200, '1986-02-14', 'Cairo', 'Fishing'),
(12, 5800, '1996-10-09', 'Giza', 'Music'),
(13, 8500, '1990-07-01', 'Alexandria', 'Football'),
(14, 5600, '1993-05-17', 'Cairo', 'Reading'),
(15, 11000, '1984-12-28', 'Giza', 'Chess'),
(16, 9500, '1988-09-12', 'Alexandria', 'Drawing'),
(17, 8700, '1992-03-03', 'Cairo', 'Swimming'),
(18, 5300, '1995-04-21', 'Giza', 'Cooking'),
(19, 7600, '1989-11-11', 'Alexandria', 'Cycling'),
(20, 6700, '1994-01-07', 'Cairo', 'Photography');

INSERT INTO LeaveRequests (LeaveID, EmployeeID, StartDate, EndDate, LeaveType, Status)
VALUES
(1, 1, '2026-02-10', '2026-02-15', 'Annual', 'Approved'),
(2, 2, '2026-03-01', '2026-03-05', 'Sick', 'Pending'),
(3, 3, '2026-01-20', '2026-01-22', 'Sick', 'Approved'),
(4, 4, '2026-04-10', '2026-04-20', 'Annual', 'Rejected'),
(5, 5, '2026-02-25', '2026-02-28', 'Emergency', 'Approved'),
(6, 6, '2026-03-15', '2026-03-18', 'Annual', 'Pending'),
(7, 7, '2026-01-05', '2026-01-07', 'Sick', 'Approved'),
(8, 8, '2026-05-01', '2026-05-10', 'Annual', 'Approved'),
(9, 9, '2026-02-12', '2026-02-14', 'Emergency', 'Rejected'),
(10, 10, '2026-03-20', '2026-03-25', 'Annual', 'Approved');

INSERT INTO Payroll (PayrollID, Bonus, Month, Year, EmployeeID)
VALUES
(1, 1000, 2, 2026, 1),
(2, 1200, 2, 2026, 2),
(3, 800, 2, 2026, 3),
(4, 1500, 2, 2026, 4),
(5, 2000, 2, 2026, 5);

UPDATE Payroll
SET Bonus = Bonus + 500
WHERE EmployeeID = 1 AND Month = 2 AND Year = 2026;

INSERT INTO Training (TrainingID, TrainingName, StartDate, EndDate, EmployeeID)
VALUES
(1, 'SQL Basics', '2026-01-10', '2026-01-15', 1),
(2, 'HR Management Workshop', '2026-02-01', '2026-02-03', 2),
(3, 'Financial Analysis', '2026-01-20', '2026-01-25', 3),
(4, 'Creative Design Bootcamp', '2026-03-05', '2026-03-10', 4),
(5, 'Project Leadership', '2026-02-15', '2026-02-20', 5);


SELECT 
    e.EmployeeID,
    e.FullName,
    e.Position,
    d.DepartmentName,
    p.Salary,
    p.DateOfBirth,
    p.Age,
    p.Address,
    p.Hobby,

    (SELECT COUNT(*) 
     FROM Attendance a 
     WHERE a.EmployeeID = e.EmployeeID 
       AND YEAR(a.Date) = 2026 
       AND a.Status = 'Present') AS DaysPresent,

    (SELECT COUNT(*) 
     FROM Attendance a 
     WHERE a.EmployeeID = e.EmployeeID 
       AND YEAR(a.Date) = 2026 
       AND a.Status = 'Absent') AS DaysAbsent,

    (SELECT COUNT(*) 
     FROM LeaveRequests l 
     WHERE l.EmployeeID = e.EmployeeID 
       AND YEAR(l.StartDate) = 2026) AS LeaveCount,

    (SELECT COUNT(*) 
     FROM Training t 
     WHERE t.EmployeeID = e.EmployeeID 
       AND YEAR(t.StartDate) = 2026) AS TrainingCount,

    (SELECT COUNT(*) 
     FROM EmployeeProjects ep 
     WHERE ep.EmployeeID = e.EmployeeID) AS ProjectCount,

    (SELECT SUM(pr.Bonus) 
     FROM Payroll pr 
     WHERE pr.EmployeeID = e.EmployeeID 
       AND pr.Year = 2026) AS TotalBonus

FROM Employee e
JOIN Department d ON e.DepartmentID = d.DepartmentID
JOIN EmployeeProfile p ON e.EmployeeID = p.EmployeeID
ORDER BY e.EmployeeID;


SELECT 
    e.EmployeeID,
    e.FullName,
    e.Position,
    d.DepartmentName,
    p.Salary,
    p.DateOfBirth,
    p.Age,
    p.Address,
    p.Hobby,

    (SELECT COUNT(*) 
     FROM Attendance a 
     WHERE a.EmployeeID = e.EmployeeID 
       AND YEAR(a.Date) = 2026 
       AND a.Status = 'Present') AS DaysPresent,

    (SELECT COUNT(*) 
     FROM Attendance a 
     WHERE a.EmployeeID = e.EmployeeID 
       AND YEAR(a.Date) = 2026 
       AND a.Status = 'Absent') AS DaysAbsent,

    (SELECT COUNT(*) 
     FROM LeaveRequests l 
     WHERE l.EmployeeID = e.EmployeeID 
       AND YEAR(l.StartDate) = 2026 
       AND l.Status = 'Approved') AS ApprovedLeaves,

    (SELECT COUNT(*) 
     FROM Training t 
     WHERE t.EmployeeID = e.EmployeeID 
       AND YEAR(t.StartDate) = 2026) AS TrainingCount,

    (SELECT COUNT(*) 
     FROM EmployeeProjects ep 
     WHERE ep.EmployeeID = e.EmployeeID) AS ProjectCount,

    (SELECT SUM(pr.Bonus) 
     FROM Payroll pr 
     WHERE pr.EmployeeID = e.EmployeeID 
       AND pr.Year = 2026) AS TotalBonus
FROM Employee e
JOIN Department d ON e.DepartmentID = d.DepartmentID
JOIN EmployeeProfile p ON e.EmployeeID = p.EmployeeID
ORDER BY e.EmployeeID;

SELECT 
    e.EmployeeID,
    e.FullName,
    e.Position,
    d.DepartmentName,
    p.Salary,
    p.Hobby
FROM Employee e
JOIN Department d ON e.DepartmentID = d.DepartmentID
JOIN EmployeeProfile p ON e.EmployeeID = p.EmployeeID;

SELECT EmployeeID, FullName, Position
FROM Employee
WHERE DepartmentID IS NOT NULL;

SELECT 
    l.LeaveID,
    e.FullName,
    l.StartDate,
    l.EndDate
FROM LeaveRequests l
JOIN Employee e ON l.EmployeeID = e.EmployeeID
WHERE l.Status = 'Approved';

SELECT d.DepartmentName, e.FullName AS ManagerName
FROM Department d
LEFT JOIN Employee e ON d.ManagerID = e.EmployeeID;



