-- Q: How to extract last name from Contact Name?

-- A: Well, here is your problem...
-- ContactName = Alejandra Camino -> Camino

-- How to extract the last name from a combined name?

SELECT
    t.CustomerID
    ,t.CustomerName
    ,t.ContactName
    ,dbo.ufn_GetFirstName(t.ContactName) AS ContactName_first_name
    ,RIGHT(t.ContactName,
        CHARINDEX(' ', REVERSE(t.ContactName) + ' ') - 1) AS ContactName_last_name
    ,t.Address
    ,t.City
    ,t.Country
FROM dbo.t_w3_schools_customers AS t
ORDER BY 3;
