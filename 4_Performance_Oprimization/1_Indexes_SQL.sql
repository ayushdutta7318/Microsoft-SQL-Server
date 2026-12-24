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
*/

