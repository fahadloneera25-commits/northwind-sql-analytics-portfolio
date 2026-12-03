-- Business Question (EN): List the CustomerID and CompanyName of all customers who have never placed an order.

SELECT c.CompanyName,
o.OrderID
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
ON o.CustomerID=c.CustomerID
WHERE o.OrderID is NULL;
