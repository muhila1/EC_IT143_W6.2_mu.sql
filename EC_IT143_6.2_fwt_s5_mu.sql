
CREATE OR ALTER FUNCTION dbo.udf_GetFirstName
(
    @ContactName VARCHAR(20)
)
RETURNS VARCHAR(20)
AS
/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s5_mu.sql
PURPOSE: My script purpose is to create a user-defined scalar function.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/9/2026   JJAUSSI       1. Built this script for EC IT143


RUNTIME: 
Xm Xs

NOTES: 
Test results to see if they are as expected..
 
******************************************************************************************************************/

-- Q: How do you extract the first name from ContactName?
-- A: Create a scalar function using LEFT() and CHARINDEX().

BEGIN
    RETURN LEFT(
        @ContactName,
        CHARINDEX(' ', @ContactName + ' ') - 1
    );
END;

