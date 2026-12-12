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

--WHERE Clause: LOGICAL OPERATOR: IN, ANY, ALL, LIKE, BETWEEN, AND, OR, NOT

--IN operator: Show details of orders made by cutomers in germany
SELECT
*
FROM Sales.Orders
WHERE CustomerID IN (1,4);

SELECT
*
FROM Sales.Customers
WHERE Country = 'Germany';

--above is bad solution bcz its not dynamic
SELECT
*
FROM Sales.Orders
WHERE CustomerID IN
	(
	SELECT CustomerID
	FROM Sales.Customers WHERE Country = 'Germany'
);
--Here we also learned to use subquery to extract data from 2 tables

-- ANY, ALL operator:
--Find female employees whose salaries are greater than the salaries of any male employees

SELECT
	*
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ANY (SELECT 
					Salary
			      FROM Sales.Employees 
				  WHERE Gender = 'M');

--ALL is used to check if the condition is satisfied for all

--NON-CORELATED and CO RELATED subqueries

--1. Co related SubQueries: Show all customer details and find the total orders of each customer
SELECT
	CustomerID,
	COUNT(*) total_orders
FROM Sales.Orders
GROUP BY CustomerID;

--aliter
SELECT --Main Query
	*,
	(SELECT COUNT(*) FROM Sales.Orders o WHERE o.CustomerID = c.CustomerID) total_orders --Subquery
FROM Sales.Customers c;

/*
Difference between Corelated and Non corelated:
Non-Correlated Subquery vs Correlated Subquery

Category		Non-Correlated Subquery												Correlated Subquery

Definition		Subquery is independent of the main query							Subquery is dependent on the main query
Execution		Executed once and its result is used by the main query				Executed for each row processed by the main query
				Can be executed	on its own											Can't be executed on its own
Easy to use		Easier to read														Harder to read and more complex
Performance		Executed only once leads to better performance						Executed multiple times leads to bad performance
Usage			Static Comparisons, Filtering with Constants						Row-by-Row Comparisons, Dynamic Filtering
*/

--EXISTS Operator WHERE Clause (Corelated subquery): Show details of orders made by cutomers in germany
SELECT
*
FROM Sales.Orders o
WHERE EXISTS 
	(SELECT 
		1
     FROM Sales.Customers c WHERE Country = 'Germany' AND c.CustomerID = o.CustomerID);


