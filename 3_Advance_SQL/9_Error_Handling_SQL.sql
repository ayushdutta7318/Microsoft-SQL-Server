/*
1. What is Error Handling in MS SQL Server?
Error handling is a mechanism used to detect and manage errors that occur while executing SQL statements.
In SQL Server, we commonly use TRY...CATCH to handle errors.

SYNTAX:

BEGIN TRY
    -- SQL statements
END TRY

BEGIN CATCH
    -- Handle the error
END CATCH;
*/
USE SalesDB;


DROP PROCEDURE IF EXISTS fetch_usa_details;
GO
CREATE PROCEDURE fetch_usa_details @Country VARCHAR(50)
AS

BEGIN
   BEGIN TRY
            DECLARE @total_customer INT, @avg_score FLOAT;

        --Data Cleaning
        IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
        BEGIN
            PRINT('Updating the null value to 0')
            UPDATE Sales.Customers
            SET Score = 0
            WHERE Score IS NULL AND Country = @Country;
        END

        ELSE
        BEGIN
            PRINT 'Nothing Found to update'
        END



        SELECT
            @total_customer = COUNT(*),
            @avg_score = AVG(Score) 
        FROM Sales.Orders o
        LEFT JOIN Sales.Customers c
            ON o.CustomerID = c.CustomerID
        WHERE c.Country = @Country
        GROUP BY c.Country;

        PRINT 'Total Customers from ' + @Country + ':' + CAST(@total_customer AS NVARCHAR);
        PRINT 'Average Score from ' + @Country + ':' + CAST(@avg_score AS NVARCHAR);

        -- Find Total number of orders and sales for USA

        SELECT
            c.Country,
            COUNT(o.OrderID) total_orders,
            SUM(o.Sales) total_sales,
            1/0
        FROM Sales.Orders o
        LEFT JOIN Sales.Customers c
             ON c.CustomerID = o.CustomerID
        WHERE c.Country = @Country
        GROUP BY c.Country;

    END TRY

    BEGIN CATCH
        PRINT('an error occured');
        PRINT('Error Message: ' + ERROR_MESSAGE());
        PRINT('Error number: ' + CAST(ERROR_NUMBER() AS NVARCHAR(100)));
        PRINT('Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR(100)));
        PRINT('Error procedure: ' + COALESCE(ERROR_PROCEDURE(), 'N/A'));
    END CATCH
END;
GO


EXEC fetch_usa_details @Country = 'USA';

SELECT
*
FROM Sales.Customers;

UPDATE Sales.Customers
SET Score = NULL
WHERE Score = 0;