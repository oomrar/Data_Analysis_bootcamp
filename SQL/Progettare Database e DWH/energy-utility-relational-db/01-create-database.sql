
CREATE DATABASE EnergyUtilityDB
GO

USE EnergyUtilityDB;

CREATE TABLE dbo.Clienti(
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR (50) NOT NULL,
    Cognome VARCHAR (50) NOT NULL,
    Email VARCHAR (50) NOT NULL,
    Telefono VARCHAR (20) NULL
);

CREATE TABLE dbo.Contratti(
    IdContratto INT IDENTITY(1,1) PRIMARY KEY,
    IdCliente INT NOT NULL,
    Tariffa DECIMAL(10,4) NOT NULL,
    DataInizio DATE NOT NULL,
    DataFine DATE NULL,
    Stato VARCHAR (20) NOT NULL,
    FOREIGN KEY (IdCliente) REFERENCES dbo.Clienti (IdCliente),
    CHECK (Tariffa > 0),
    CHECK (DataFine IS NULL OR DataFine >= DataInizio)
);

CREATE TABLE dbo.Contatori(
    IdContatore INT IDENTITY (1,1) PRIMARY KEY,
    Tipologia VARCHAR (50) NOT NULL,
    Ubicazione VARCHAR (50) NOT NULL,
    Pod VARCHAR (16) NOT NULL
);

CREATE TABLE dbo.ContrattoContatore(
    IdContratto INT NOT NULL,
    IdContatore INT NOT NULL,
    FOREIGN KEY (IdContratto) REFERENCES dbo.Contratti (IdContratto),
    FOREIGN KEY (IdContatore) REFERENCES dbo.Contatori (IdContatore),
    PRIMARY KEY (IdContratto, IdContatore),
    DataAssociazione DATE NOT NULL
);

CREATE TABLE dbo.Letture(
    IdLettura INT IDENTITY (1,1) PRIMARY KEY,
    IdContatore INT NOT NULL,
    DataLettura DATE NOT NULL,
    Consumo DECIMAL (10,4) NOT NULL,
    FOREIGN KEY (IdContatore) REFERENCES dbo.Contatori (IdContatore),
    CHECK (Consumo >= 0)
);

CREATE TABLE dbo.Fatture(
    IdFattura INT IDENTITY (1,1) PRIMARY KEY,
    IdContratto INT NOT NULL,
    DataFattura DATE NOT NULL,
    DataScadenza DATE NOT NULL,
    Importo DECIMAL (18,2) NOT NULL,
    Stato VARCHAR (20) NOT NULL,
    FOREIGN KEY (IdContratto) REFERENCES dbo.Contratti (IdContratto),
    CHECK (Importo >= 0)
);

CREATE TABLE dbo.Pagamenti(
    IdPagamento INT IDENTITY (1,1) PRIMARY KEY,
    IdFattura INT NOT NULL,
    DataPagamento DATE NOT NULL,
    ImportoPagato DECIMAL (18,2) NOT NULL,
    FOREIGN KEY (IdFattura) REFERENCES dbo.Fatture (IdFattura),
    CHECK (ImportoPagato >= 0)
);