/*
Window RANK fn:

1. Integer based ranking: SQL Assigns integer to each row while ranking, rank starts from 1 to n. This is called Top/Bottom N Analysis
Functions include: RANK(), ROW_NUMBER(), DENSE_RANK(), NTILE().
2. Percentage based ranking: Assigns rank as fractions: eg: 0, 0.25, 0.50, 0.75, 1.0. This is called Distribution analysis.
Functions include: CUME_DIST(), PERCENT_RANK()

SYNTAX:
Eg: RANK(): RANK() OVER(PARTITION BY col_1 ORDER BY col_2)

1. ROW_NUMBER(): doesnt handle ties: eg. if 2 rows have same value, rank is still diff.
2. RANK(): if rows have same value: Rank is same, but the next rank sis as per the number of row
3. DENSE_RANK(): handles ties, but doesnt leave gaps like RANK()
*/

USE SalesDB;

SELECT
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(ORDER BY Sales DESC) s_rank,
	RANK() OVER(ORDER BY Sales DESC) s_rank1,
	DENSE_RANK() OVER(ORDER BY Sales DESC) ds_rank
FROM Sales.Orders;

--find top sales for each product
SELECT
*
FROM
(
	SELECT
		OrderID,
		ProductID,
		Sales,
		ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) p_rank
	FROM Sales.Orders
)t WHERE p_rank = 1;

--find lowest 2 customers based on sales
--my solution
--NOTE: When using GROUP BY with window fn, DON'T use PARTITION BY
SELECT
	CustomerID,
	SUM(Sales) t_sales,
	ROW_NUMBER() OVER(ORDER BY SUM(Sales) DESC) c_rank
FROM Sales.Orders
GROUP BY CustomerID;

--instructor solution
SELECT
	CustomerID,
	SUM(Sales) t_sales
FROM Sales.Orders
GROUP BY CustomerID 
ORDER BY SUM(Sales) DESC;

--assign unique ids to order archive table
SELECT
ROW_NUMBER() OVER(ORDER BY OrderID) s_id,
OrderID,
Sales
FROM Sales.OrdersArchive;

--NOTE: We can use it in paginating: dividing data into smaller chunks

--Identify duplicates
SELECT
*
FROM
(
	SELECT
		ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
		*
	FROM Sales.OrdersArchive
)t WHERE rn = 1;

--NTILE(n): divides data into bucket size: bucket size = total_rows/integer(n)
SELECT
OrderID,
Sales,
NTILE(1) OVER(ORDER BY Sales DESC) bucket_rank_1,
NTILE(2) OVER(ORDER BY Sales DESC) bucket_rank_2,
NTILE(3) OVER(ORDER BY Sales DESC) bucket_rank_3
FROM Sales.Orders;

/*
Use cases: 
as data analyst: Data segmentation: dividing data into different chunks based on criteria
as data engineer: Equilizing load processing
*/

--Segment data into high, medium and low sales

SELECT 
*,
CASE bucket_rank
	WHEN 1 THEN 'High'
	WHEN 2 THEN 'Medium'
	WHEN 3 THEN 'Low'
END SalesSegmentation
FROM
(
	SELECT
		OrderID,
		Sales,
		NTILE(3) OVER(ORDER BY Sales DESC) bucket_rank
	FROM Sales.Orders
)t

/*
Equilizing Load Processing: 
Data equalization means making data from different sources consistent and comparable before analysis. It usually includes:

Standardizing formats, such as dates and currencies
Converting units, such as pounds to kilograms
Handling missing values
Removing duplicates
Normalizing text, such as “USA” and “United States”
Scaling numeric values when needed

Example: If one system stores dates as DD-MM-YYYY and another as MM-DD-YYYY, equalization converts both into one standard format.
*/

--dividie orders into 2 grps for export
SELECT
NTILE(2) OVER(ORDER BY OrderID) n_rank,
*
FROM Sales.Orders;

/*
Percentage method:

1. Cumulative distribution: CUME_DIST = position nr/number of rows.
Eg:
Sales		Dist
100			0.2	
80			0.6 -> (tie rule: postion nr = last occurence of same value)
80			0.6
50			0.8
30			1.0


2. PERCENT_RANK(): PERCENT_RANK = (position nr -1)/(total_rows -1)
Sales		Dist
100			0	
80			0.25 -> (tie rule: postion nr = first occurence of same value)
80			0.50
50			0.75
30			1.0
*/

-- find the products that fall in the first 40% of the prices
SELECT
*
FROM (
	SELECT
		Product,
		Price,
		CUME_DIST() OVER(ORDER BY Price DESC) cd_rank
	FROM Sales.Products
)t WHERE cd_rank <=0.4;

--NOTE: Frame is not allowed in window ranking functions. 
--NOTE: Only NTILE(n) has an expression
