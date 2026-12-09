--Q1: How do I keep track of when a record was last modified?

--A1: This works for the initial INSERT...

ALTER TABLE t_w3_schools_customers
ADD last_modified_date DATETIME DEFAULT GETDATE();

--Q2: How to keep track of who last modified a record?