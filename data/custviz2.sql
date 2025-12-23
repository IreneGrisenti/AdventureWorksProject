USE AdventureWorks2025;

SELECT 
    soh.CustomerID,
    MAX(soh.OrderDate) AS LastPurchaseDate,
    DATEDIFF(MONTH, MAX(soh.OrderDate), GETDATE()) AS UnactiveMonths,
    CASE
        WHEN DATEDIFF(MONTH, MAX(soh.OrderDate), GETDATE()) > 12 
            THEN 'Churned'
        ELSE 'Active'
    END AS ChurnStatus,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END AS CustomerType
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
GROUP BY 
    soh.CustomerID,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END
ORDER BY UnactiveMonths DESC;