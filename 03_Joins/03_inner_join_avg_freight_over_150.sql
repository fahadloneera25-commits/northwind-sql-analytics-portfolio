*/Business Question:
Show the CompanyName and average freight cost (AvgFreight) for customers whose orders have an average freight greater than 150, sorted* / 
 from highest AvgFreight to lowest.*/


SELECT
    c.CompanyName,
    AVG(o.Freight) AS AvgFreight
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON o.CustomerID = c.CustomerID
GROUP BY c.CompanyName
HAVING AVG(o.Freight) > 150
ORDER BY AvgFreight DESC;
