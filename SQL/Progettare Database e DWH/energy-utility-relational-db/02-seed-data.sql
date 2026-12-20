USE EnergyUtilityDB;
GO

SET DATEFORMAT ymd;
GO

INSERT INTO dbo.Clienti (Nome, Cognome, Email, Telefono)
VALUES
    ('Marco', 'Serra', 'marco.serra@email.it', '3401122334'),
    ('Elena', 'Murgia', 'elena.murgia@email.it', '3475566778'),
    ('Luca', 'Piras', 'luca.piras@email.it', NULL),
    ('Giulia', 'Sanna', 'giulia.sanna@email.it', '3398899001'),
    ('Matteo', 'Melis', 'matteo.melis@email.it', '3284433221');
GO

INSERT INTO dbo.Contratti (IdCliente, Tariffa, DataInizio, DataFine, Stato)
VALUES
    (1, 0.1450, '20250115', '20251231', 'Cessato'),
    (2, 0.1380, '20260101', NULL, 'Attivo'),
    (2, 0.1520, '20260210', NULL, 'Attivo'),
    (3, 0.1290, '20250601', NULL, 'Attivo'),
    (4, 0.1610, '20250301', '20260301', 'Cessato'),
    (5, 0.1415, '20260401', NULL, 'Attivo');
GO

INSERT INTO dbo.Contatori (Tipologia, Ubicazione, Pod)
VALUES
    ('Monofase 3 kW', 'Via Roma 12, Cagliari', 'IT001E10293847'),
    ('Monofase 4.5 kW', 'Via Dante 45, Cagliari', 'IT001E56473829'),
    ('Trifase 10 kW', 'Viale Marconi 88, Quartu S.E.', 'IT001E99887766'),
    ('Monofase 3 kW', 'Via Garibaldi 7, Oristano', 'IT001E11223344'),
    ('Monofase 6 kW', 'Via Mazzini 30, Sassari', 'IT001E55667788');
GO

INSERT INTO dbo.ContrattoContatore (IdContratto, IdContatore, DataAssociazione)
VALUES
    (1, 1, '20250115'),
    (2, 1, '20260101'),
    (3, 2, '20260210'),
    (4, 3, '20250601'),
    (4, 4, '20250601'),
    (5, 5, '20250301'),
    (6, 5, '20260401');
GO

INSERT INTO dbo.Letture (IdContatore, DataLettura, Consumo)
VALUES
    (1, '20250630', 1120.5000),
    (1, '20251231', 1245.7500),
    (1, '20260630', 980.2500),
    (2, '20260531', 640.0000),
    (2, '20260831', 810.4000),
    (3, '20251231', 3450.8000),
    (3, '20260630', 3890.1500),
    (4, '20260630', 512.3000),
    (5, '20260228', 1500.0000),
    (5, '20260930', 1320.6000);
GO

INSERT INTO dbo.Fatture (IdContratto, DataFattura, DataScadenza, Importo, Stato)
VALUES
    (1, '20250710', '20250731', 162.47, 'Pagata'),
    (1, '20260112', '20260202', 180.63, 'Pagata'),
    (2, '20260710', '20260731', 135.27, 'Pagata'),
    (3, '20260910', '20260930', 123.18, 'Parzialmente Pagata'),
    (4, '20260715', '20260805', 567.91, 'Pagata'),
    (5, '20260310', '20260331', 241.50, 'Scaduta'),
    (6, '20261010', '20261031', 186.86, 'Emessa');
GO

INSERT INTO dbo.Pagamenti (IdFattura, DataPagamento, ImportoPagato)
VALUES
    (1, '20250725', 162.47),
    (2, '20260128', 180.63),
    (3, '20260729', 135.27),
    (4, '20260920', 60.00),
    (5, '20260801', 567.91);
GO

