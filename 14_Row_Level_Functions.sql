/*
Functions In SQL:

Row Level Functions: 
1. Single Row Fn: 
Eg: 'AYUSH' -> LOWER('AYUSH') -> ayush

2. Multi Row Fn: SUM() -> aggregates values from different rows.

Nested Fn: Fn inside Fn.
Eg: LEN(LOWER(LEFT('MARIA', 3)))

Types OF SQL Fn:
SQL Functions
Row-Level Calculations
Single-Row Functions
1.String Functions
2.Numeric Functions
3.Date & Time Functions
4.NULL Functions


Aggregations
Multi-Row Functions
Aggregate Functions (Basics)
Window Functions (Advanced)
*/

/*
-- 1. String Fn: 
String Functions
Manipulation
CONCAT
UPPER
LOWER
TRIM
REPLACE

Calculation
LEN


String Extraction
LEFT
RIGHT
SUBSTRING
*/

--CONCAT:
USE MyDatabase;
SELECT * FROM customers;

-- display first_name, country:
SELECT c.first_name, c.country, CONCAT(c.first_name, ' ', c.country) AS customer_identity FROM customers AS c;

--UPPER
SELECT c.first_name, UPPER(c.first_name) AS upper_name FROM customers AS c;

--LOWER
SELECT c.first_name, LOWER(c.first_name) AS lower_name FROM customers AS c;

--TRIM
SELECT '   ayush  ' AS first_name, TRIM('   ayush   ') AS t_name;

-- Find customers whose first name contains leading or trailing spaces
SELECT c.first_name FROM customers AS c WHERE c.first_name != TRIM(c.first_name);
SELECT c.first_name, LEN(c.first_name) AS len_name, LEN(c.first_name) - LEN(TRIM(c.first_name)) AS flag FROM customers AS c;

-- REPLACE(): Replace all given values. replace - from a phone #
SELECT '123-456-7890' AS phone_number, REPLACE('123-456-7890', '-', '') AS replaced_number;

-- replace .txt to .csv file name:
SELECT 'report.txt' AS old_file_name, REPLACE('report.txt', 'txt', 'csv') AS new_file_name;

--LEN: counts # of char
SELECT 'ayush' AS first_name, LEN('ayush') AS name_len;
SELECT c.first_name, LEN(c.first_name) AS name_len FROM customers AS c;

--Extract char: LEFT and RIGHT:
SELECT 'ayush' AS first_name, LEFT('ayush', 3) AS extracted_name_left, RIGHT('ayush', 3) AS extracted_name_right;
SELECT c.first_name, LEFT(c.first_name, 3) AS left_ext, RIGHT(c.first_name, 3) AS right_ext FROM customers AS c;

-- SUBSTRING(value, start, length)
SELECT c.first_name, SUBSTRING(c.first_name, 3, 4) AS sub_name FROM customers AS c;
