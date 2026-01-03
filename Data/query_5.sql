SELECT *
FROM Production.Product

SELECT *
FROM Sales.SalesOrderDetail

SELECT TOP 10 p.Name, SUM(sod.LineTotal) AS Revenue
FROM Production.Product as p  
JOIN Sales.SalesOrderDetail AS sod  
ON p.ProductID = sod.ProductID
GROUP BY p.Name
ORDER BY Revenue DESC


--Kolla kategorier

SELECT * FROM Production.ProductCategory
SELECT * FROM Production.ProductSubcategory

SELECT TOP 10 p.ProductID, p.ProductSubcategoryID, p.Name, SUM(sod.LineTotal) AS Revenue
FROM Production.Product as p  
JOIN Sales.SalesOrderDetail AS sod  
ON p.ProductID = sod.ProductID
GROUP BY p.ProductID, p.ProductSubcategoryID, p.Name
ORDER BY Revenue DESC