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