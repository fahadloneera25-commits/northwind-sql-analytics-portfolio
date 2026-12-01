/*
Business Question:
Show the OrderID, CustomerID, CompanyName, and OrderDate for all orders placed during the year 1997, sorted by OrderDate from oldest to newest.


SELECT o.OrderID,
c.CustomerID,
c.companyName,
o.OrderDate
FROM dbo.Orders AS o
INNER JOIN Customers AS c
ON o.CustomerID = c.CustomerID
WHERE YEAR (o.OrderDate)=1997
ORDER BY o.OrderDate DESC;
