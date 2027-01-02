/*
1. What is Table Partitioning in SQL Server?
Table Partitioning is a technique used to divide a large table into smaller, manageable sections called partitions.

Each partition stores a portion of the table's data based on a specific column, such as a date or ID.

Important: All partitions belong to the same logical table.

2. Practical Example
Suppose your Sales.Orders table contains 10 million records from 2023 to 2026.

You can partition the table based on OrderDate.

Partition		Data
Partition 1		Orders before 2024
Partition 2		Orders from 2024
Partition 3		Orders from 2025
Partition 4		Orders from 2026
*/
USE SalesDB;
--Step 1: create partition function:
CREATE PARTITION FUNCTION PartitionByYear (DATE)
AS RANGE LEFT FOR VALUES ('2023-12-31', '2024-12-31', '2025-12-31');

--Step 2: Check Sys schema which contains all fn
SELECT
*
FROM sys.partition_functions;

--Step 3: Build Filegroup: logical container of 1 or more data file
ALTER DATABASE SalesDB ADD FILEGROUP FG_2023;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026;

--Note: we can remove file group
ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2024;

--list of all file groups
SELECT
*
FROM sys.filegroups
WHERE type = 'FG';

--Step 4: Create Data files: data files contains actual data and will be in storage of Database.
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2023, --logical name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2023.ndf'
) TO FILEGROUP FG_2023;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2024_02,
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2024.ndf'
) TO FILEGROUP FG_2024;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2025_02,
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2025.ndf'
)TO FILEGROUP FG_2025;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2026,
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2026.ndf'
) TO FILEGROUP FG_2026;

--Check from meta data:
SELECT
    fg.name AS FilegroupName,
    mf.name AS LogicalFileName,
    mf.physical_name AS PhysicalFilePath,
    mf.size / 128 AS SizeInMB
FROM
    sys.filegroups fg
JOIN
    sys.master_files mf
    ON fg.data_space_id = mf.data_space_id
WHERE
    mf.database_id = DB_ID('SalesDB');

--Step 5: Define Partition Schema
/*
What is the Purpose of a Partition Scheme?
A Partition Scheme tells SQL Server where to physically store each partition of a table.

It maps partitions created by a Partition Function to specific Filegroups.
*/

CREATE PARTITION SCHEME SchemePartitionByYear
AS PARTITION PartitionByYear
TO (FG_2023, FG_2024, FG_2025, FG_2026);

-- Check: Query lists all Partition Schemes

SELECT
    ps.name AS PartitionSchemeName,
    pf.name AS PartitionFunctionName,
    ds.destination_id AS PartitionNumber,
    fg.name AS FilegroupName
FROM sys.partition_schemes ps
JOIN sys.partition_functions pf
    ON ps.function_id = pf.function_id
JOIN sys.destination_data_spaces ds
    ON ps.data_space_id = ds.partition_scheme_id
JOIN sys.filegroups fg
    ON ds.data_space_id = fg.data_space_id;

--Step 6: create partitioned table
CREATE TABLE Sales.Orders_Partitioned
(
    OrderID INT,
    OrderDate DATE,
    Sales INT
) ON SchemePartitionByYear (OrderDate)

-- Step 7: Insert Data
INSERT INTO Sales.Orders_Partitioned (OrderID, OrderDate, Sales)
VALUES (1, '2023-05-15', 100)

INSERT INTO Sales.Orders_Partitioned (OrderID, OrderDate, Sales)
VALUES (1, '2024-03-07', 201)

INSERT INTO Sales.Orders_Partitioned (OrderID, OrderDate, Sales)
VALUES (1, '2025-07-12', 250)

INSERT INTO Sales.Orders_Partitioned (OrderID, OrderDate, Sales)
VALUES (1, '2026-12-01', 105)

--check from meta data:
SELECT
    p.partition_number AS PartitionNumber,
    f.name AS PartitionFilegroup,
    p.rows AS NumberOfRows
FROM sys.partitions p
JOIN sys.destination_data_spaces dds
    ON p.partition_number = dds.destination_id
JOIN sys.filegroups f
    ON dds.data_space_id = f.data_space_id
WHERE OBJECT_NAME(p.object_id) = 'Orders_Partitioned';


-- Comparing Execution Plan for partioned table v/s no partitioned table:
SELECT
*
INTO Sales.Orders_NoPartition
FROM Sales.Orders_Partitioned;

--compare execution plan
--1. partitioned table

SELECT
*
FROM Sales.Orders_Partitioned
WHERE OrderDate = '2026-12-01';--actual rows read = 1

--2. no partitioned table
SELECT
*
FROM Sales.Orders_NoPartition
WHERE OrderDate = '2026-12-01';--actual rows read = 4

--Performance inprovement tips:

/*
1. Dont fetch all columns

2. Avoid unnecessary DISTINCT and ORDER BY

3. Limit number of rows by using TOP.

4. Create non clustered index for where clause

5. Avoid using functions in where clause, we can use LIKE

6. Avoid using leading wildcards in LIKE.

7. Use INNER JOIN when possible.

8. Index the column in ON clause in JOINS

9. Filter before joining (Use SUBQUERY)
*/


