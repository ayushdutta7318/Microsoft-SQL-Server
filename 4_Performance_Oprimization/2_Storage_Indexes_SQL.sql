/*
STORAGE INDEX:

1. What is a Storage Index in SQL Server?

In SQL Server, storage index is not a formal index type. The term usually refers to how an index organizes and stores data.

Based on storage structure, SQL Server indexes are commonly classified into two categories:

A. Rowstore Index
B. Columnstore Index


2. Types of Storage Indexes
Feature				Rowstore Index								Columnstore Index
Storage				Stores data row by row						Stores data column by column
Best For			Transactional workloads (OLTP)				Analytical workloads (OLAP)
Data Retrieval		Efficient for retrieving specific rows		Efficient for processing large datasets
Compression			Generally less compression					Generally higher compression
Example				Banking transactions						Sales analytics
*/

--1. How ColumnStore Process Works: Visuals + Text-below
/*
How Columnstore Works Behind the Scenes

SQL Server uses three important techniques:

1. Rowgroups

SQL Server divides rows into groups called rowgroups.

Each compressed rowgroup can contain up to 1,048,576 rows.
Each column is stored separately within the rowgroup.
2. Column Compression

SQL Server compresses each column independently.

For example, repeated values like East, East, East can be stored efficiently using compression techniques.

This reduces storage and the amount of data read.

3. Column Elimination and Rowgroup Elimination

Consider:

SELECT SUM(Amount)
FROM dbo.Sales
WHERE Amount >= 50;

SQL Server can:

Read the Amount column without reading unrelated columns.
Use segment metadata, such as minimum and maximum values, to skip rowgroups that cannot match.
Process qualifying values efficiently using batch-mode execution.

In the illustration, rowgroup 2 has a maximum Amount of 40, so it can be skipped.

Result: 120

Key Takeaway

Rowstore: Efficiently retrieves complete individual rows.

Columnstore: Efficiently processes selected columns across large numbers of rows.

This makes columnstore indexes especially useful for data warehouses, reporting, and analytical queries.

SYNTAX of ColumnStore:

CREATE CLUSTERED COLUMNSTORE INDEX IndexName
ON TableName;
*/
USE SalesDB;

--1. create column store index

CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomer
ON Sales.DBCustomers;

--2. dropping prev. index as one table = one clustered index
DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers;


--3. creating nonclustered index
CREATE NONCLUSTERED COLUMNSTORE INDEX idx_DBCustomer_FirstName
ON Sales.DBCustomers (FirstName);

--4. delete prev. column store as one columnstore per table
DROP INDEX idx_DBCustomer ON Sales.DBCustomers;

/*
Previously, we studied, COLUMNSTORE compresses segment per column, so it occupies less storage than heap and ROWSTORE INDEX. lets check
*/
USE EmployeeDB;
--HEAP
SELECT
*
INTO dbo.Employees_copy
FROM dbo.Employees;

--RowStore
SELECT
*
INTO dbo.Employees_RS
FROM dbo.Employees;

CREATE CLUSTERED INDEX idx_dboEmployees_RS
ON dbo.Employees_RS (EmployeeID, PhoneNumber);

--ColumnStore
SELECT
*
INTO dbo.Employees_CS
FROM dbo.Employees;

CREATE CLUSTERED COLUMNSTORE INDEX idx_dboEmployees_CS
ON dbo.Employees_CS;