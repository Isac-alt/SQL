SELECT * FROM Sales.SalesTerritory
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.Customer

SELECT st.Name + ' ' + st.CountryRegionCode AS Territory, SUM(soh.TotalDue) AS Revenue, COUNT(DISTINCT c.CustomerID) AS Customers
FROM Sales.SalesOrderHeader AS soh
JOIN Sales.SalesTerritory AS st  
ON st.TerritoryID = soh.TerritoryID
JOIN Sales.Customer AS c  
ON soh.CustomerID = c.CustomerID
GROUP BY st.Name, st.CountryRegionCode
ORDER BY Revenue DESC