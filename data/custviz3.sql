USE AdventureWorks2025;

SELECT
    c.CustomerID,
    s.Name AS CustomerName,
    SUM(soh.TotalDue) AS TotRevenue,
    MAX(soh.OrderDate) AS LastPurchaseDate,
    DATEDIFF(MONTH, MAX(soh.OrderDate), GETDATE()) AS UnactiveMonths,
    CASE
        WHEN DATEDIFF(MONTH, MAX(soh.OrderDate), GETDATE()) > 12 
            THEN 'Churned'
        ELSE 'Active'
    END AS ChurnStatus
FROM Sales.Customer AS c 
INNER JOIN Sales.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
INNER JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
WHERE c.StoreID IS NOT NULL
GROUP BY 
    c.CustomerID,
    s.Name
ORDER BY 
    TotRevenue DESC;