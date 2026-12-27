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


--INDEX MANAGEMENT:

--List all the indexes on a specific table: sp_helpindex is a special stored procedure in sql server
sp_helpindex 'Sales.DBCustomers';

--PRIMARY is the name of filegroup where data is stored

--Index Monitoring: Sys is a system schema where meta data of tables, views and indexes are stored
SELECT
idx.object_id,
idx.name AS index_name,
idx.type_desc AS index_type,
is_primary_key AS is_primary_key,
is_unique AS is_unique,
is_disabled,
tbl.name AS table_name,
s.user_seeks,
s.user_scans,
s.user_lookups,
s.user_updates,
COALESCE(s.last_user_seek, s.last_user_scan) last_update
FROM sys.indexes idx
JOIN sys.tables tbl
ON idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
ON s.object_id = idx.object_id
AND s.index_id = idx.index_id;

SELECT
*
FROM sys.dm_db_index_usage_stats;

SELECT
*
FROM Sales.Products
WHERE Product = 'Caps';

--monitor missing index recommendations from DB:
SELECT * FROM sys.dm_db_missing_index_details;

--monitor duplicate indexes:
SELECT
idx.object_id,
idx.name AS index_name,
idx.type_desc AS index_type,
is_primary_key AS is_primary_key,
is_unique AS is_unique,
is_disabled,
tbl.name AS table_name,
col.name AS index_column,
COUNT(*) OVER (PARTITION BY tbl.name, col.name) ColumnCount
FROM sys.indexes idx
JOIN sys.tables tbl
ON idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
ON s.object_id = idx.object_id
AND s.index_id = idx.index_id
JOIN sys.index_columns ic
ON ic.object_id = idx.object_id
JOIN sys.columns col
ON col.object_id = idx.object_id
--ORDER BY tbl.name, col.name;
ORDER BY ColumnCount;

--Updating Statistics: Table scan, index scan and table seek are 3 ways to create execution plan (later), ie load data:
SELECT
    SCHEMA_NAME(t.schema_id) AS SchemaName,
    t.name AS TableName,
    s.name AS StatisticName,
    sp.last_updated AS LastUpdate,
    DATEDIFF(day, sp.last_updated, GETDATE()) AS LastUpdatedDay,
    sp.rows AS 'Rows',
    sp.modification_counter AS ModificationsSinceLastUpdate
FROM sys.stats AS s
JOIN sys.tables t
ON s.object_id = t.object_id
CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) AS sp
ORDER BY sp.modification_counter DESC;

UPDATE STATISTICS Sales.DBCustomers _WA_Sys_00000005_0697FACD;

EXEC sp_updatestats;

/*
We can update stats after:

1. migrating data

2. on weekends

*/

-- Index Fragmentation:

/*
Unused spaces in data pages

data pages are out of order


There are 2 methods of Index fragmentations:

1. Reorganize: Defragments leaf nodes to keep them sorted. its a light operation

2. Rebuild: Recreates index from scratch. Heavy Ooperation
*/

SELECT 
*
FROM sys.dm_db_index_physical_stats (DB_ID(), NULL, NULL, NULL, 'LIMITED');

--Defragment only when avg_fragmentation_in_percent is <= 10%.

--How to defragment

SELECT
    tbl.name AS TableName,
    idx.name AS IndexName,
    s.avg_fragmentation_in_percent,
    s.page_count
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') AS s
INNER JOIN sys.tables tbl
    ON s.object_id = tbl.object_id
INNER JOIN sys.indexes AS idx
    ON idx.object_id = s.object_id
    AND idx.index_id = s.index_id
ORDER BY s.avg_fragmentation_in_percent DESC;

--let's say, we have to defragment on DBCustomers

ALTER INDEX idx_DBCustomers_CountryScore ON Sales.DBCustomers REORGANIZE;

--Or
ALTER INDEX idx_DBCustomer_FirstName ON Sales.DBCustomers REORGANIZE;

--Aliter By Rebuild
ALTER INDEX idx_DBCustomers_CountryScore ON Sales.DBCustomers REBUILD;




