USE AdventureWorks2025

SELECT 
    YEAR(soh.OrderDate) AS År,
    MONTH(soh.OrderDate) AS MånadNr, 
    DATENAME(MONTH, soh.OrderDate) AS Månad,
    SUM(soh.TotalDue) AS FörsäljningMånad
FROM Sales.SalesOrderHeader AS soh
GROUP BY 
    YEAR(soh.OrderDate), 
    MONTH(soh.OrderDate), 
    DATENAME(MONTH, soh.OrderDate)
ORDER BY 
    År, 
    MånadNr;