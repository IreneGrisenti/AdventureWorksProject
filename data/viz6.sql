USE AdventureWorks2025;

SELECT
    st.Name AS Region,
    SUM(soh.TotalDue) AS TotSales,
    COUNT(DISTINCT c.CustomerID) AS CustomerCount
FROM Sales.SalesTerritory AS st
INNER JOIN Sales.SalesOrderHeader AS soh 
    ON st.TerritoryID = soh.TerritoryID
INNER JOIN Sales.Customer AS c 
    ON soh.CustomerID = c.CustomerID
GROUP BY
    st.TerritoryID,
    st.Name
ORDER BY
    TotSales DESC,
    CustomerCount DESC;