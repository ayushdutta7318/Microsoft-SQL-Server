/*
Analytical Functions:

What Is an Analytical Function?

An analytical function performs a calculation across a collection of rows related to the current row.

Unlike normal aggregate functions, analytical functions usually do not reduce the number of rows in the result.

Analytical functions are also commonly called:

Window functions
Analytic functions

In Microsoft SQL Server, analytical calculations are generally created by using the OVER() clause.


GROUP BY vs Window Functions in SQL Server

The main difference is:

GROUP BY combines multiple rows into one row per group, while a window function performs calculations without removing the original rows.

WINDOW FN SYNTAX:
SELECT
column_name,
window_function(column_name) OVER (
PARTITION BY grouping_column_1, grp_col_2
ORDER BY sorting_column
) AS result_name
FROM table_name;
Main components
SQL
window_function() OVER (
PARTITION BY column_name
ORDER BY column_name
)
*/

USE SalesDB;

--with group by
SELECT
ProductID,
SUM(Sales) total_sales
FROM Sales.Orders
GROUP BY ProductID;

--with window function
SELECT
SUM(Sales) OVER() total_sales
FROM Sales.Orders;

SELECT
OrderID,
ProductID,
SUM(Sales) OVER(
PARTITION BY ProductID) total_sales
FROM Sales.Orders;

SELECT 
OrderID,
OrderDate,
ProductID,
SUM(Sales) OVER() total_sales_all,
SUM(Sales) OVER(PARTITION BY ProductID) total_sales,
SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) total_sales_status
FROM Sales.Orders;

/*
Ranking Window Functions

Ranking functions assign a number, rank or group to each row according to an order.

Function			Purpose
ROW_NUMBER()		Gives every row a unique sequential number
RANK()				Gives tied values the same rank and leaves gaps
DENSE_RANK()		Gives tied values the same rank without gaps
NTILE(n)			Divides rows into a specified number of groups

here, ORDER BY caluse is a must
*/

SELECT
OrderID,
ProductID,
Sales,
SUM(Sales) OVER(PARTITION BY ProductID) total_sales,
RANK() OVER(PARTITION BY ProductID ORDER BY Sales DESC) rank_product
FROM Sales.Orders;

SELECT
*
FROM Sales.Orders;

/*
Frame Clause in SQL Server Window Functions
A frame clause defines the exact set of rows, within a window partition, that a window function uses for the current row’s calculation.

Frame Clause in SQL Window Functions
1. What is a Frame Clause?

A frame clause defines the group of rows around the current row that a window function uses for its calculation.

The frame is evaluated separately for every row. As the current row changes, the frame may also move.

For example, a frame can represent:

All rows before the current row
The current row and previous rows
The current row and following rows
A fixed number of rows before or after the current row
Every row in the partition
2. Relationship with the Window

A window definition can be understood in three stages:

PARTITION BY divides the result into independent groups.
ORDER BY arranges rows within each group.
Frame clause selects a smaller set of rows from the ordered group.

Therefore:

Partition defines the complete group.
Frame defines the rows used for the current calculation.
A frame always exists inside a partition.

If PARTITION BY is omitted, the entire result set is treated as one partition.

3. Why ORDER BY Is Important

A frame clause is used with the ORDER BY clause inside OVER() because terms such as preceding, following, and current row require a defined row order.

The order determines:

Which rows come before the current row
Which rows come after the current row
Where the frame starts and ends

The ORDER BY used by the window function does not necessarily control the final display order of the query result.

4. General Structure of a Frame

A frame contains three main parts:

Frame type
Lower frame boundary
Upper frame boundary

Conceptually:

Frame type between lower boundary and upper boundary

The lower boundary specifies where the frame starts, while the upper boundary specifies where the frame ends.

Frame Types
5. ROWS

ROWS defines the frame using the physical positions of rows in the ordered partition.

Each row is treated as an individual row, even when multiple rows contain the same ordering value.

For example, if several orders have the same date, ROWS can still treat those orders separately according to their positions.

Main characteristic

ROWS asks:

How many physical rows before or after the current row should be included?

It is useful for:

Moving calculations
Running totals
Calculations based on a fixed number of records
Row-by-row analysis
6. RANGE

RANGE defines the frame using the values in the window’s ordering column, rather than only physical row positions.

Rows with the same ORDER BY value are considered peer rows. Peer rows may be included together in the frame.

Main characteristic

RANGE asks:

Which rows have ordering values that belong to the same logical range?

Therefore, RANGE may include more rows than ROWS when duplicate ordering values exist.

The difference becomes especially important when the ORDER BY column contains duplicate values.

Frame Boundaries
8. CURRENT ROW

CURRENT ROW refers to the row for which the window function is currently producing a result.

Its exact behaviour depends on the frame type:

With ROWS, it normally refers to the individual current row.
With RANGE, it may also represent rows having the same ordering value as the current row.
9. N PRECEDING

N PRECEDING means a specified number of rows or positions before the current row.

The letter N represents a non-negative number.

Its interpretation depends on the frame type:

With ROWS, it means a physical number of rows before the current row.
With RANGE, it relates to the ordering value or peer group behaviour supported by the database system.
10. UNBOUNDED PRECEDING

UNBOUNDED PRECEDING means the frame begins at the first row of the current partition.

It does not mean the first row of the entire table unless the entire result set forms one partition.

This boundary is commonly used for cumulative calculations because the frame begins at the start of the partition and expands as the current row changes.

11. N FOLLOWING

N FOLLOWING means a specified number of rows or positions after the current row.

With a ROWS frame, it refers to a physical number of rows following the current row.

It is useful when a calculation must include upcoming rows.

12. UNBOUNDED FOLLOWING

UNBOUNDED FOLLOWING means the frame ends at the last row of the current partition.

It is commonly used when every calculation must include all remaining rows after the current row.

Frame Direction
13. Lower Boundary

The lower boundary defines the starting point of the frame.

Possible lower boundaries include:

UNBOUNDED PRECEDING
N PRECEDING
CURRENT ROW
In valid arrangements, N FOLLOWING

The lower boundary must not logically come after the upper boundary.

14. Upper Boundary

The upper boundary defines the ending point of the frame.

Possible upper boundaries include:

CURRENT ROW
N FOLLOWING
UNBOUNDED FOLLOWING
In valid arrangements, N PRECEDING

The upper boundary must not logically come before the lower boundary.

Important Rules
15. Boundary Order

The lower boundary must appear before or at the same position as the upper boundary in the ordered partition.

Valid logical directions include:

Start of partition to current row
Previous rows to current row
Previous rows to following rows
Current row to following rows
Current row to end of partition

An invalid frame attempts to begin at a later point and end at an earlier point.

16. Frames Stay Inside Their Partitions

A frame cannot cross a partition boundary.

If the data is partitioned by category, each category has an independent:

First row
Current row
Last row
Frame calculation

The frame restarts when a new partition begins.

17. Frames Change for Every Row

The database evaluates the frame from the perspective of each current row.

Therefore, the same frame definition may include different rows for different result rows.

A frame may:

Grow as the calculation moves forward
Shrink as the calculation approaches the end
Maintain a fixed maximum size
Cover the complete partition
18. Frames Near Partition Edges

When a frame requests more preceding or following rows than are available, the frame stops at the partition boundary.

The database does not create missing rows, and the frame does not enter another partition.

As a result, moving frames often contain fewer rows near the beginning and end of a partition.

Common Frame Patterns
19. Cumulative Frame

A cumulative frame begins at the first row of the partition and ends at the current row.

The number of included rows increases as the calculation moves through the partition.

Common uses include:

Running totals
Cumulative sales
Cumulative counts
Progress tracking
20. Forward-Looking Frame

A forward-looking frame begins at the current row and ends at a future row or at the end of the partition.

The frame becomes smaller as the current row approaches the end of the partition.

Common uses include:

Remaining totals
Future workload
Remaining inventory
Forward-looking averages
21. Sliding Frame

A sliding frame includes a limited number of preceding rows, following rows, or both.

The frame moves along with the current row rather than continuously expanding.

Common uses include:

Moving averages
Local comparisons
Trend smoothing
Neighbouring-row analysis
22. Entire-Partition Frame

An entire-partition frame starts at the first row and ends at the last row of the partition.

Every row in the same partition is calculated using the same full set of rows.

Common uses include:

Comparing a row with the category average
Calculating each row’s share of a group total
Showing a group-level value beside every detail row
Key Points to Remember
A frame clause controls which rows participate in a window calculation.
PARTITION BY creates groups, while the frame selects rows inside each group.
ORDER BY establishes the direction used to interpret frame boundaries.
ROWS works with physical row positions.
RANGE works with ordering values and peer rows.
PRECEDING refers to rows before the current row.
FOLLOWING refers to rows after the current row.
UNBOUNDED PRECEDING means the beginning of the partition.
UNBOUNDED FOLLOWING means the end of the partition.
CURRENT ROW marks the current calculation position.
The lower boundary must logically come before the upper boundary.
A frame never extends outside its partition.
Duplicate ordering values can cause ROWS and RANGE to produce different results.
*/

SELECT 
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) 
	OVER(PARTITION BY OrderStatus ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)
framed_sales
FROM Sales.Orders;

SELECT 
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) 
	OVER(PARTITION BY OrderStatus ORDER BY OrderDate ROWS 2 PRECEDING)
framed_sales
FROM Sales.Orders;

--window fn can be used ONLY in SELECT and ORDER BY.
--Nesting window fn not allowed
--where clause
--WINDOW fn and GROUP BY can be used together only if same column

SELECT 
OrderID,
OrderDate,
OrderStatus,
ProductID,
Sales,
SUM(Sales) 
	OVER(PARTITION BY OrderStatus ORDER BY OrderDate ROWS 2 PRECEDING)
framed_sales
FROM Sales.Orders
WHERE ProductID IN (101, 102);

SELECT * FROM Sales.Orders;

--Rank customers based on their total sales: Using group by with window fn.
SELECT
CustomerID,
SUM(Sales) total_sales,
RANK() OVER(ORDER BY SUM(Sales) DESC) sales_by_customer
FROM Sales.Orders
GROUP BY CustomerID;