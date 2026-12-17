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