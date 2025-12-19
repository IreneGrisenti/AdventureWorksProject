USE AdventureWorks2025;

SELECT 
    TOP 10
    p.ProductID AS ProductID,
    p.Name AS ProductName,
    pc.Name AS ProductCategory,
    SUM(sod.LineTotal) AS Sales
FROM Production.Product AS p
INNER JOIN Sales.SalesOrderDetail AS sod 
    ON p.ProductID = sod.ProductID
INNER JOIN Production.ProductSubcategory AS ps 
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS pc 
    ON ps.ProductCategoryID = pc.ProductCategoryID
GROUP BY 
    p.ProductID,
    p.Name,
    pc.Name
ORDER BY Sales DESC;