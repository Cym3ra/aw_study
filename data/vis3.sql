USE AdventureWorks2025

SELECT * FROM Sales.SalesOrderHeader


SELECT YEAR(OrderDate) AS Year, DATENAME(MONTH, OrderDate)
AS Month, SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate), MONTH(OrderDate), DATENAME(MONTH, OrderDate) 
ORDER BY Year(OrderDate), MONTH(OrderDate)

SELECT YEAR(OrderDate) AS Year, DATENAME(MONTH, OrderDate)
AS Month, COUNT(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate), MONTH(OrderDate), DATENAME(MONTH, OrderDate) 
ORDER BY Year(OrderDate), MONTH(OrderDate)

SELECT
    DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS Month,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)
ORDER BY Month

SELECT
    DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS Month,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2022-01-01'
  AND OrderDate < '2025-06-01'
GROUP BY DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)
ORDER BY Month
