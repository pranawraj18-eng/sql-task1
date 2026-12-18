CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
SELECT * FROM Students;
SELECT * FROM Students ORDER BY Age ASC;
SELECT Name, Marks FROM Students ORDER BY Marks DESC;
SELECT * FROM Students LIMIT 3;
SELECT Name FROM students WHERE Age > 18;
SELECT Department,COUNT(*) FROM students GROUP BY Department;
SELECT Department,COUNT(*) FROM students GROUP BY Department HAVING COUNT(*) > 1;
SELECT COUNT(*) FROM students; 
SELECT SUM(Marks) FROM students;
SELECT AVG(Marks) FROM students;
SELECT MAX(Marks) FROM students;
SELECT MIN(Marks) FROM students;
SELECT MAX(Marks) FROM students;
SELECT MAX(Marks) FROM students;
SELECT MAX(Marks) FROM students; 
SELECT MAX(Marks),MIN(Marks) FROM students;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
); 
CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
INSERT INTO Departments values (1,'CSC'),(2,'ECE'),(3,'IT');
INSERT INTO StudentDetails VALUES
(201, 'Asha', 1),
(202, 'Bala', 2),
(203, 'Charan', 3);
INSERT INTO StudentDetails VALUES (201, 'Arun', 2);
INSERT INTO StudentDetails VALUES(204, 'Ravi', 4);
SELECT Department, AVG(Marks)
FROM Students GROUP BY Department HAVING AVG(Marks) > 80;

