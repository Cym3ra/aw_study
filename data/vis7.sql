USE AdventureWorks2025

SELECT * FROM Sales.SalesTerritory

SELECT * FROM Sales.SalesOrderHeader

SELECT * FROM Sales.Customer

SELECT * FROM Sales.Store

SELECT 
    st.Name AS Region,
    CASE   
        WHEN s.BusinessEntityID IS NOT NULL THEN 'Store'
        ELSE 'Individual'
    END AS CustomerType,
    SUM(soh.TotalDue) AS TotalSales,
    COUNT(soh.SalesOrderID) AS OrderCount,
    SUM(soh.TotalDue) / COUNT(soh.SalesOrderID) AS AverageOrderValue
FROM Sales.SalesTerritory st
INNER JOIN Sales.SalesOrderHeader soh ON st.TerritoryID = soh.TerritoryID
INNER JOIN Sales.Customer c ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store s ON c.StoreID = s.BusinessEntityID
GROUP BY st.Name,
    CASE 
        WHEN s.BusinessEntityID IS NOT NULL THEN 'Store'
        ELSE 'Individual'
    END
