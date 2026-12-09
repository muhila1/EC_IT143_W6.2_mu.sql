--Q1: How do I keep track of when a record was last modified?

--A1: After researching, I learned that SQL Server can  use a DATETIME column to store the date and time.
--An AFTER UPDATE trigger can automatically update this column whenever a record is changed.

ALTER TABLE t_w3_schools_customers
ADD last_modified_date DATETIME DEFAULT GETDATE();

-- Research resources:
-- 1. https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
-- 2. https://learn.microsoft.com/en-us/sql/relational-databases/triggers/use-the-inserted-and-deleted-tables
-- 3. https://stackoverflow.com/questions/7737945/how-to-create-trigger-for-auto-update-modified-date-with-sql-server-2008
