USE AdventureWorks2022;
GO

-- SELEZIONE COLONNE PER L'ANALISI
-- Collegamento per filtrare per provenienza del cliente: CustomerID --> TerritoryID --> CountryRegionCode
SELECT TOP 10000 
    SH.SalesOrderID,
    SH.OrderDate,
    SH.CustomerID,
    t.*
FROM Sales.SalesOrderHeader AS SH
INNER JOIN Sales.Customer AS Cu
    on SH.CustomerID = Cu.CustomerID
LEFT JOIN Sales.SalesTerritory AS t
    on Cu.TerritoryID = t.TerritoryID
WHERE t.CountryRegionCode IN ('US', 'CA')


-- ANALISI COLONNA STATUS (Potrebbero esserci delle righe con codici diversi da 5 (possibili righe da non considerare))

SELECT Status 
FROM Sales.SalesOrderHeader
GROUP BY [Status]
ORDER BY COUNT(*)DESC


