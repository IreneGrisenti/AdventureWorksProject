USE AdventureWorks2025;

SELECT
    pc.Name AS CategoryName,
    COUNT(DISTINCT p.ProductID) AS ProductCount
FROM Production.ProductCategory AS pc
INNER JOIN Production.ProductSubcategory AS ps 
    ON pc.ProductCategoryID = ps.ProductCategoryID
INNER JOIN Production.Product AS p 
    ON ps.ProductSubcategoryID = p.ProductSubcategoryID
GROUP BY 
    pc.ProductCategoryID,
    pc.Name
ORDER BY 
    ProductCount DESC;