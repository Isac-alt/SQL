SELECT * FROM Sales.SalesOrderHeader

SELECT DATEADD(YEAR, DATEDIFF(YEAR, 0, OrderDate), 0) AS OrderYear, SUM(TotalDue) AS Revenue, COUNT(SalesOrderID) AS OrderCount
FROM Sales.SalesOrderHeader
GROUP BY DATEADD(YEAR, DATEDIFF(YEAR, 0, OrderDate), 0)
ORDER BY DATEADD(YEAR, DATEDIFF(YEAR, 0, OrderDate), 0)