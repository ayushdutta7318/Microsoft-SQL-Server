/*
CASE STATEMENT: evaluates a list of conditions and returns a value when the first condition is met

SYNTAX:

CASE
	WHEN condition_1 THEN result_1
	WHEN condition_2 THEN result_2
	WHEN condition_3 THEN result_3
	.
	.
	.
	ELSE default_value
END

NOTE: The main purpose of CASE statement is DATA TRANSFORMATION
*/

/*
SQL TASK

Generate a report showing the total sales for each category:

High: If the sales higher than 50

Medium: If the sales between 20 and 50

Low: If the sales equal or lower than 20

Sort the result from lowest to highest.
*/

USE SalesDB;

SELECT OrderID, Sales,
CASE 
	WHEN Sales >= 50 THEN 'High'
	WHEN Sales > 20 AND Sales < 50 THEN 'Medium'
	ELSE 'Low'
END AS Sales_Category
FROM Sales.Orders
ORDER BY Sales;

-- Group by low, medium and high

SELECT Sales_Category,
SUM(Sales) AS total_sales
FROM
(
SELECT OrderId, Sales,
CASE 
	WHEN Sales >= 50 THEN 'High'
	WHEN Sales > 20 AND Sales < 50 THEN 'Medium'
	ELSE 'Low'
END AS Sales_Category
FROM Sales.Orders
)t
GROUP BY Sales_Category
ORDER BY total_sales DESC;

/*
RULES: datatype after THEN and ELSE should be same

Used in Mapping values
*/

/*
USE CASES

~ Derive New Information ~

• Categorizing Data
• Mapping Values
• Handling NULLs
• Conditional Aggregations
*/

--Retrieve gender as full text
SELECT EmployeeID,
FirstName, 
LastName, 
Gender,
CASE
	WHEN Gender = 'M' THEN 'Male'
	WHEN GENDER = 'F' THEN 'Female'
	ELSE 'N/A'
END Gender_text
FROM Sales.Employees;

--Retrive customer details with abbreviated country code
SELECT
CustomerID,
FirstName,
LastName,
Country,
CASE
	WHEN Country = 'Germany' THEN 'Ge'
	WHEN Country = 'USA' THEN 'US'
	ELSE 'N/A'
END Country_Code
FROM Sales.Customers;

-- ALITER SYNTAX:
SELECT
CustomerID,
FirstName,
LastName,
Country,
CASE Country
	WHEN 'Germany' THEN 'Ge'
	WHEN 'USA' THEN 'US'
	ELSE 'N/A'
END Country_Code
FROM Sales.Customers;

SELECT DISTINCT 
Country 
FROM Sales.Customers;

-- Handling NULL
SELECT
CustomerID,
LastName,
Score,
CASE 
	WHEN Score IS NULL THEN 0
	ELSE Score
END ScoreClean,
AVG(COALESCE(Score,0)) OVER() AvgScore
FROM Sales.Customers;

--ALITER:
SELECT
CustomerID,
LastName,
Score,
CASE 
	WHEN Score IS NULL THEN 0
	ELSE Score
END ScoreClean,
AVG(
	CASE
		WHEN Score IS NULL THEN 0
		ELSE Score
	END) 
OVER() AvgScoreClean
FROM Sales.Customers;

--Conditional Aggregation: Applying aggregate fn on subset of data that meet a specific condition

-- Count how many times each customer has made an order with sales greater than 30.

SELECT
--OrderID,
--CustomerID,
--Sales,
COUNT(
	CASE 
		WHEN Sales > 30 THEN 1
	END
) AS Sales_count_30
FROM Sales.Orders;

--ALITER
SELECT
	CustomerID,
	SUM(
		CASE 
			WHEN Sales > 30 THEN 1
			ELSE 0
		END
	) AS TotalAggregatedScore,
	COUNT(*) AS Total_Score
FROM Sales.Orders
GROUP BY CustomerID;