/*
Business Question:
Show the CompanyName and total freight cost (TotalFreight) for customers whose total freight is greater than 1000, sorted from highest TotalFreight to lowest.*/




SELECT
c.CompanyName,
COUNT (o.freight) AS Totalfreight
FROM dbo.Orders AS o
INNER JOIN dbo. Customers AS c
ON o.CustomerID=c.CustomerID
GROUP BY c.CompanyName 
HAVING Sum(o.freight)>1000
ORDER BY Totalfreight DESC;
