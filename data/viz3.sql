USE AdventureWorks2025;

SELECT 
    YEAR(soh.OrderDate) AS Year,
    MONTH(soh.OrderDate) AS MonthNr, 
    DATENAME(MONTH, soh.OrderDate) AS MonthName,
    SUM(soh.TotalDue) AS SalesPerMonth
FROM Sales.SalesOrderHeader AS soh
GROUP BY 
    YEAR(soh.OrderDate), 
    MONTH(soh.OrderDate), 
    DATENAME(MONTH, soh.OrderDate)
ORDER BY 
    Year, 
    MonthNr;