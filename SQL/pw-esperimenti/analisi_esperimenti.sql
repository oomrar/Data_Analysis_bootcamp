
/*
In un laboratorio chimico è stato introdotto un nuovo macchinario per eseguire gli esperimenti su determinate molecole.
Sono interessate dal macchinario le molecole:
•	il cui nome inizia AB e finisce con D;
•	il cui nome inizia con F e NON finisce per P.
Il macchinario è stato introdotto in data 1 maggio 2020.
Lo scopo dell’analisi è quello di analizzare per ogni operatore come è variato il valore ottenuto degli esperimenti su tali molecole, prima e dopo la data di cambio del macchinario.
*/


/* Filtro sulle molecole da analizzare */
SELECT *
FROM dbo.Esperimenti
WHERE (Molecola LIKE 'AB%'
AND Molecola LIKE '%D')
OR 
(Molecola LIKE 'F%'
AND Molecola NOT LIKE '%P')

/* Verificare comportamento prima e dopo il 1 maggio 2020 */



-- METODO 1: Analisi con CTE Separate (Problematica)
WITH DatiPre AS(
    SELECT Operatore, AVG(Valore) AS MediaValorePre
    FROM dbo.Esperimenti
    WHERE
    (
        (Molecola LIKE 'AB%'
        AND Molecola LIKE '%D')
        OR 
        (Molecola LIKE 'F%'
        AND Molecola NOT LIKE '%P')
    )
    AND 
    Data < '20200501'
    GROUP BY Operatore),
    DatiPost AS (
    SELECT Operatore, AVG(Valore) AS MediaValorePost
    FROM dbo.Esperimenti
    WHERE
    (
        (Molecola LIKE 'AB%'
        AND Molecola LIKE '%D')
        OR 
        (Molecola LIKE 'F%'
        AND Molecola NOT LIKE '%P')
    )
    AND 
    Data >= '20200501'
    GROUP BY Operatore   
    )

SELECT DatiPre.Operatore, MediaValorePre, MediaValorePost, 
    MediaValorePost-MediaValorePre AS DifferenzaPostPre,
    (MediaValorePost-MediaValorePre)/MediaValorePre AS DifferenzaPercentuale
FROM DatiPre
INNER JOIN DatiPost 
    ON DatiPre.Operatore = DatiPost.Operatore;


-- METODO 2: Unica CTE per il filtro sui dati
WITH DatiFiltrati AS (
    SELECT *
    FROM dbo.Esperimenti
    WHERE (Molecola LIKE 'AB%'
            AND Molecola LIKE '%D')
            OR 
            (Molecola LIKE 'F%'
            AND Molecola NOT LIKE '%P')  
),
DatiPre AS (
    SELECT Operatore, AVG(Valore) AS MediaValorePre
    FROM DatiFiltrati
    WHERE Data < '20200501'
    GROUP BY Operatore 
),
DatiPost AS (
    SELECT Operatore, AVG(Valore) AS MediaValorePost
    FROM DatiFiltrati
    WHERE Data >= '20200501'
    GROUP BY Operatore 
)

SELECT DatiPre.Operatore, DatiPre.MediaValorePre, DatiPost.MediaValorePost, 
    MediaValorePost-MediaValorePre AS DifferenzaPostPre,
    (MediaValorePost-MediaValorePre)/MediaValorePre AS DifferenzaPercentuale
FROM DatiPre
INNER JOIN DatiPost 
    ON DatiPre.Operatore = DatiPost.Operatore;


-- METODO 3: Filtro sulla data all'interno di un'unica query
WITH DatiPerOperatore AS (
SELECT Operatore,
    AVG(CASE WHEN Data < '20200501' THEN Valore ELSE NULL END) AS MediaPre,
    AVG(CASE WHEN Data >= '20200501' THEN Valore ELSE NULL END) AS MediaPost
FROM dbo.Esperimenti
WHERE (Molecola LIKE 'AB%'
    AND Molecola LIKE '%D')
    OR 
    (Molecola LIKE 'F%'
    AND Molecola NOT LIKE '%P'
    )
GROUP BY Operatore
)

SELECT Operatore,
    MediaPre, 
    MediaPost,
    MediaPost-MediaPre AS Differenza,
    CASE WHEN MediaPre = 0 THEN NULL ELSE (MediaPost-MediaPre)/MediaPre END AS DifferenzaPercentuale
FROM DatiPerOperatore;