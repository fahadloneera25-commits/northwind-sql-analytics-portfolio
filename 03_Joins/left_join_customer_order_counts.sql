-- Business Question (EN): Show the CompanyName and total number of orders (TotalOrders) for every customer, including those who have placed 0 orders, sorted from lowest TotalOrders to highest.

SELECT
    c.CompanyName,
    COUNT(o.OrderID) AS TotalOrders
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CompanyName
ORDER BY TotalOrders ASC;
