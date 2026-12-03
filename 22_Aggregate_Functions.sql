/*
Aggregate functions: Aggregate functions perform a calculation on a group of rows and return one result.

Important Aggregate Functions

The most commonly used aggregate functions in Microsoft SQL Server are:

Function	Purpose
COUNT()		Counts rows or non-NULL values
SUM()		Calculates the total
AVG()		Calculates the average
MIN()		Finds the lowest value
MAX()		Finds the highest value
*/

USE SalesDB;

SELECT 
COUNT(*) Total_Orders, 
SUM(Sales) total_sales, 
AVG(Sales) avg_sales, 
MIN(Sales) min_sales, 
MAX(Sales) max_sales 
FROM Sales.Orders;

-- Analyze scores in customer table:
SELECT
COUNT(*) total_customers,
SUM(Score) total_score,
AVG(COALESCE(Score, 0)) avg_score,
MIN(Score) min_score,
MAX(Score) max_score
FROM Sales.Customers;

SELECT * FROM Sales.Customers;
