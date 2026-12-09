--Q1: How to extract the first name from the contact name.

--A1: Well, here is your problem....
--ContactName = Hanna Moos -> Hanna

SELECT t.ContactName
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;