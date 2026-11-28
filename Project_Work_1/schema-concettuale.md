```mermaid
erDiagram

    CLIENTI {
        int id_cliente PK
        string nome
        string cognome
        string email
        string telefono
    }

    CONTRATTI {
        int id_contratto PK
        int id_cliente FK
        decimal tariffa
        date data_inizio
        date data_fine
        boolean stato
    }

    CONTATORI {
        int id_contatore PK
        string tipologia
        string ubicazione
        string pod
    }

    CONTRATTI_CONTATORI {
        int id_contratto PK, FK
        int id_contatore PK, FK
        date data_associazione
    }

    LETTURE {
        int id_lettura PK
        int id_contatore FK
        date data_lettura
        decimal consumo
    }

    FATTURE {
        int id_fattura PK
        int id_contratto FK
        date data_fattura
        date data_scadenza
        decimal importo
        string stato
    }

    PAGAMENTI {
        int id_pagamento PK
        int id_fattura FK
        date data_pagamento
        decimal importo_pagato
    }

    CLIENTI ||--o{ CONTRATTI : stipula
    CONTRATTI ||--o{ CONTRATTI_CONTATORI : include
    CONTATORI ||--o{ CONTRATTI_CONTATORI : assegnato
    CONTATORI ||--o{ LETTURE : registra
    CONTRATTI ||--o{ FATTURE : genera
    FATTURE ||--o{ PAGAMENTI : riceve

