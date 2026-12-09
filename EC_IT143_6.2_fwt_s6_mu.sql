-- Q2: How to keep track of who last modified a record?
-- A2: This works for server user and the initial INSERT...

ALTER TABLE dbo.t_w3_schools_customers
ADD last_modified_by VARCHAR(50) DEFAULT SUSER_SNAME();
