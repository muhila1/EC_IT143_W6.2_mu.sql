-- Q: How to extract the first name from Contact Name?

-- A: Test if the ad hoc query and UDF return the same results.
-- Expected result: 0 rows.

WITH CompareNames AS
(
    SELECT
        t.ContactName,
        LEFT(t.ContactName,
             CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name,
        dbo.ufn_GetFirstName(t.ContactName) AS first_name2
    FROM dbo.t_w3_schools_customers AS t
)

SELECT *
FROM CompareNames
WHERE first_name <> first_name2;

