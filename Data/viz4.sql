USE AdventureWorks2025

SELECT 
    YEAR(soh.OrderDate) AS År,
    COUNT(DISTINCT(soh.SalesOrderID)) AS AntalOrdrar,
    SUM(soh.TotalDue) AS TotalFörsäljning
FROM Sales.SalesOrderHeader AS soh
GROUP BY YEAR(soh.OrderDate)
ORDER BY År;