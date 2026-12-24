/*
1. What is an Index in SQL Server?

An index is a database structure that helps SQL Server find and retrieve data faster without scanning every row of a table.

Think of an index like the index at the back of a book.

HEAP STRUCTURE:
1. What is a Heap in SQL Server?

A Heap is a table that does not have a clustered index.

In a heap, data rows are stored without being organized by a clustered index key.

2. Example
CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Salary INT
);

This table is initially a Heap because no clustered index has been created.

3. Key Characteristics
--No Clustered Index: Rows are not organized by a clustered index key.
--Physical Storage: Data is stored in 8 KB data pages.
--Nonclustered Indexes: A heap can still have nonclustered indexes.
--Data Retrieval: Without a suitable index, SQL Server may perform a Table Scan (heap scan) to find records.


BALANCE TREE: in notes


SYNTAX:
CREATE INDEX IndexName
ON TableName (ColumnName);

Clustered  index is automatically created on primary key
*/
USE SalesDB;
--1.

SELECT
*
INTO Sales.DBCustomers
FROM Sales.Customers;

--2.
CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers (CustomerID);

--NOTE: only 1 clustered idx can be created per table
CREATE CLUSTERED INDEX idx_DB_Customers_FirstName
ON Sales.DBCustomers (FirstName)

--2. let's drop existing cluster index
DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers

--3. let's stick with customerID idx
DROP INDEX idx_DB_Customers_FirstName ON Sales.DBCustomers 

--4. create non clustered index on lastname
CREATE INDEX idx_DBCustomers_LastName 
ON Sales.DBCustomers (LastName)

--5. Composite index: index with multiple columns. so far we created index onnly on 1 column
SELECT
*
FROM Sales.DBCustomers
WHERE Country = 'USA' AND Score > 500;

CREATE INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers (Country, Score);

--order must be as on line # 70, first country then score, else you wont be able to use it

SELECT
*
FROM Sales.DBCustomers
WHERE Score > 500;

SELECT
*
FROM Sales.DBCustomers
WHERE Country = 'USA';

/*
If we have index on 4 coln: A B C D;
and we target directly col D, Index wont be used
*/


