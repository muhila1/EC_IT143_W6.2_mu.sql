-- Q: How to extract first name from Contact Name.

-- A: Compare the ad hoc query with the user-defined function.

SELECT t.ContactName
     ,LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name
     ,dbo.unf_GetFirstName(t.ContactName) AS first_name2
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;