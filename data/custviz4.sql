USE AdventureWorks2025;

SELECT 
    soh.CustomerID AS CustomerID,
    CASE
        WHEN c.StoreID IS NULL
            THEN CONCAT(p.FirstName, ' ', p.LastName)
        ELSE s.Name
    END AS CustomerName,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'Individual'
    END AS CustomerType,
    st.Name AS Region,
    MIN(soh.OrderDate) AS FirstPurchaseDate,
    MAX(soh.OrderDate) AS LastPurchaseDate,
    SUM(soh.TotalDue) AS TotSpent,
    COUNT(DISTINCT soh.SalesOrderID) AS OrderCount,
    SUM(soh.TotalDue) / COUNT(DISTINCT soh.SalesOrderID) AS AvgOrderValue
FROM Sales.SalesOrderHeader AS soh 
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
LEFT JOIN Person.Person as p
    ON c.PersonID = p.BusinessEntityID
INNER JOIN Sales.SalesTerritory AS st 
    ON soh.TerritoryID = st.TerritoryID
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
    END,
    st.Name
ORDER BY 
    TotSpent DESC;