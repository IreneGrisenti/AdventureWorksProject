USE AdventureWorks2025;

SELECT 
    soh.CustomerID AS CustomerID,
    CASE
        WHEN c.StoreID IS NULL
            THEN CONCAT(p.FirstName, ' ', p.LastName)
        ELSE s.Name
    END AS CustomerName,
    SUM(soh.TotalDue) AS TotSpent
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
LEFT JOIN Person.Person as p
    ON c.PersonID = p.BusinessEntityID
GROUP BY
    soh.CustomerID,
    CASE
        WHEN c.StoreID IS NULL 
            THEN CONCAT(p.FirstName, ' ', p.LastName)
        ELSE s.Name
    END
ORDER BY TotSpent DESC;



SELECT TOP 4 *
FROM Sales.Customer

SELECT TOP 4 *
FROM Sales.Store

SELECT TOP 4 *
FROM Person.Person