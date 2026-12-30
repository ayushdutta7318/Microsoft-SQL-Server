/*
Types of Joins in SQL Server Execution Plans

SQL Server primarily uses three physical join operators to combine data from multiple tables.

Nested Loops Join
Hash Match Join
Merge Join


1. Nested Loops Join

A Nested Loops Join compares rows from one input with matching rows from another input.

How it works:

Reads a row from the outer input.
Searches for matching rows in the inner input.
Repeats for each outer row.

Best for: Small input datasets, especially when the inner table has a suitable index.

2. Hash Match Join

A Hash Match Join uses a hash table to find matching rows.

How it works:

Reads one input and builds a hash table in memory.
Reads the other input.
Uses hash values to locate potential matches.
Checks the join condition and returns matching rows.

Best for: Large, unsorted datasets, especially equality joins.

Note: Hash joins may spill to tempdb if insufficient memory is available.

3. Merge Join

A Merge Join combines two inputs that are sorted by their join keys.

How it works:

Reads both sorted inputs.
Compares their join keys.
Advances through the inputs to find matching rows.
*/

USE SalesDB;

SELECT
	p.Product,
	SUM(o.Sales) total_sales
FROM Sales.Orders o
JOIN Sales.Products p
	ON o.ProductID = p.ProductID
GROUP BY Product;

CREATE CLUSTERED COLUMNSTORE INDEX idx_Sales_Orders
ON Sales.Orders;

CREATE CLUSTERED COLUMNSTORE INDEX idx_Sales_Products
ON Sales.Products;

/*
SQL Hints: Commands you to add to a query to force the database to run it in a specific way for better performance.
*/

SELECT
	p.Product,
	SUM(o.Sales) total_sales
FROM Sales.Orders o
LEFT JOIN Sales.Products p --WITH (FORCESEEK) creates conflict: FORCESEEK asks SQL Server to use Index Seek
	ON o.ProductID = p.ProductID
GROUP BY Product
OPTION (HASH JOIN);

SELECT
	p.Product,
	SUM(o.Sales) total_sales
FROM Sales.Orders o
LEFT JOIN Sales.Products p WITH (INDEX(idx_Sales_Products)) 
	ON o.ProductID = p.ProductID
GROUP BY Product;
--OPTION (HASH JOIN);

--Use Hints only if there is an emergency

/*
Indexing Strategy:

1. Dont use over indexing -> it slows down write performace, bcz index has to be changed everytime we insert, delete, update values

2. Too many indexes confuses the execution plan
*/

