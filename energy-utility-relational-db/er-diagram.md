```mermaid
erDiagram

    CLIENTE {
        int id_cliente PK
        string nome
        string cognome
        string email
        string telefono
    }

    CONTRATTO {
        int id_contratto PK
        int id_cliente FK
        decimal tariffa
        date data_inizio
        date data_fine
        boolean stato
    }

    CONTATORE {
        int id_contatore PK
        string tipologia
        string ubicazione
        string pod
    }

    CONTRATTO_CONTATORE {
        int id_contratto PK, FK
        int id_contatore PK, FK
        date data_associazione
    }

    LETTURA {
        int id_lettura PK
        int id_contatore FK
        date data_lettura
        decimal consumo
    }

    FATTURA {
        int id_fattura PK
        int id_contratto FK
        date data_fattura
        date data_scadenza
        decimal importo
        string stato
    }

    PAGAMENTO {
        int id_pagamento PK
        int id_fattura FK
        date data_pagamento
        decimal importo_pagato
    }

    CLIENTE ||--o{ CONTRATTO : stipula
    CONTRATTO ||--o{ CONTRATTO_CONTATORE : include
    CONTATORE ||--o{ CONTRATTO_CONTATORE : assegnato
    CONTATORE ||--o{ LETTURA : registra
    CONTRATTO ||--o{ FATTURA : genera
    FATTURA ||--o{ PAGAMENTO : riceve
```
