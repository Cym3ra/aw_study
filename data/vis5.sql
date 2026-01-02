USE AdventureWorks2025

SELECT * FROM Production.Product

SELECT * FROM Sales.SalesOrderDetail

SELECT TOP 10 
    p.Name AS ProductName,
    SUM(sd.LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail sd
INNER JOIN Production.Product p ON sd.ProductID = p.ProductID
GROUP BY p.Name
ORDER BY TotalSales DESC


