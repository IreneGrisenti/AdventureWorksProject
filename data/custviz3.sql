USE AdventureWorks2025;

SELECT 
    soh.CustomerID AS CustomerID,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END AS CustomerType,
    DATEDIFF(day, MAX(soh.OrderDate), (SELECT MAX(OrderDate) FROM Sales.SalesOrderHeader)) AS RecencyDays,
    DATEDIFF(day, MIN(soh.OrderDate), MAX(soh.OrderDate)) AS TenureDays,
    COUNT(DISTINCT soh.SalesOrderID) AS Frequency,
    SUM(soh.TotalDue) AS Monetary
FROM Sales.SalesOrderHeader AS soh 
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
GROUP BY
    soh.CustomerID,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END
ORDER BY 
    Monetary DESC;