/*
1. What is a Trigger in SQL Server?

A Trigger is a special type of stored procedure that automatically executes when a specific event occurs in the database.

For example, when a record is inserted, updated, or deleted from a table, a trigger can automatically perform an action.

SYNTAX:
CREATE TRIGGER TriggerName
ON TableName
AFTER INSERT
AS
BEGIN
    -- SQL statements
END;


TYPES OF TRIGGER:

Trigger Type	    Purpose
DML Trigger	    Executes after an INSERT, UPDATE, or DELETE statement
INSTEAD OF Trigger	Executes instead of the triggering operation
DDL Trigger	        Executes for events such as CREATE, ALTER, or DROP
LOGON Trigger	    Executes in response to a login event
*/

--Use Case: We will use to log the insert event information in a log table
USE SalesDB;

--1. Creating Log Table:
DROP TABLE IF EXISTS employee_logs;
CREATE TABLE Sales.employee_logs(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    LogMessage VARCHAR(255),
    LogDate DATE
)

--2. Create trigger
DROP TRIGGER IF EXISTS trg_AfterInsertEmployee;

GO
CREATE TRIGGER trg_AfterInsertEmployee ON Sales.Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO Sales.employee_logs(EmployeeID, LogMessage, LogDate)
    SELECT
        EmployeeID,
        'New Employee added: ' + CAST(EmployeeID AS VARCHAR),
        GETDATE()
        FROM INSERTED
END;
GO

SELECT
*
FROM Sales.employee_logs;

--3. Inserting a value into employees table
INSERT INTO Sales.Employees 
VALUES
(6, 'Maria', 'John', 'HR', '1996-01-01', 'F', 50000, 1);


SELECT
*
FROM Sales.Employees;

