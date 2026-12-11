# 1. CREATE DATABASE
CREATE DATABASE CollegeManagementDB;
USE CollegeManagementDB;

# 2. CREATE DEPARTMENTS TABLE
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);

# 3. CREATE STUDENTS TABLE
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    DOB DATE,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

# 4. CREATE FACULTY TABLE
CREATE TABLE Faculty (
    FacultyID INT AUTO_INCREMENT PRIMARY KEY,
    FacultyName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2),
    DepartmentID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);


# 5. CREATE COURSES TABLE
CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0),
    DepartmentID INT,
    FacultyID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID),

    FOREIGN KEY (FacultyID)
    REFERENCES Faculty(FacultyID)
);


# 6. CREATE ENROLLMENTS TABLE
CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE,
    Semester INT CHECK (Semester BETWEEN 1 AND 8),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID),

    UNIQUE (StudentID, CourseID, Semester)
);


# 7. CREATE ATTENDANCE TABLE
CREATE TABLE Attendance (
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    AttendanceDate DATE NOT NULL,
    Status VARCHAR(10)
        CHECK (Status IN ('Present', 'Absent')),

    FOREIGN KEY (EnrollmentID)
    REFERENCES Enrollments(EnrollmentID),

    UNIQUE (EnrollmentID, AttendanceDate)
);


# 8. CREATE RESULTS TABLE
CREATE TABLE Results (
    ResultID INT AUTO_INCREMENT PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    ExamType VARCHAR(30),
    MarksObtained DECIMAL(5,2),
    MaximumMarks DECIMAL(5,2),

    FOREIGN KEY (EnrollmentID)
    REFERENCES Enrollments(EnrollmentID),

    CHECK (MaximumMarks > 0),
    CHECK (MarksObtained >= 0 AND MarksObtained <= MaximumMarks),

    UNIQUE (EnrollmentID, ExamType)
);

# 9. INSERT SAMPLE DATA
# DEPARTMENTS
INSERT INTO Departments
(DepartmentName, Location)
VALUES
('Management', 'Block A'),
('Computer Science', 'Block B'),
('Commerce', 'Block C'),
('Finance', 'Block D');

# STUDENTS
INSERT INTO Students
(StudentName, Gender, DOB, Email, DepartmentID)
VALUES
('Rahul Sharma', 'Male', '2004-05-12', 'rahul@gmail.com', 1),
('Priya Verma', 'Female', '2003-08-21', 'priya@gmail.com', 1),
('Aman Singh', 'Male', '2004-01-15', 'aman@gmail.com', 2),
('Sneha Gupta', 'Female', '2003-11-10', 'sneha@gmail.com', 3),
('Karan Mehta', 'Male', '2004-06-18', 'karan@gmail.com', 4),
('Neha Kapoor', 'Female', '2003-03-25', 'neha@gmail.com', 2);

# FACULTY
INSERT INTO Faculty
(FacultyName, Email, Salary, DepartmentID)
VALUES
('Dr. Amit Kumar', 'amit@college.com', 60000, 1),
('Dr. Neha Sharma', 'neha@college.com', 65000, 2),
('Mr. Raj Malhotra', 'raj@college.com', 55000, 3),
('Ms. Pooja Verma', 'pooja@college.com', 58000, 4);

# COURSES
INSERT INTO Courses
(CourseName, Credits, DepartmentID, FacultyID)
VALUES
('Marketing Management', 4, 1, 1),
('Human Resource Management', 3, 1, 1),
('Database Management', 4, 2, 2),
('Business Accounting', 3, 3, 3),
('Financial Management', 4, 4, 4);

# ENROLLMENTS
INSERT INTO Enrollments
(StudentID, CourseID, EnrollmentDate, Semester)
VALUES
(1, 1, '2026-01-10', 2),
(1, 2, '2026-01-10', 2),
(2, 1, '2026-01-10', 2),
(2, 2, '2026-01-10', 2),
(3, 3, '2026-01-10', 2),
(4, 4, '2026-01-10', 2),
(5, 5, '2026-01-10', 2),
(6, 3, '2026-01-10', 2);

# ATTENDANCE
INSERT INTO Attendance
(EnrollmentID, AttendanceDate, Status)
VALUES
(1, '2026-02-01', 'Present'),
(1, '2026-02-02', 'Present'),
(1, '2026-02-03', 'Absent'),
(2, '2026-02-01', 'Present'),
(2, '2026-02-02', 'Absent'),
(3, '2026-02-01', 'Present'),
(3, '2026-02-02', 'Present'),
(5, '2026-02-01', 'Absent'),
(5, '2026-02-02', 'Present'),
(6, '2026-02-01', 'Present');

# RESULTS
INSERT INTO Results
(EnrollmentID, ExamType, MarksObtained, MaximumMarks)
VALUES
(1, 'Midterm', 85, 100),
(2, 'Midterm', 78, 100),
(3, 'Midterm', 92, 100),
(4, 'Midterm', 88, 100),
(5, 'Midterm', 75, 100),
(6, 'Midterm', 81, 100),
(7, 'Midterm', 90, 100),
(8, 'Midterm', 95, 100);

# 10. BUSINESS QUERIES
# QUERY 1: Display all students
SELECT * FROM Students;

# QUERY 2: Display student names and emails
SELECT StudentName, Email
FROM Students;

# QUERY 3: Find students in Management department
SELECT StudentName, Email
FROM Students
WHERE DepartmentID = 1;

# QUERY 4: Faculty earning more than 58000
SELECT FacultyName, Salary
FROM Faculty
WHERE Salary > 58000;

# QUERY 5: Students born after 1 January 2004
SELECT *
FROM Students
WHERE DOB > '2004-01-01';

# QUERY 6: Count students in each department
SELECT
    DepartmentID,
    COUNT(*) AS TotalStudents
FROM Students
GROUP BY DepartmentID;

# QUERY 7: Average faculty salary by department
SELECT
    DepartmentID,
    AVG(Salary) AS AverageSalary
FROM Faculty
GROUP BY DepartmentID;

# QUERY 8: Average marks in each exam
SELECT
    ExamType,
    AVG(MarksObtained) AS AverageMarks
FROM Results
GROUP BY ExamType;

# QUERY 9: Count enrollments in each course
SELECT
    CourseID,
    COUNT(*) AS TotalEnrollments
FROM Enrollments
GROUP BY CourseID;

# QUERY 10: Student names with department names
SELECT
    S.StudentName,
    D.DepartmentName
FROM Students S
INNER JOIN Departments D
ON S.DepartmentID = D.DepartmentID;

# QUERY 11: Faculty names with courses
SELECT
    F.FacultyName,
    C.CourseName
FROM Faculty F
INNER JOIN Courses C
ON F.FacultyID = C.FacultyID;

# QUERY 12: Students with their enrolled courses
SELECT
    S.StudentName,
    C.CourseName,
    E.Semester
FROM Enrollments E
INNER JOIN Students S
ON E.StudentID = S.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

# QUERY 13: Students with examination marks
SELECT
    S.StudentName,
    C.CourseName,
    R.MarksObtained
FROM Results R
INNER JOIN Enrollments E
ON R.EnrollmentID = E.EnrollmentID
INNER JOIN Students S
ON E.StudentID = S.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

# QUERY 14: Students scoring above average marks
SELECT DISTINCT S.StudentName
FROM Students S
JOIN Enrollments E
ON S.StudentID = E.StudentID
JOIN Results R
ON E.EnrollmentID = R.EnrollmentID
WHERE R.MarksObtained >
(
    SELECT AVG(MarksObtained)
    FROM Results
);

# QUERY 15: Faculty earning above average salary
SELECT FacultyName, Salary
FROM Faculty
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Faculty
);

# QUERY 16: Courses having above-average enrollments
SELECT CourseName
FROM Courses
WHERE CourseID IN
(
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(*) >
    (
        SELECT AVG(CourseCount * 1.0)
        FROM
        (
            SELECT COUNT(*) AS CourseCount
            FROM Enrollments
            GROUP BY CourseID
        ) AS CourseStats
    )
);

# QUERY 17: Calculate student attendance percentage
SELECT
    S.StudentName,
    COUNT(*) AS TotalClasses,
    SUM(CASE
        WHEN A.Status = 'Present' THEN 1
        ELSE 0
    END) AS PresentClasses,
    ROUND(
        100.0 * SUM(CASE
            WHEN A.Status = 'Present' THEN 1
            ELSE 0
        END) / COUNT(*), 2
    ) AS AttendancePercentage
FROM Attendance A
JOIN Enrollments E
ON A.EnrollmentID = E.EnrollmentID
JOIN Students S
ON E.StudentID = S.StudentID
GROUP BY S.StudentID, S.StudentName;

# QUERY 18: Find highest-scoring student
SELECT
    S.StudentName,
    R.MarksObtained
FROM Results R
JOIN Enrollments E
ON R.EnrollmentID = E.EnrollmentID
JOIN Students S
ON E.StudentID = S.StudentID
ORDER BY R.MarksObtained DESC
LIMIT 1;

# QUERY 19: Students not enrolled in any course
SELECT StudentName
FROM Students
WHERE StudentID NOT IN
(
    SELECT StudentID
    FROM Enrollments
);

# QUERY 20: Total faculty salary expenditure
SELECT
    SUM(Salary) AS TotalSalaryExpenditure
FROM Faculty;

# 11. VERIFY ALL TABLES
SHOW TABLES;

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Faculty;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Attendance;
SELECT * FROM Results;