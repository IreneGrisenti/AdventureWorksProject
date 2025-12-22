USE AdventureWorks2025;

SELECT 
    soh.CustomerID,
    CASE
        WHEN c.StoreID IS NULL 
            THEN CONCAT(p.FirstName, ' ', p.LastName)
        ELSE s.Name
    END AS CustomerName,
    MAX(soh.OrderDate) AS LastPurchaseDate,
    DATEDIFF(MONTH, MAX(soh.OrderDate), GETDATE()) AS UnactiveMonths,
    CASE
        WHEN DATEDIFF(MONTH, MAX(soh.OrderDate), GETDATE()) > 12 THEN 'Churned'
        ELSE 'Active'
    END AS ChurnStatus,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END AS CustomerType
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
LEFT JOIN Person.Person as p
    ON c.PersonID = p.BusinessEntityID
GROUP BY 
    soh.CustomerID,
    CASE
        WHEN c.StoreID IS NULL 
            THEN CONCAT(p.FirstName, ' ', p.LastName)
        ELSE s.Name
    END,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END
ORDER BY UnactiveMonths DESC;