USE EnergyUtilityDB;
GO

CREATE NONCLUSTERED INDEX IX_Letture_DataLettura_IdContatore
ON dbo.Letture (DataLettura, IdContatore)
INCLUDE (Consumo);
GO


CREATE NONCLUSTERED INDEX IX_Contratti_Stato_IdCliente
ON dbo.Contratti (Stato, IdCliente);
GO

CREATE NONCLUSTERED INDEX IX_Letture_IdContatore_DataLettura
ON dbo.Letture (IdContatore, DataLettura)
INCLUDE (Consumo);
GO
