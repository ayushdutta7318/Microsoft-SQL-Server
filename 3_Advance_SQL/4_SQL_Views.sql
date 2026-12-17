/*
View: View is a virtual table in MS SQL Server.
Architecture of database server: notes

Layers in Database:

Layers of Database Architecture (MS SQL Server)

Database architecture is commonly explained using the Three-Schema Architecture, which divides a database system into three levels.

These layers explain how users see data, how data is logically organized, and how data is physically stored.

1. Three Layers of Database Architecture
Layer	Name	Purpose
Layer 1	External Layer	How users see the data
Layer 2	Conceptual Layer	How data is logically organized
Layer 3	Internal Layer	How data is physically stored

Let's understand each layer.

Layer 1: External Layer (View Level)

The External Layer represents what users or applications can see from the database.

Different users may see different portions of the same database.

Example:

Suppose a company maintains an Employees table containing:

EmployeeID
EmployeeName
Department
Salary
Address

The HR department may access all columns, while a department manager may only access EmployeeID, EmployeeName, and Department.

In SQL Server, views can help provide these different representations.

Key point: The External Layer controls how data is presented to different users.

Layer 2: Conceptual Layer (Logical Level)

The Conceptual Layer describes how the entire database is logically structured.

It defines:

Tables
Columns
Relationships
Primary keys
Foreign keys
Constraints
Data types

Example:

Consider two tables:

Customers

CustomerID	CustomerName
101	John
102	David

Orders

	OrderID	CustomerID	Sales
		1		101		500
		2		102		800

The conceptual layer defines the relationship between these tables using CustomerID.

It does not describe where the data is physically stored.

Key point: The Conceptual Layer defines the logical structure of the database.

Layer 3: Internal Layer (Physical Level)

The Internal Layer describes how data is actually stored and accessed by the database system.

In SQL Server, this includes:

Data files (.mdf, .ndf)
Data pages (8 KB)
Extents (groups of eight pages)
Index structures
Physical storage organization

Example:

When you execute:

SELECT *
FROM Sales.Orders;


SQL Server uses its storage engine to access the required data pages, which may already be cached in memory or may need to be read from disk.

Key point: The Internal Layer manages the physical organization and access of data.

2. How These Three Layers Work Together

Imagine executing:

SELECT *
FROM Sales.Orders
WHERE CustomerID = 101;


Step 1: External Layer

The user requests order information through SSMS.

Step 2: Conceptual Layer

SQL Server resolves the Sales.Orders table, its columns, and relevant schema information.

Step 3: Internal Layer

SQL Server accesses the required data using the chosen execution plan and physical storage structures.

Step 4: Results

The matching records are returned to the user.

This is a simplified illustration. SQL Server's query processor and storage engine coordinate the actual execution.

3. Why Do We Need These Layers?

The main reason is Data Independence.

Data independence means changes at one database level can often be made without affecting other levels.

There are two types:

Type							Meaning																	Example
Physical Data Independence		Physical storage changes without changing the logical structure			Adding an index without changing table columns
Logical Data Independence		Logical structure changes without necessarily affecting user views		Adding a column while keeping an existing view unchanged

Logical data independence is generally harder to achieve than physical data independence.

4. Important: Three-Schema vs. Three-Tier Architecture

These are two different concepts.

Three-Schema Architecture	Three-Tier Architecture
External Layer				Presentation Layer
Conceptual Layer			Application Layer
Internal Layer				Database Layer
Explains how database data is represented and organized	Explains how application components communicate
Remember

Three-Schema Architecture:

External: What users see.
Conceptual: How data is logically organized.
Internal: How data is physically stored.

Three-Tier Architecture:

Presentation: User interface.
Application: Business logic.
Database: Data management.

For your SQL Server learning: Understanding the three-schema architecture will help you connect concepts such as Views, Tables, Schemas, Indexes, and Physical Storage.


View V/S Table:

Feature					Table			View
Stores actual data		Yes				Usually no
Stores a SQL query		No				Yes
Can use SELECT			Yes				Yes
Can use JOIN			Yes				Yes
Can be updated			Yes				Sometimes, with restrictions
Automatically reflects  Not applicable	Yes, when queried
underlying data changes	

USE CASES OF VIEW:

1. Central Query Logic:
Store central, complex query logic in the database for access by multiple queries, reducing project complexity.

Views VS CTE:
VIEWS vs CTE
VIEWS									CTE
Reduce Redundancy in Multi-Queries		Reduce Redundancy in 1 Query
Improve Reusability in Multi-Queries	Improve Reusability in 1 Query
Persisted Logic							Temporary Logic - On the Fly
Need to Maintain - CREATE/DROP			No Maintenance - Auto Cleanup


SYNTAX:

Create/drop/alter

CREATE VIEW view_name AS
(
SELECT ...
FROM ...
WHERE ...
)

*/

--Find running total of sales for each month

USE SalesDB;

--1. by CTE
WITH CTE_monthly_summary AS
(
SELECT
MONTH(OrderDate) m_name,
SUM(Sales) s_month,
COUNT(OrderID) order_month,
SUM(Quantity) s_quant
FROM Sales.Orders
GROUP BY MONTH(OrderDate)
)
SELECT
m_name,
s_month,
order_month,
s_quant
FROM CTE_monthly_summary
ORDER BY s_month;


SELECT
*
FROM Sales.Orders;

--2. by View
GO
CREATE VIEW v_month AS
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
FROM v_month;