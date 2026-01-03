SELECT * FROM Sales.SalesTerritory
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.Customer
SELECT * FROM Sales.Store

SELECT st.Name + ' ' + st.CountryRegionCode AS Territory,
CASE WHEN s.BusinessEntityID IS NULL THEN 'Individual' ELSE 'Store' END AS CustomerType,
SUM(soh.TotalDue) AS Revenue, COUNT(DISTINCT soh.SalesOrderID) Orders, 
COUNT(DISTINCT c.CustomerID) AS Customers
FROM Sales.SalesOrderHeader AS soh
JOIN Sales.SalesTerritory AS st  
ON st.TerritoryID = soh.TerritoryID
JOIN Sales.Customer AS c  
ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store AS s  
ON c.StoreID = s.BusinessEntityID
GROUP BY st.Name, st.CountryRegionCode, CASE WHEN s.BusinessEntityID IS NULL THEN 'Individual' ELSE 'Store' END


-- kolla AOV
SELECT st.Name + ' ' + st.CountryRegionCode AS Territory,
CASE WHEN s.BusinessEntityID IS NULL THEN 'Individual' ELSE 'Store' END AS CustomerType,
SUM(soh.TotalDue) AS Revenue, COUNT(DISTINCT soh.SalesOrderID) Orders, 
SUM(soh.TotalDue) / COUNT(DISTINCT soh.SalesOrderID) AS AverageOrder,
COUNT(DISTINCT c.CustomerID) AS Customers
FROM Sales.SalesOrderHeader AS soh
JOIN Sales.SalesTerritory AS st  
ON st.TerritoryID = soh.TerritoryID
JOIN Sales.Customer AS c  
ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store AS s  
ON c.StoreID = s.BusinessEntityID
GROUP BY st.Name, st.CountryRegionCode, CASE WHEN s.BusinessEntityID IS NULL THEN 'Individual' ELSE 'Store' END
ORDER BY AverageOrder DESC