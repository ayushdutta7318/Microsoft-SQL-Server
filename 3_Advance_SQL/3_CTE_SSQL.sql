/*
CTE: Common table expression:
What is CTE (Common Table Expression)?

Definition:

A CTE (Common Table Expression) is a temporary, named result set created within a SQL query that can be referenced by the main query.

In Simple Words:

A CTE allows you to break a complex SQL query into smaller, simpler, and more readable parts, making it easier to understand and manage.

Key Points:
Temporary: A CTE exists only during the execution of the query.
Improves Readability: Makes complex SQL queries easier to read and understand.
Reusable: A CTE can be referenced multiple times within the same SQL statement.
No Permanent Storage: Unlike a regular table, a CTE does not permanently store data in the database.
Uses WITH Keyword: A CTE is defined using the WITH keyword.
Simple Analogy:

Think of a CTE as a temporary workspace where you organize some data before using it in your main query.

✅ Remember: A CTE is not a permanent table. It is a temporary, named result set that helps organize SQL queries.

Difference Between CTE and SubQuery:
Feature					Subquery											CTE
Definition				Query inside another query							Temporary named result set
Syntax					Usually written inside parentheses ()				Uses the WITH keyword
Readability				Can become difficult to read						Generally easier to read
Reusability				Usually needs to be repeated if required again		Can be referenced multiple times
Naming					May have an alias									Must have a name
Recursive Queries		Not directly supported								Supports recursion
Storage					Does not create a permanent table					Does not create a permanent table
Performance				Depends on the query								Depends on the query

When to Use CTE:
When Should We Use CTE in SQL Server?

A CTE (Common Table Expression) is used to make complex SQL queries simpler, more readable, and easier to manage.

5 Main Uses of CTE:

Complex Queries: Breaks complicated queries into smaller, manageable steps.

Multiple Calculations: Organizes multiple calculations in a structured way.

Reusing Results: Allows the same result to be referenced multiple times within a single SQL statement.

Window Functions: Helps filter results calculated using functions like RANK(), ROW_NUMBER(), and DENSE_RANK().

Recursive Queries: Helps retrieve hierarchical data, such as employee-manager relationships.
⭐ Key Takeaway
Simple queries: Use regular queries or subqueries.
Complex, multi-step queries: Consider using CTEs.
Filtering window function results: CTEs are especially useful.

Remember: CTEs primarily improve query readability and organization, not necessarily performance.

Types of CTE:
1. Non-Recursive CTE: standalone and nested cte
2. Recursive CTE: 

a. Standalone CTE: cte is independent

CTE Syntax:
WITH cte_name AS
(
SELECT ...
FROM ...
WHERE ...
)

SELECT ...
FROM cte_name
WHERE ...
*/


--StandAlone CTE:
USE SalesDB;
--Find total sales per customer:

WITH CTE_total_sales AS
(
	SELECT
		CustomerID,
		SUM(Sales) s_customer
	FROM Sales.Orders
	GROUP BY CustomerID
)

--find last order per customer
, CTE_last_order AS
(
	SELECT
		CustomerID,
		MAX(OrderDate) latest_date
		FROM Sales.Orders
	GROUP BY CustomerID
)

--Nested CTE: rank customers based on total sales per customer
, cte_rank_customer AS
(
	SELECT
		CustomerID,
		s_customer,
		RANK() OVER(ORDER BY s_customer DESC) customer_rank
	FROM CTE_total_sales 
)

--SELECT * FROM cte_rank_customer

--Nestted CTE: segment customer based on sales
, cte_segment_customer AS
(
	SELECT
		CustomerID,
		s_customer,
		CASE WHEN s_customer > 100 THEN 'High'
			 WHEN s_customer > 50 THEN 'Medium'
		ELSE 'Low'
	END customer_segment
	FROM CTE_total_sales
)

--SELECT * FROM cte_segment_customer;
--Main Query
SELECT
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.s_customer,
	ctl.latest_date,
	ctr.customer_rank,
	ctsc.customer_segment
FROM Sales.Customers c
	LEFT JOIN CTE_total_sales cts
ON c.CustomerID = cts.CustomerID
	LEFT JOIN CTE_last_order ctl
ON c.CustomerID = ctl.CustomerID
	LEFT JOIN cte_rank_customer ctr
ON c.CustomerID = ctr.CustomerID
	LEFT JOIN cte_segment_customer ctsc
ON c.CustomerID = ctsc.CustomerID;

--multiple standalone cte: only first cte atrts with WITH keyword and other ctes separated by ,


--Nested CTE: cte inside another cte: above

--Recursive CTE: generate a sequence of numbers from 1 to 20

WITH gen_num_cte AS
(
SELECT
1 my_number--anchor query

UNION ALL --recrusive query: runs only once
SELECT my_number + 1
FROM gen_num_cte
WHERE my_number < 20
)

SELECT
*
FROM gen_num_cte
OPTION (MAXRECURSION 1000); --default maxrecursion is 100

--Show the employee hierarchy by displaying each employee's level within the organization.

WITH heirarchy AS
(
--anchor query
SELECT
	EmployeeID,
	FirstName,
	ManagerID,
	1 AS level
FROM Sales.Employees
WHERE ManagerID IS NULL

--recrusive query
UNION ALL
SELECT 
	e.EmployeeID,
	e.FirstName,
	e.ManagerID,
	h.level + 1
FROM Sales.Employees e
INNER JOIN heirarchy h
ON e.ManagerID = h.EmployeeID
)

SELECT
*
FROM heirarchy;