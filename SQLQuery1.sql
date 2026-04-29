-- Tạo Database
USE master;
GO
-- Xóa database nếu đã tồn tại
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'SchoolDB')
    DROP DATABASE SchoolDB;
GO
CREATE DATABASE SchoolDB;
GO
USE SchoolDB;
GO

-- 1. Tạo bảng Departments
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL,
    Budget DECIMAL(18, 2) NOT NULL,
    StartDate DATE NOT NULL
);

-- 2. Tạo bảng Instructors
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL
);

-- 3. Tạo bảng Courses
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(100) NOT NULL,
    Credits INT NOT NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments (DepartmentID)
);

-- 4. Tạo bảng Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    EnrollmentDate DATE NOT NULL
);

-- 5. Tạo bảng Enrollments
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY IDENTITY(1,1),
    CourseID INT FOREIGN KEY REFERENCES Courses (CourseID),
    StudentID INT FOREIGN KEY REFERENCES Students (StudentID),
    Grade DECIMAL(3, 2)
);

-- Thêm dữ liệu mẫu
INSERT INTO Departments VALUES ('Computer Science', 120000.00, '2023-01-01');
INSERT INTO Instructors VALUES ('John', 'Doe', '2020-08-15');
INSERT INTO Courses VALUES ('Introduction to Programming', 3, 1);
INSERT INTO Students VALUES ('Jane', 'Smith', '2023-09-01');
INSERT INTO Enrollments VALUES (1, 1, 3.5);