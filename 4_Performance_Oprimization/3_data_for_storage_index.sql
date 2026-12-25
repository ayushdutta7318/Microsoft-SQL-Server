
--Create Database
CREATE DATABASE EmployeeDB;
USE EmployeeDB;

--create table of employees
CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeEmail VARCHAR(150) NOT NULL UNIQUE,
    EmployeeName VARCHAR(100) NOT NULL,
    DateOfJoining DATE NOT NULL,
    PhoneNumber VARCHAR(15),
    Address VARCHAR(255),
    DateOfBirth DATE NOT NULL
);

--insert values
;WITH Numbers AS (
    SELECT 1 AS N

    UNION ALL

    SELECT N + 1
    FROM Numbers
    WHERE N < 100000
)
INSERT INTO Employees (
    EmployeeEmail,
    EmployeeName,
    DateOfJoining,
    PhoneNumber,
    Address,
    DateOfBirth
)
SELECT
    CONCAT('employee', N, '@example.com'),

    CONCAT(
        CASE N % 10
            WHEN 0 THEN 'Rahul'
            WHEN 1 THEN 'Priya'
            WHEN 2 THEN 'Amit'
            WHEN 3 THEN 'Sneha'
            WHEN 4 THEN 'Vikram'
            WHEN 5 THEN 'Neha'
            WHEN 6 THEN 'Arjun'
            WHEN 7 THEN 'Pooja'
            WHEN 8 THEN 'Rohan'
            ELSE 'Anjali'
        END,
        ' ',
        CASE N % 5
            WHEN 0 THEN 'Sharma'
            WHEN 1 THEN 'Patel'
            WHEN 2 THEN 'Singh'
            WHEN 3 THEN 'Verma'
            ELSE 'Gupta'
        END
    ),

    DATEADD(DAY, N % 5000, '2010-01-01'),

    CONCAT('9', RIGHT(CONCAT('000000000', N), 9)),

    CONCAT(
        'House ', N,
        ', Street ', N % 100,
        ', City ', N % 50
    ),

    DATEADD(DAY, N % 10000, '1970-01-01')

FROM Numbers
OPTION (MAXRECURSION 0);

--test it
SELECT
*
FROM dbo.Employees;
