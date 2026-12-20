USE EnergyUtilityDB;

-- Consumo medio per tipo di contatore
SELECT c.Tipologia AS Tipologia, AVG(l.Consumo) AS ConsumoMedio
FROM dbo.Letture AS l  
LEFT JOIN dbo.Contatori AS c  
ON l.IdContatore = c.IdContatore
GROUP BY c.Tipologia;

-- Clienti con più di un contratto attivo
SELECT cl.IdCliente
FROM dbo.Clienti AS cl  
INNER JOIN dbo.Contratti AS co  
ON cl.IdCliente = co.IdCliente
WHERE co.Stato = 'Attivo'
GROUP BY cl.IdCliente
HAVING COUNT(co.IdContratto) > 1;

-- Consumo totale per ogni cliente
SELECT cl.IdCliente, SUM(l.Consumo) AS ConsumoTotale
FROM dbo.Clienti AS cl  
INNER JOIN dbo.Contratti AS co  
ON cl.IdCliente = co.IdCliente
INNER JOIN dbo.ContrattoContatore AS CC  
ON co.IdContratto = CC.IdContratto
INNER JOIN dbo.Letture AS l  
ON CC.IdContatore = l.IdContatore
GROUP BY cl.IdCliente;

-- Contratti senza letture negli ultimi tre mesi
SELECT co.IdContratto, 
    co.Stato,
    CC.IdContatore,
    (SELECT MAX (l.DataLettura) FROM dbo.Letture AS l WHERE l.IdContatore = CC.IdContatore) AS UltimaLettura
FROM dbo.Contratti AS co  
LEFT JOIN dbo.ContrattoContatore AS CC  
ON co.IdContratto = CC.IdContratto
WHERE NOT EXISTS (
    SELECT *
    FROM dbo.Letture AS l
    WHERE CC.IdContatore = l.IdContatore  
    AND l.DataLettura >= DATEADD(MONTH, -3, GETDATE())
);

-- Consumo medio mensile per ogni contatore (CTE)
WITH ConsumoMensile AS(
SELECT c.IdContatore, MONTH(l.DataLettura) AS Mese, YEAR(l.DataLettura) AS Anno, SUM(l.Consumo) AS TotaleMese
FROM dbo.Contatori AS c  
LEFT JOIN dbo.Letture AS l  
ON c.IdContatore = l.IdContatore
GROUP BY c.IdContatore, YEAR(l.DataLettura), MONTH(l.DataLettura))

SELECT IdContatore, AVG(TotaleMese) AS ConsumoMedio
FROM ConsumoMensile
GROUP BY IdContatore
ORDER BY AVG(TotaleMese) DESC;

-- Top 5 Clienti per consumo totale nel 2025
SELECT  TOP 5 co.IdCliente, SUM(l.Consumo) AS ConsumoTotale
FROM dbo.Contratti AS co
INNER JOIN dbo.ContrattoContatore AS CC
ON co.IdContratto = CC.IdContratto  
INNER JOIN dbo.Letture AS l  
ON CC.IdContatore = l.IdContatore
WHERE l.DataLettura >= '20250101' AND l.DataLettura < '20260101'
GROUP BY co.IdCliente
ORDER BY SUM(l.Consumo) DESC;