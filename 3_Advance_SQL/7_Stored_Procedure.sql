/*
STORED PROCEDURE:
What is a Stored Procedure in MS SQL Server?

A Stored Procedure is a collection of SQL statements saved in the database that can be executed whenever needed.

Instead of writing the same SQL query repeatedly, you can store it as a procedure and reuse it.

Feature			Query														Stored Procedure
Definition		SQL statement used to retrieve or manipulate data			Collection of SQL statements saved in the database
Storage			Not automatically saved in the database						Saved permanently until dropped
Execution		Execute SQL statements directly								Execute using EXEC
Reusability		Must rerun the SQL statement								Can call the procedure repeatedly
Parameters		Can use variables and parameters through application code	Supports input and output parameters
Performance		Can reuse cached execution plans							Can reuse cached execution plans
Best Use		Simple or one-time operations								Repeated operations and business logic

SYNTAX:
CREATE PROCEDURE Procedure_Name
AS
BEGIN
    -- SQL Statements
END;

EXEC Procedure_Name;


Stored Procedure VS Python Code:
Feature	                Stored Procedure (SQL Server)	                        Python Code
Language	            T-SQL	                                                Python
Execution	            Inside SQL Server	                                    Python runtime
Storage	                Stored in the database	Usually stored in .py files
Primary Purpose	        Database operations	                                    General-purpose programming
Data Processing	        Excellent for SQL-based transformations	                Excellent for complex processing and automation
Database Connection	    Direct access within its database context	            Requires a database connection
Automation	            Can be scheduled using SQL Server Agent	                Can be scheduled using Airflow, Task Scheduler, etc.
Reusability	            Called using EXEC	                                    Called using functions or scripts


NOTE: DON'T Use stored procedure as it is difficult to maintain.
*/

USE SalesDB;

DROP PROCEDURE IF EXISTS fetch_sales;
GO
CREATE PROCEDURE fetch_sales
AS
BEGIN
    SELECT
    *
    FROM Sales.Orders
    WHERE Sales > 10;
END;
GO

EXEC fetch_sales;

-- Step 1: Write a Query
-- For US Customers Find the Total Number of Customers and the Average Score

DROP PROCEDURE IF EXISTS fetch_usa_details;
GO
CREATE PROCEDURE fetch_usa_details
AS
BEGIN
SELECT
    c.Country,
    COUNT(*) us_orders,
    AVG(COALESCE(c.Score, 0)) avg_usa_score
FROM Sales.Orders o
LEFT JOIN Sales.Customers c
    ON o.CustomerID = c.CustomerID
WHERE c.Country = 'USA'
GROUP BY c.Country;

-- Find Total number of orders and sales for USA

SELECT
    c.Country,
    COUNT(o.OrderID) total_orders,
    SUM(o.Sales) total_sales
FROM Sales.Orders o
LEFT JOIN Sales.Customers c
     ON c.CustomerID = o.CustomerID
WHERE c.Country = 'USA'
GROUP BY c.Country;

END;
GO

EXEC fetch_usa_details;

SELECT
*
FROM Sales.Customers;

/*
What are Parameters in Stored Procedures?
Parameters are placeholders (variables) used to pass values into a stored procedure, allowing it to process different data without changing the SQL code.
*/

DROP PROCEDURE IF EXISTS germany_details;
GO
CREATE PROCEDURE germany_details
    @minsales INT
AS 
BEGIN
    SELECT
        o.OrderDate,
        o.OrderID,
        c.Country,
        o.Sales
    FROM Sales.Orders o
    LEFT JOIN Sales.Customers c
        ON o.CustomerID = c.CustomerID
    WHERE o.Sales > @minsales ORDER BY o.Sales DESC;
END;

GO

EXEC germany_details @minsales = 20;

--find germany customer orders and average

DROP PROCEDURE IF EXISTS fetch_german;
GO
CREATE PROCEDURE fetch_german @Country VARCHAR(50) = 'USA'
AS
BEGIN
SELECT
    c.Country,
    COUNT(*) german_order,
    AVG(COALESCE(c.Score, 0)) avg_german_score
FROM Sales.Orders o
LEFT JOIN Sales.Customers c
    ON o.CustomerID = c.CustomerID
WHERE c.Country = @Country
GROUP BY c.Country

END;
GO 

EXEC fetch_german @Country = 'Germany';

-- Stored Procedure: Multiple Statements: Above in usa_details procedure

