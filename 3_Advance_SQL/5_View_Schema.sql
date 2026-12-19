/*
Assigning schema to the view
*/

USE SalesDB;

DROP VIEW IF EXISTS Sales.v_month;
GO
CREATE VIEW Sales.v_month AS
(
	SELECT
		MONTH(OrderDate) m_name,
		SUM(Sales) s_month,
		COUNT(OrderID) order_month,
		SUM(Quantity) s_quant
	FROM Sales.Orders
	GROUP BY MONTH(OrderDate)
)
GO

SELECT 
*
FROM Sales.v_month;

/*
How View Works behind the scenes: notes

use case: hide complexity of a query
*/

--TASK: Provide view that combines details from orders, products, customers, and employees

DROP VIEW IF EXISTS Sales.sales_view;
GO
CREATE VIEW Sales.sales_view AS
SELECT
	o.OrderID,
	o.OrderDate,
	o.Sales,
	o.Quantity,
	p.Product,
	c.CustomerID,
	c.Score,
	c.Country,
	c.FirstName CustomerName,
	e.FirstName EmployeeName,
	e.Gender,
	e.Department
FROM Sales.Orders o
LEFT JOIN Sales.Products p
	ON p.ProductID = o.ProductID
LEFT JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Employees e
	ON o.SalesPersonID = e.EmployeeID

GO

SELECT
*
FROM Sales.sales_view;

/*
use case: data security
we can hide coln and row
*/

--SQL TASK

--Provide a view for the EU Sales Team that combines details from all tables and excludes data related to the USA.

DROP VIEW IF EXISTS Sales.customer_germany;
GO
CREATE VIEW Sales.customer_germany AS
(
SELECT
	o.OrderID,
	o.OrderDate,
	c.CustomerID,
	c.Country,
	p.Product,
	e.FirstName employee_name
FROM Sales.Orders o
LEFT JOIN Sales.Customers c
	ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products p
	ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees e
	ON o.SalesPersonID = e.EmployeeID
WHERE c.Country != 'USA'
)
GO


SELECT
*
FROM Sales.customer_germany;

/*
use case: cconvert in different languages

use case: data mart in data warehouse:
A Data Mart is a smaller, specialized part of a Data Warehouse that contains data related to a specific department, team, or business function.
*/

