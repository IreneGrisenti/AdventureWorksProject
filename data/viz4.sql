USE AdventureWorks2025;

SELECT 
    YEAR(soh.OrderDate) AS Year,
    COUNT(DISTINCT(soh.SalesOrderID)) AS TotOrders,
    SUM(soh.TotalDue) AS TotSales
FROM Sales.SalesOrderHeader AS soh
GROUP BY 
    YEAR(soh.OrderDate)
ORDER BY 
    Year;