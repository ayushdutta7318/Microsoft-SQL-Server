USE SalesDB;

/*
CONVERT(): Converting the datatype using CONVERT() Fn.
Formats only date and time
can convert any type to any type
*/

SELECT '123' AS str_num, CONVERT(INT, '123') AS [str to int convert];
SELECT '2025-08-05' AS date_str, CONVERT(DATE, '2025-08-05') AS [str to date convert];
SELECT CreationTime, CONVERT(DATE, CreationTime) AS [datetime to date convert] FROM Sales.Orders;
SELECT CreationTime, CONVERT(VARCHAR, CreationTime, 32) AS [USA std. style:32] FROM Sales.Orders;
SELECT CreationTime, CONVERT(VARCHAR, CreationTime, 34) AS [Euro std. style:34 ] FROM Sales.Orders;

/*
CAST(): Datatype conversion using CAST() Fn
SYNTAX: CAST(value as datatype)
any type to any type
*/

SELECT '123' AS num, CAST('123' AS INT) AS casted_num;
SELECT '2025-03-01' AS str_date, CAST('2025-03-01' AS DATE) AS [str to date casted];

SELECT CAST('123' AS INT) AS [str to int casted], CAST(123 AS VARCHAR) AS [int to vahrchar casted];
SELECT CAST('2026-11-28' AS DATETIME2) AS [str to datetime casted], CreationTime, CAST(CreationTime AS DATE) AS [creation_time casted] FROM Sales.Orders;