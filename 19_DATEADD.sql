USE SalesDB;

/*
DATEADD(): add days, months years
SYNTAX: DATEADD(part, interval, date)
*/

SELECT OrderID, OrderDate, DATEADD(DAY, 3, OrderDate) AS three_days_later FROM Sales.Orders;
SELECT OrderID, OrderDate, DATEADD(MONTH, 3, OrderDate) AS three_months_later FROM Sales.Orders;
SELECT OrderID, OrderDate, DATEADD(YEAR, 3, OrderDate) AS three_years_later FROM Sales.Orders;
SELECT OrderID, OrderDate, DATEADD(DAY, -10, OrderDate) AS ten_days_earlier FROM Sales.Orders;

/*
DATEDIFF(): calculates diff. in dates
SYNTAX: DATEDIFF(part, start_date, end_date)
*/

SELECT OrderDate, ShipDate, DATEDIFF(DAY, OrderDate, ShipDate) AS [Diff date] FROM Sales.Orders;

SELECT * FROM Sales.Employees;

--Calc. age of employees
SELECT BirthDate, DATEDIFF(YEAR, BirthDate, CAST(GETDATE() AS DATE)) AS [Employee Age] FROM Sales.Employees;

-- Calc avg ship date for each month
SELECT DATENAME(MONTH, OrderDate) AS Months, AVG(DATEDIFF(DAY, OrderDate, ShipDate)) AS [Avg ship duration] FROM Sales.Orders GROUP BY DATENAME(MONTH, OrderDate);

-- calc time diff between current and prev order.
SELECT OrderID, OrderDate, LAG(OrderDate) OVER (ORDER BY OrderDate) AS prev_order, DATEDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) AS Date_diff FROM Sales.Orders;

-- ISDATE(): Date Validation
SELECT '123' AS num, ISDATE('123') AS is_date;
SELECT ISDATE('2026-11-28') AS is_date;


SELECT OrderDate, ISDATE(OrderDate) AS validate_date, 
CASE WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS DATE)
END NewOrderDate
FROM
(
SELECT '2025-01-05' AS OrderDate UNION
SELECT '2025-08-21' UNION
SELECT '2025-09-01' UNION
SELECT '2025-03'
)t

-- 't' is a table alias