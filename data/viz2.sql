USE AdventureWorks2025;

SELECT
    pc.Name AS CategoryName,
    SUM(sod.LineTotal) AS TotalRevenueCategory
FROM Production.ProductCategory AS pc
INNER JOIN Production.ProductSubcategory AS ps 
    ON pc.ProductCategoryID = ps.ProductCategoryID
INNER JOIN Production.Product AS p 
    ON ps.ProductSubcategoryID = p.ProductSubcategoryID
INNER JOIN Sales.SalesOrderDetail AS sod ON p.ProductID = sod.ProductID
GROUP BY 
    pc.ProductCategoryID,
    pc.Name
ORDER BY 
    TotalRevenueCategory DESC;