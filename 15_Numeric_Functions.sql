-- Numneric Functions:
USE MyDatabase;

--ROUND(value, declimal place)
SELECT 3.516 AS num, ROUND(3.516, 2) AS rounded_num_2;
SELECT 3.516 AS num, ROUND(3.516, 1) AS rounded_num_1;
SELECT 3.516 AS num, ROUND(3.516, 0) AS rounded_num_0;

--ABSOLUTE VALUE:
SELECT -10 AS negative_num, ABS(-10) AS absolute_num;

