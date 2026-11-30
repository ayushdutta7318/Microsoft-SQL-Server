/*
WHAT IS NULL?

NULL means nothing or unknown.

NULL is not equal to anything.

NULL is not zero.
NULL is not an empty string.
NULL is not a blank space.
*/

/*
1. ISNULL: ISNULL() checks whether an expression contains NULL. If it does, ISNULL() replaces it with a specified value.
SYNTAX: ISNULL(Value, replacement) -> default replacement 'unknown'

Eg: ISNULL(ShipAddress, BillAddress), whereever there is null value for shipAdd. will be replaced by BillAdd.

2. COALESCE: COALESCE(value_1, value_2, value_3.....)
Eg: COALESCE(shipAdd., billAdd., 'N/A'): check if val_1 is null, then checks for val_2, if both val_1 and val_2 are NUll, then goes for val_3.

NOTE: One of the use cases for COALESCE is in JOIN operation of table, SORTING data. if there is a NULL keys cannot be matched.
*/

USE SalesDB;
--calc. avg scores for customers:
SELECT CustomerId, Score, COALESCE(Score, 0) score_2, 
AVG(Score) OVER() avg_score,
AVG(COALESCE(Score, 0)) OVER() avg_score_2
FROM Sales.Customers;

--NULL + 3 = NULL, NULL + 'B' = NULL

/*
Display the full name of customers in a single field by merging their first and last names, and add 10 bonus points to each customer’s score.
*/
SELECT CONCAT(FirstName, ' ', LastName) Full_Name, COALESCE(Score, 0) + 10 score_2 FROM Sales.Customers;

-- While sorting, NULLs always appear at the last.
SELECT * FROM Sales.Customers ORDER BY Score DESC;

-- Sort scores from customer table with null shoud be at the end in ascending order
SELECT * FROM Sales.Customers ORDER BY COALESCE(SCORE, 100000);

-- ALITER
SELECT
*, CASE WHEN Score IS NULL THEN 1 ELSE 0 END Flag
FROM Sales.Customers ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;

/*
NULLIF() Fn: 
Compares two expressions and returns:
NULL, if they are equal.
First Value, if they are not equal.

SYNTAX:
NULLIF(val_1, val_2)
*/

--Find sales price by dividing sales by quantity
SELECT OrderID, Quantity, Sales,
Sales / NULLIF(Quantity, 0) AS Price
FROM Sales.Orders;

/*
IS NULL expression returns boolean
IS NOT NULL does the same just the boolean value is reveresed.
*/
--Identify customers with no scores
SELECT CustomerID, Score  
FROM Sales.Customers
WHERE Score IS NULL;

--list all details for customers who have not placed any orders
SELECT * FROM Sales.Customers;
SELECT * FROM Sales.Orders;

SELECT * FROM Sales.Customers AS c
LEFT JOIN Sales.Orders AS o
ON c.CustomerID = o.CustomerID
WHERE OrderStatus IS NULL;

/*
Diff b/w null vs empty vs space.
Used in Data cleaning
*/

WITH Orders AS -- The WITH keyword is mainly used to create a Common Table Expression (CTE). A CTE is a temporary named result set that you can use in the query immediately following it.
(
SELECT 1 AS Id, 'A' AS Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, ' '
)
SELECT *, DATALENGTH(Category) CategoryLen, -- DATALENGTH() returns the number of bytes used to store an expression.
TRIM(Category) AS Policy_1,
DATALENGTH(TRIM(Category)) AS Policy_2,
COALESCE(NULLIF(TRIM(Category), ''), 'unknown') AS n_category
FROM Orders;