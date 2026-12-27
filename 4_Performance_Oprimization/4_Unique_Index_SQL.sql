/*
1. What is a Unique Index in SQL Server?

A Unique Index is an index that prevents duplicate values in one or more columns of a table.

It ensures that every indexed key value or combination is unique.

2. Basic Syntax:

CREATE UNIQUE INDEX IndexName
ON TableName (ColumnName);

3.
Feature					Unique Index		Non-Unique Index
Duplicate values		Not allowed			Allowed
Improves searches		Yes					Yes
Enforces uniqueness		Yes					No
Common usage			Email, EmployeeID	City, Department
*/

USE SalesDB;

SELECT
*
FROM Sales.Products;

--create UNIQUE non clustered index
CREATE UNIQUE INDEX idx_Sales_Products
ON Sales.Products (Product)

INSERT INTO Sales.Products (ProductID, Product)
VALUES (106, 'Caps');

/*
Filtered Index:

Creating index on data satidfying a condition

NOTE: filtered index cannot be created on CLUSTERED and COLUMNSTORE Index
*/
SELECT
*
FROM Sales.Customers;

CREATE NONCLUSTERED INDEX idx_Customers_Country
ON Sales.Customers (Country)
WHERE Country = 'USA';







