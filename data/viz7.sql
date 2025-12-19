USE AdventureWorks2025;

SELECT 
    st.Name AS RegionName,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Store'
        ELSE 'Individual'
    END AS CustomerType,
    SUM(soh.TotalDue) / COUNT(DISTINCT soh.SalesOrderID) AS AvgOrderValue
FROM Sales.SalesTerritory AS st
INNER JOIN Sales.SalesOrderHeader AS soh
    ON st.TerritoryID = soh.TerritoryID
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
GROUP BY
    st.TerritoryID,
    st.Name,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Store'
        ELSE 'Individual'
    END
ORDER BY
    AvgOrderValue DESC;