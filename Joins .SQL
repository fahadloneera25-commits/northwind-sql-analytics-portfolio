
/*
Business Question:
Show the OrderID, OrderDate, and CompanyName for all orders placed by customers from France.
*/

SELECT
    o.OrderID,
    o.OrderDate,
    c.CompanyName
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON o.CustomerID = c.CustomerID
WHERE c.Country = 'France';
