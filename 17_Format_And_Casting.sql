USE SalesDB;
/*
Format And Casting

FORMAT() Fn changes the way Date and Time are displayed.
While Casting changes the datatype of any expression


FORMAT SYNTAX:
Syntax

FORMAT(value, format [, culture])

Culture is optional.

Examples

FORMAT(OrderDate, 'dd/MM/yyyy')

FORMAT(OrderDate, 'dd/MM/yyyy', 'ja-JP')

FORMAT(1234.56, 'D', 'fr-FR')

Default Culture = 'en-US'
*/

SELECT * FROM Sales.Orders;

SELECT OrderID, OrderDate, FORMAT(OrderDate, 'MM/dd/yyyy') AS US_format FROM Sales.Orders;
SELECT OrderID, OrderDate, FORMAT(OrderDate, 'dd') AS dd FROM Sales.Orders;
SELECT OrderID, OrderDate, FORMAT(OrderDate, 'MM') AS MM FROM Sales.Orders;
SELECT OrderID, OrderDate, FORMAT(OrderDate, 'yyyy') AS yy FROM Sales.Orders;
SELECT OrderID, OrderDate, FORMAT(OrderDate, 'dd/MM/yyyy') AS format_Indian FROM Sales.Orders;

--Show CreationTime using the following format: Day Wed Jan Q1 2025 12:34:56 PM
SELECT OrderID, CreationTime, DAY(CreationTime) AS dd, DATENAME(WEEKDAY, CreationTime) AS wkday, MONTH(CreationTime) AS MM, DATENAME(QUARTER, CreationTime) AS q, YEAR(CreationTime) AS yyyy, FORMAT(CreationTime, 'HH:mm:ss tt') AS tm FROM Sales.Orders;

--ALITER
SELECT
    OrderID,
    CreationTime,
    'Day ' + FORMAT(CreationTime, 'ddd MMM') +
    ' Q' + DATENAME(QUARTER, CreationTime) + ' ' +
    FORMAT(CreationTime, 'yyyy hh:mm:ss tt') AS CustomFormat
FROM Sales.Orders;

-- Previously, we saw orders placed count using date and time. Now by FORMAT()
SELECT FORMAT(OrderDate, 'MMM yy') AS ordate, COUNT(*) AS order_count FROM Sales.Orders GROUP BY FORMAT(OrderDate, 'MMM yy');

-- NOTE: Dates can be stored in different format in different files like .csv, API or Database, so we need to convert date into common standard format

/*
Date & Time Format Specifiers

The image contains several incorrect or shifted results. The table below is cleaned and corrected for the sample value 2025-08-20 18:55:45.

Format	        Description	                                Result
D	            Long date pattern	                        Wednesday, August 20, 2025
d	            Short date pattern	                        8/20/2025
dd	            Day of month, two digits	                20
ddd	            Abbreviated day name	                    Wed
dddd	        Full day name	                            Wednesday
M	            Month number	                            8
MM	            Month number, two digits	                08
MMM	            Abbreviated month name	                    Aug
MMMM	        Full month name	                            August
yy	            Year, two digits	                        25
yyyy	        Year, four digits	                        2025
hh	            Hour in 12-hour format, two digits	        06
HH	            Hour in 24-hour format, two digits	        18
m	            Minutes without a leading zero	            55
mm	            Minutes, two digits	                        55
s	            Seconds without a leading zero	            45
ss	            Seconds, two digits	                        45
f	            Fractional seconds, one digit	            0
ff	            Fractional seconds, two digits	            00
fff	            Fractional seconds, three digits	        000
tt	            AM/PM designator	                        PM
*/

