/*
Window Aggregate fn:
Eg: AVG(Sales) OVER(PARTITION BY product_id ORDER BY Sales): note: both PARTITION and ORDER BY are optional
General fn: aagr_fn_name(col_name) OVER(clause_1 col_1 clause_2 col2)

COUNT()
AVG()
SUM()
MIN()
MAX()

1.note: COUNT(1) = COUNT(*)

NOTE: if we have COUNT(*) all rows will be counted irrespective of NULL value, but if we write COUNT(col_name), NULL will be ignored
*/

USE SalesDB;

SELECT * FROM Sales.Orders;

SELECT 
ProductID,
COUNT(Sales) OVER(PARTITION BY ProductID) total_count_by_product
FROM Sales.Orders;

SELECT 
ProductID,
COUNT(*) OVER(PARTITION BY ProductID) total_count_by_product
FROM Sales.Orders;

--Find total orders as per products
SELECT
ProductID,
OrderID,
COUNT(*) OVER(PARTITION BY ProductID) total_orders
FROM Sales.Orders;

--count total orders
SELECT 
OrderID, OrderDate,
COUNT(*) OVER() total_orders
FROM Sales.Orders;

--count totoal order for each customer
SELECT 
OrderID,
OrderDate,
CustomerID,
COUNT(*) OVER() total_orders,
COUNT(*) OVER(PARTITION BY CustomerID) order_by_customer
FROM Sales.Orders;

--USE case: COUNT() is used for group wise analysis

-- Find the total number of Customers
-- Additionally provide All customers Details
SELECT 
*,
COUNT(*) OVER() total_customers,
COUNT(Score) OVER() total_score_count,
COUNT(Country) OVER() total_country
FROM Sales.Customers;

--COUNT() can be used to identify duplicates in data
SELECT 
OrderID,
COUNT(*) OVER(PARTITION BY OrderID) orderid_count
FROM Sales.Orders;

SELECT *
FROM
(
	SELECT 
		OrderID,
		COUNT(*) OVER(PARTITION BY OrderID) orderid_count
	FROM Sales.OrdersArchive
)t WHERE orderid_count > 1;

/*
Use cases of COUNT():
#1 Overall Analysis

#2 Category Analysis

#3 Quality Checks: Identify NULLs

#4 Quality Checks: Identify Duplicates
*/

/*
SUM() Fn: 
*/

-- Find total sales for each product

SELECT
	ProductID,
	OrderID,
	OrderDate,
	SUM(Sales) OVER() t_sales,
	SUM(Sales) OVER(PARTITION BY ProductID) t_sales_product
FROM Sales.Orders

--find percentage contributiuon of each product sales to total sales
SELECT
	SUM(Sales) OVER() t_sales,
	SUM(Sales) OVER(PARTITION BY ProductID) p_sales,
	ROUND(
		CAST(SUM(Sales) OVER(PARTITION BY ProductID) * 100 AS FLOAT)/NULLIF(SUM(Sales) OVER(), 0)
		, 2) [contibution_sales (%)]
FROM Sales.Orders

--Aliter
SELECT
	ProductID,
	SUM(Sales) OVER() t_sales,
	ROUND(CAST(Sales AS FLOAT) * 100 / SUM(Sales) OVER(), 2) contribution_sales
FROM Sales.Orders;

/*
AVG()
*/

--find avg sales for each product

	
SELECT
	ProductID, OrderID, OrderDate,
	AVG(NULLIF(Sales, 0)) OVER() a_sales,
	AVG(NULLIF(Sales, 0)) OVER(PARTITION BY ProductID) avg_sales
FROM Sales.Orders

--find avg scores of custromer and show customerid and lastname
SELECT 
	CustomerID,
	LastName,
	AVG(ISNULL(Score, 0)) OVER() avg_score
FROM Sales.Customers;

--ALITER
SELECT 
	CustomerID,
	LastName,
	AVG(COALESCE(Score, 0)) OVER() avg_score
FROM Sales.Customers;

--Find all orders where sales is higher than avg_sales across all orders
SELECT
	Sales,
	a_sales
	FROM(
		SELECT
			Sales,
			AVG(COALESCE(Sales, 0)) OVER() a_sales
		FROM Sales.Orders
)t WHERE Sales > a_sales;

/*
MIN() and MAX()
*/

--find min and max sales sales for each product
SELECT
OrderID,
OrderDate,
ProductID,
MIN(COALESCE(Sales, 0)) OVER(PARTITION BY ProductID) min_sales,
MAX(COALESCE(Sales, 0)) OVER(PARTITION BY ProductID) Max_sales
FROM Sales.Orders;

--show employees with highest salaries
SELECT
	FirstName,
	LastName,
	Salary,
	MIN(COALESCE(Salary, 0)) OVER() min_salary,
	MAX(COALESCE(Salary, 0)) OVER() max_salary
FROM Sales.Employees;

--find deviation of each sales from min and max sales
SELECT
*,
MIN(COALESCE(Sales, 0)) OVER() min_sales,
MAX(COALESCE(Sales, 0)) OVER() max_sales,
COALESCE(Sales, 0) - MIN(COALESCE(Sales, 0)) OVER() dev_min,
MAX(COALESCE(Sales, 0)) OVER() - COALESCE(Sales, 0) dev_max
FROM Sales.Orders;

/*
Use Cases:
1. Rolling and running toal: Eg: current sales with target sales
*/

-- calc. rolling avgos sales for each product
SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(COALESCE(Sales, 0)) OVER(PARTITION BY ProductID) m_avg_sales,
	AVG(COALESCE(Sales, 0)) OVER(PARTITION BY ProductID ORDER BY OrderDate) m_sales,
	AVG(CAST(COALESCE(Sales, 0) AS FLOAT)) OVER(PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) a_next
FROM Sales.Orders;