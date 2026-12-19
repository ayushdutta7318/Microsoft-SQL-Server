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
*/

