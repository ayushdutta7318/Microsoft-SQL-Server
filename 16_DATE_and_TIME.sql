-- DATE and TIME
USE SalesDB;

SELECT * FROM Sales.Orders;
SELECT OrderID, OrderDate, ShipDate, CreationTime FROM Sales.Orders;

-- We can hardcode time or current time as well
SELECT OrderID, OrderDate, ShipDate, '2026-11-28' AS HardcodedDate, GETDATE() AS Today FROM Sales.Orders;

/*
Date & Time Functions
1. Part Extraction
DAY
MONTH
YEAR
DATEPART
DATENAME
DATETRUNC
EOMONTH

2. Format & Casting
FORMAT
CONVERT
CAST

3. Calculations
DATEADD
DATEDIFF

4. Validation
ISDATE
*/

SELECT OrderID, CreationTime, YEAR(CreationTime) AS Year_of_Order FROM Sales.Orders;
SELECT OrderID, CreationTime, MONTH(CreationTime) AS Month_of_Order FROM Sales.Orders;
SELECT OrderID, CreationTime, DAY(CreationTime) AS Day_of_Order FROM Sales.Orders;

-- DATEPART(): Specific part of date extraction:
SELECT OrderID, CreationTime, DATEPART(YEAR, CreationTime) AS Year_of_order FROM Sales.Orders;
SELECT OrderID, CreationTime, DATEPART(MONTH, CreationTime) AS month_of_order FROM Sales.Orders;
SELECT OrderID, CreationTime, DATEPART(DAY, CreationTime) AS Day_of_order FROM Sales.Orders;
SELECT OrderID, CreationTime, DATEPART(QUARTER, CreationTime) AS quarter_order FROM Sales.Orders;
SELECT OrderID, CreationTime, DATENAME(MONTH, CreationTime) AS name_order FROM Sales.Orders;
SELECT OrderID, CreationTime, DATENAME(WEEKDAY, CreationTime) AS day_name FROM Sales.Orders;

--DATETRUNC(part, date): Resets the sec, min, hrs, date, month
SELECT OrderId, CreationTime, DATETRUNC(YEAR, CreationTime) AS trunc_year FROM Sales.Orders;
SELECT OrderID, CreationTime, DATETRUNC(MONTH, CreationTime) AS trunc_month FROM Sales.Orders;
SELECT OrderID, CreationTime, DATETRUNC(DAY, CreationTime) AS trunc_date FROM Sales.Orders;

-- EOMONTH() - Returns end date of the month, eg 30, 31, 28
SELECT OrderID, CreationTime, EOMONTH(CreationTime) AS End_of_month FROM Sales.Orders;

-- How Many orders were placed each year?
SELECT YEAR(OrderDate) AS Yr, COUNT(*) AS Numoforder FROM Sales.Orders GROUP BY YEAR(OrderDate);

-- Show orders placed in the month of feb
SELECT DATENAME(MONTH, OrderDate) AS month_name, SUM(Sales) AS total_sales_feb FROM Sales.Orders WHERE MONTH(OrderDate) = 2 GROUP BY DATENAME(MONTH, OrderDate);