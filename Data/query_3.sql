SELECT * FROM Sales.SalesOrderHeader

SELECT DATEADD(month, DATEDIFF(MONTH, 0, OrderDate), 0) AS Month, SUM(TotalDue) AS Revenue
FROM Sales.SalesOrderHeader 
GROUP BY DATEADD(month, DATEDIFF(MONTH, 0, OrderDate), 0)
ORDER BY Month