
CREATE DATABASE Chimica;

USE Chimica;

/* Creazione tabella di parcheggio per l'import dei dati */

CREATE TABLE EsperimentiStaging(
    IdEsperimento VARCHAR (255),
    Data VARCHAR (255),
    Operatore VARCHAR (255),
    Valore VARCHAR (255),
    Molecola VARCHAR (255)
);

/* Importazione da spazio su container e rowterminator personalizzato */
BULK INSERT dbo.EsperimentiStaging
FROM '/tmp/Progetto_Esperimenti.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ';',
    ROWTERMINATOR = '0x0d0a'
);



/* Test sull'import dei dati tabella staging*/
SELECT *
FROM dbo.EsperimentiStaging;

SELECT *
FROM dbo.EsperimentiStaging
WHERE IdEsperimento = 321;

SELECT *
FROM dbo.EsperimentiStaging
WHERE IdEsperimento = 287;



/* Creazione tabella definitiva con vincoli */
CREATE TABLE dbo.Esperimenti(
    IdEsperimento INT NOT NULL PRIMARY KEY,
    Data DATE NOT NULL,
    Operatore VARCHAR (255) NOT NULL,
    Valore DECIMAL (18,10) NOT NULL,
    Molecola VARCHAR (255)
);

ALTER TABLE dbo.Esperimenti
ALTER COLUMN Molecola VARCHAR(255) NOT NULL;

/* TRASFERIMENTO DATI DA TABELLA STAGING A TABELLA DEF */

INSERT INTO dbo.Esperimenti(
    IdEsperimento,
    Data,
    Operatore,
    Valore,
    Molecola
)
SELECT CAST(IdEsperimento AS INT) AS IdEsperimento,
    CAST(CONCAT(RIGHT (Data, 4), '-',
        SUBSTRING(Data, 4,2),'-',
        LEFT (Data, 2)) AS DATE) AS Data,
    Operatore,
    CAST(REPLACE(Valore, ',','.')AS DECIMAL (18,10)) AS Valore,
    Molecola
FROM dbo.EsperimentiStaging;


/* Test sull'import dei dati tabella def*/
SELECT *
FROM dbo.Esperimenti
WHERE IdEsperimento = 1;

SELECT *
FROM dbo.Esperimenti
WHERE IdEsperimento = 2;