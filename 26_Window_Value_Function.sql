/*
Window Value Functions: helps access value from another row.

month				sales
jan					23
feb					64	
mar					435	
apr					343
may					123

1. LAG(): fetch value from previous row of the current row
2. LEAD(): fetch value from next of the current row
3. FIRST_VALUE(): fetch first value wrt current row
4. LAST_VALUE(): fetch last value wrt current row

NOTE: 1. LEAD(expression, offset, default) (same for LAG()) PARTITION BY is optional, ORDER BY is a must and FRAME is not allowed. Expression can be any datatype
	  default returns the default value if lag or lead value is not available. OFFSET: how many wrt current row lead or lag is required

	  2. FIRST_VALUE(expression): PARTITION BY optional, ORDER BY is a must. FRAME allowed. (same for LAST_VALUE()).
*/

USE SalesDB;

SELECT
*,
Sales,
LEAD(Sales) OVER(ORDER BY MONTH(OrderDate)) lead_sales,
LAG(Sales) OVER(ORDER BY MONTH(OrderDate)) lag_sales,
LEAD(Sales, 2, 0) OVER(ORDER BY MONTH(OrderDate)) l_expr,
LAG(Sales, 2, 0) OVER(ORDER BY MONTH(OrderDate)) l_expr
FROM Sales.Orders;

-- Analyze the month-over-month performance by finding the percentage change
-- in sales between the current and previous months

SELECT
*,
ABS(ROUND(CAST((prev_month_sales - m_sales)*100/prev_month_sales AS FLOAT), 2)) [mom_change_%]
FROM (
	SELECT
		MONTH(OrderDate) month_sales,
		SUM(Sales) m_sales,
		LAG(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate)) prev_month_sales
		FROM Sales.Orders
	GROUP BY MONTH(OrderDate)
)t

-- In order to analyze customer loyalty,
-- rank customers based on the average days between their orders

SELECT
CustomerID,
AVG(ABS(DATEDIFF(DAY,pr_day, curr_date))) AS avg_d_diff
FROM(
	SELECT
		OrderID,
		CustomerID,
		OrderDate curr_date,
		LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) pr_day
	FROM Sales.Orders
)t GROUP BY CustomerID

--ALITER:

SELECT
CustomerID,
COALESCE(AVG(d_diff), 0) avg_day ,
DENSE_RANK() OVER(ORDER BY COALESCE(AVG(d_diff), 1000000)) rank_customer
FROM
(
	SELECT
		OrderID,
		CustomerID,
		OrderDate curr_date,
		LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) pr_day,
		ABS(DATEDIFF(DAY, OrderDate, LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate))) d_diff
	FROM Sales.Orders
)t GROUP BY CustomerID;


/*
FIRST_VALUE and LAST_VALUE: Here frame will be important
*/

--find lowest and highest sales for each product. Also compare current sales with lowest sales


SELECT
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) lowest_sales,
	LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) highest_sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) highest_sales, --ALITER for highest sales
	MIN(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) lowest_sales, -- ALITER
	MAX(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) highest_sales, -- ALITER
	Sales - FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) diff_sales
FROM Sales.Orders

--above can be solved by using 3 different functions: see above