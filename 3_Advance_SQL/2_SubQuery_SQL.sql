/*
SUBQUERY: Query inside of Query.
Eg: We have been doing this with table -t alias

Types of SubQueries:
1. Based on dependencies: Co-related and non-co-related
2. Based on Results: Scalar, Row and Table
3. Based on Location/Clauses: SELECT, FROM, JOIN, WHERE

Based on Results: 
Scalar: returns only one result (1 row)
*/

--Scalar:
USE SalesDB;
SELECT
AVG(Sales) avg_sales
FROM Sales.Orders

--Row subquery: returns multiple rows, 1 coln
SELECT
CustomerID
FROM Sales.Orders;

-- Table Query
SELECT
OrderID,
OrderDate,
ProductID
FROM Sales.Orders;

--FROM SubQuery: Find products with price higher than avg price.
SELECT
Product,
Price
FROM(
	SELECT
		*,
		AVG(Price) OVER() avg_price
	FROM Sales.Products
) AS alias
WHERE Price > avg_price;

--Rank Customers based on total amount of sales
SELECT DISTINCT
*,
ROW_NUMBER() OVER(ORDER BY sales_customers DESC) r_customers
FROM
(
	SELECT
		CustomerID,
		SUM(Sales)  sales_customers
	FROM Sales.Orders
	GROUP BY CustomerID
)t

/*
How above works behind the scenes:
1. Client writes entire query
2. Query goes to DB engine
3. Subquery is excuted and stored in the cache
4. Main query is finally executed and result is fetched from Cache and returned to client.
*/

--Scalar SubQuery:Should return only one value(aggregate fn is used.) Show the product IDs, product names, prices, and the total number of orders.
SELECT
	ProductID,
	Product,
	Price,
	(SELECT COUNT(*) total_orders FROM Sales.Orders) total_orders
FROM Sales.Products;

--COUNT(*) returns 10, so it is similar to writing:
SELECT
	ProductID,
	Product,
	Price,
	10 total_orders
FROM Sales.Products;

--JOIN SubQuery: Show all customer details and find the total orders of each customer.
--MAIN Query
SELECT
*
FROM Sales.Customers c
LEFT JOIN (
SELECT DISTINCT --SUB Query
CustomerID,
COUNT(*) OVER(PARTITION BY CustomerID) c_orders
FROM Sales.Orders
) o
ON c.CustomerID = o.CustomerID;

--WHERE Caluse SubQuery:
-- Find product with price higher than avg_priceS
SELECT
*,
(SELECT AVG(Price) FROM Sales.Products) avg_price
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products);

--WHERE Clause: IN, ANY, ALL, LIKE, BETWEEN, AND, OR, NOT

