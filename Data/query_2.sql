SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Production.ProductCategory
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.Product


SELECT pc.Name AS Category, SUM(sod.LineTotal) AS Revenue
FROM Production.ProductCategory AS pc
JOIN Production.ProductSubcategory AS psc  
ON psc.ProductCategoryID = pc.ProductCategoryID
JOIN Production.Product AS p  
ON p.ProductSubcategoryID = psc.ProductSubcategoryID
JOIN Sales.SalesOrderDetail AS sod  
ON sod.ProductID = p.ProductID
GROUP BY pc.Name
ORDER BY Revenue DESC