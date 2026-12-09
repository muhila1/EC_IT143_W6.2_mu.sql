CREATE FUNCTION dbo.unf_GetFirstName
(
      @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s5_mu.sql
PURPOSE: My script purpose is to extract firstname from lastname.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     05/23/2022   JJAUSSI       1. Built this script for EC IT143


RUNTIME: 
Xm Xs

NOTES: 
This is where I talk about what this script is, why I built it, and other stuff...
 
******************************************************************************************************************/

--Q1: How to extract the first name from the contact name.

--A1: Well, here is your problem....

BEGIN
     RETURN LEFT(
           @ContactName,
           CHARINDEX(' ', @ContactName + ' ') - 1
        );
END;

