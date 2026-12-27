/*
EXECUTION PLAN:

1. What is an Execution Plan in SQL Server?
An Execution Plan is a roadmap that shows how SQL Server executes a SQL query to retrieve or modify data.

It helps us understand:

How SQL Server accesses data.
Which indexes are used.
How tables are joined.
Which operations consume the most resources.


Type						Description
Estimated Execution Plan	Shows the plan without executing the query
Actual Execution Plan		Executes the query and includes runtime information, such as actual row counts

Estimated and Actual Plan must be same else results in poor performance bcz it cannot identify correct indexes
*/

USE SalesDB;

SELECT
*
FROM Sales.Orders;

/*
1. What is an Index Scan in SQL Server?

An Index Scan is an operation where SQL Server reads an entire index or a portion of it to find or process data.

Instead of directly navigating to specific matching values, SQL Server scans index entries.

2. Practical Example

Suppose your Employees table contains 100,000 records.

You have an index:

CREATE NONCLUSTERED INDEX IX_Salary
ON Employees(Salary);

Now execute:

SELECT Salary
FROM Employees
WHERE Salary > 1000;

If most employees earn more than 1000, SQL Server might choose an Index Scan.

Why?

Because reading a large portion of the index may be more efficient than performing many individual lookups.
*/

-- Execution Plan: Heap V/S Clustered Index