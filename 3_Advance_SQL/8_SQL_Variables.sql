/*
What is a Variable in SQL Server?

A variable is a named temporary storage location used to hold a value while executing SQL code.

Variables can store values such as numbers, text, and dates.

SYNTAX:

DECLARE @VariableName DataType;
2. Example


DECLARE @Age INT;
 
SET @Age = 25;
 
SELECT @Age;
*/
USE SalesDB;

-- PRINT in SQL
PRINT 'hello world';

DROP PROCEDURE IF EXISTS fetch_usa_details;
GO
CREATE PROCEDURE fetch_usa_details @Country VARCHAR(50)
AS
BEGIN
    DECLARE @total_customer INT, @avg_score FLOAT;

--Data Cleaning
IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
BEGIN
    PRINT('Updating the null value to 0')

    UPDATE Sales.Customers
    SET Score = 0
    WHERE Score IS NULL AND Country = @Country;
END

ELSE
BEGIN
    PRINT 'Nothing Found to update'
END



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

EXEC fetch_usa_details @Country = 'USA';

SELECT
*
FROM Sales.Customers;

UPDATE Sales.Customers
SET Score = NULL
WHERE Score = 0;