USE EnergyUtilityDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_Top5ClientiConsumoAnno
(
    @Anno INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 5
        co.IdCliente,
        SUM(l.Consumo) AS ConsumoTotale
    FROM dbo.Contratti AS co
    INNER JOIN dbo.ContrattoContatore AS CC
        ON co.IdContratto = CC.IdContratto
    INNER JOIN dbo.Letture AS l
        ON CC.IdContatore = l.IdContatore
    WHERE l.DataLettura >= DATEFROMPARTS(@Anno, 1, 1)
      AND l.DataLettura < DATEFROMPARTS(@Anno + 1, 1, 1)
    GROUP BY co.IdCliente
    ORDER BY ConsumoTotale DESC
);
GO

SELECT IdCliente, ConsumoTotale
FROM dbo.fn_Top5ClientiConsumoAnno(2026)