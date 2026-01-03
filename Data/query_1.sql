SELECT * FROM Production.ProductCategory
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.Product

SELECT pc.Name AS Category, COUNT(DISTINCT p.ProductID) AS ProductCount
FROM Production.ProductCategory AS pc
JOIN Production.ProductSubcategory AS psc  
ON psc.ProductCategoryID = pc.ProductCategoryID
JOIN Production.Product AS p  
ON p.ProductSubcategoryID = psc.ProductSubcategoryID
GROUP BY pc.Name
ORDER BY ProductCount DESC