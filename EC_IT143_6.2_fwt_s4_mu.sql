CREATE OR ALTER TRIGGER trg_update_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
/*****************************************************************************************************************
NAME: EC_IT143_6.2_fwt_s4_mu.sql
PURPOSE: My script purpose is to automatically update the last_modified_date column whenever an existing customers
--record is updated in the t_w3_schools_customers table.

MODIFICATION LOG:
Ver Date Author Description
----- ---------- ------------------------------------------------------------------------------------------
1.0 05/23/2022 JJAUSSI 1. Built this script for EC IT440
RUNTIME:
Xm Xs

NOTES:
Keep track of the date and time when each customer record was last modified using an AFTER UPDATE trigger.
******************************************************************************************************************/

--Q1: How do I keep track of when a record was last modified?
-- A1: Question goes on the previous line, intoduction to the answer goes on this

BEGIN

    UPDATE dbo.t_w3_schools_customers
    SET last_modified_date = GETDATE()
    WHERE CustomerID IN
    (
        SELECT CustomerID
        FROM Inserted
    );

END;


