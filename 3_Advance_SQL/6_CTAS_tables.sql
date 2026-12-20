/*
Database TABLE: organized form of data in the form of row and col.

Types of table: permanent and temporary

1. Permanent table:
	a. Create/Select table: created by CREATE and INSERT command
	b. CTAS: Create table as select:

CTAS v/s View:
CTAS vs Views in Microsoft SQL Server
1. CTAS (Create Table As Select)

CTAS creates a new physical table using the results of a SELECT query.

	--Stores data physically.
	--Data does not automatically update when the source table changes.
	--Requires additional storage.

2. Views

A view is a virtual table defined by a SQL query.

--Normally does not store data physically.
--Retrieves current data from underlying tables when queried.
--Automatically reflects changes in source data.
--Stores the query definition rather than a separate copy of the data.

SYNTAX of Tables in MS SQL Server:
1. CREATE/INSERT TABLE:
	
	step 1:
	CREATE TABLE table_name(
		col_names datatype
		.
		.
		.
	)

	ste 2:
	INSERT INTO table_name 
	VALUE (1, 'ayush',....)
	.
	.
	.

2. CTAS SYNTAX:
	
	SELECT 
		column1, column2
		INTO new_table
	FROM existing_table;


NOTE: Read Transact-SQL afterwards

*/

--CTAS:
USE SalesDB;

DROP TABLE IF EXISTS Sales.monthly_order;
SELECT
	DATENAME(MONTH, OrderDate) order_month,
	COUNT(OrderID) total_orders
INTO Sales.monthly_order
FROM Sales.Orders
GROUP BY DATENAME(MONTH, OrderDate);

SELECT
*
FROM Sales.monthly_order;

/*
Physical Data Mart:


Temporary Table:
1. What is a Temporary Table in MS SQL Server?

A temporary table is a table used to store data temporarily while executing SQL queries.

--Stores intermediate results for further processing.
--Created in the tempdb system database.
--Automatically deleted when its scope or session ends.
--Commonly used in ETL processes and complex SQL queries.

SYNTAX:
1. 
	CREATE TABLE #TempOrders (
    OrderID INT,
    CustomerID INT,
    Sales DECIMAL(10,2)
);
	INSERT INTO #TempOrders
	SELECT OrderID, CustomerID, Sales
	FROM Sales.Orders;

2.
	SELECT OrderID, CustomerID, Sales
	INTO #TempOrders
	FROM Sales.Orders;
*/

SELECT
*
INTO #temp_orders
FROM Sales.Orders;

SELECT
*
FROM dbo.#temp_orders;

--from above we can delete or update whatever we want as it is a temporary table
DELETE FROM #temp_orders
WHERE OrderStatus = 'Delivered'

SELECT
*
FROM dbo.#temp_orders;

--now store above result into Sales Schema
SELECT
*
INTO Sales.orders_test
FROM dbo.#temp_orders

SELECT
*
FROM Sales.orders_test;

-- As soon as we close SSMS, temporary table is lost, hence we have assigned it to Sales Schema

--HOW Temporary tables work behind the scenes: Notes

/*
Use case of Temporary Table:

1. ETL: Extraction of real data from original table into temporary table, tranformation asper our need,
and finally load.

Feature			Subquery					CTE									TMP											CTAS					View
Storage			Memory						Memory								Disk										Disk					No Storage
Lifetime		Temporary					Temporary							Temporary									Permanent				Permanent
When Deleted	End of Query				End of Query						End of Session								DDL - DROP				DDL - DROP
Scope			Single Query				Single Query						Multiple Queries							Multiple Queries		Multiple Queries
Reusability		Limited (1 Place - 1 Query)	Limited (Multiple Places - 1 Query)	Medium (Multiple Queries During Session)	High (Multiple Queries)	High (Multiple Queries)
Up to date		always						always								never										never					always
*/

