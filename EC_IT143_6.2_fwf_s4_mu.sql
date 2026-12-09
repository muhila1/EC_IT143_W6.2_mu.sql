--Q1: How to extract the first name from the contact name.

--A1: Well, here is your problem....
--ContactName = Hanna Moos -> Hanna


SELECT
    t.ContactName,
    LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
