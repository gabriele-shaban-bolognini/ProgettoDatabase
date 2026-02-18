CREATE TYPE Sesso AS ENUM('M', 'F', 'A');

CREATE DOMAIN Lingua AS VARCHAR(3) CHECK (char_length(VALUE) = 3);

CREATE TABLE Utente (
    id_utente           SERIAL PRIMARY KEY, 
    email               VARCHAR(255) NOT NULL UNIQUE, 
    password            VARCHAR(255) NOT NULL, 
    nome                VARCHAR(255) NOT NULL, 
    cognome             VARCHAR(255) NOT NULL, 
    sesso               Sesso NOT NULL, 
    data_nascita        DATE NOT NULL, 
    lingua_preferita    Lingua, 
    stile_comunicativo  TEXT, 
    data_ultimo_accesso TIMESTAMP,
    data_creazione      TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_aggiornamento  TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE DOMAIN Intensita_Emozione AS DECIMAL(3,2) CHECK (VALUE >= 0 AND VALUE <= 1);

CREATE TABLE Emozione (
    id_emozione        SERIAL PRIMARY KEY, 
    nome               VARCHAR(11) NOT NULL UNIQUE, 
    descrizione        TEXT NOT NULL, 
    intensita          Intensita_Emozione NOT NULL, 
    categoria          VARCHAR(255) NOT NULL,
    data_creazione     TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Profilo_Utente (
    id_utente                INTEGER PRIMARY KEY REFERENCES Utente(id_utente), 
    preferenze_comunicative  TEXT, 
    tratti_personalita       TEXT, 
    stato_emotivo_prevalente INTEGER REFERENCES Emozione(id_emozione),
    data_aggiornamento       TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Preferenze_Utente (
    id_utente           INTEGER PRIMARY KEY REFERENCES Utente(id_utente), 
    ricezione_notifiche BOOLEAN DEFAULT TRUE NOT NULL,
    data_aggiornamento  TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Accessibilita (
    id_utente          INTEGER PRIMARY KEY REFERENCES Utente(id_utente), 
    dimensione_testo   INTEGER DEFAULT 1 NOT NULL,
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Configurazione_Privacy (
    id_utente                                  INTEGER PRIMARY KEY REFERENCES Utente(id_utente),  
    consenso_trattamento_dati_personali        BOOLEAN DEFAULT FALSE NOT NULL, 
    consenso_ricezione_comunicazioni_marketing BOOLEAN DEFAULT FALSE NOT NULL,
    data_aggiornamento                         TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TYPE Tipo_Notifica AS ENUM('sistema', 'promozionale');

CREATE TABLE Notifica (
    id_notifica    SERIAL PRIMARY KEY, 
    id_utente      INTEGER NOT NULL REFERENCES Utente(id_utente), 
    titolo         VARCHAR(255) NOT NULL, 
    messaggio      TEXT NOT NULL, 
    tipo           Tipo_Notifica NOT NULL, 
    data_lettura   TIMESTAMP, 
    data_creazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Storico_Emotivo (
    id_storico  SERIAL PRIMARY KEY,  
    id_utente   INTEGER NOT NULL REFERENCES Utente(id_utente), 
    id_emozione INTEGER NOT NULL REFERENCES Emozione(id_emozione), 
    intensita   Intensita_Emozione NOT NULL, 
    data        TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Interfaccia_Canale (
    id_interfaccia     SERIAL PRIMARY KEY,  
    nome               VARCHAR(255) NOT NULL, 
    descrizione        TEXT NOT NULL, 
    tipo               VARCHAR(255) NOT NULL, 
    configurazione     TEXT NOT NULL, 
    stato              BOOLEAN DEFAULT FALSE NOT NULL, 
    data_creazione     TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL, 
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Suggerimento (
    id_suggerimento    SERIAL PRIMARY KEY,   
    messaggio          TEXT NOT NULL, 
    contesto           TEXT NOT NULL, 
    id_emozione        INTEGER NOT NULL REFERENCES Emozione(id_emozione), 
    lingua             Lingua NOT NULL, 
    data_creazione     TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL, 
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Risposta (
    id_risposta        SERIAL PRIMARY KEY, 
    testo              TEXT NOT NULL, 
    lingua             Lingua, 
    tono               VARCHAR(255) NOT NULL, 
    contesto           TEXT NOT NULL, 
    id_emozione        INTEGER NOT NULL REFERENCES Emozione(id_emozione), 
    id_suggerimento    INTEGER REFERENCES Suggerimento(id_suggerimento), 
    data_creazione     TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL, 
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Interazione (
    id_interazione    SERIAL PRIMARY KEY, 
    id_utente         INTEGER NOT NULL REFERENCES Utente(id_utente),  
    input             TEXT NOT NULL, 
    tipo_input        VARCHAR(255) NOT NULL, 
    contesto          TEXT NOT NULL, 
    data_inizio       TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_fine         TIMESTAMP,
    id_emozione       INTEGER NOT NULL REFERENCES Emozione(id_emozione),  
    id_interfaccia    INTEGER NOT NULL REFERENCES Interfaccia_Canale(id_interfaccia), 
    id_risposta       INTEGER NOT NULL REFERENCES Risposta(id_risposta)
);



CREATE TABLE Traduzione (
    id_traduzione  SERIAL PRIMARY KEY,  
    id_risposta    INTEGER NOT NULL REFERENCES Risposta(id_risposta), 
    lingua         Lingua NOT NULL, 
    testo_tradotto TEXT NOT NULL, 
    data_creazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL, 
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Contenuto_Multimediale (
    id_contenuto   SERIAL PRIMARY KEY, 
    id_interazione INTEGER NOT NULL REFERENCES Interazione(id_interazione), 
    url            TEXT NOT NULL, 
    tipo           VARCHAR(255) NOT NULL, 
    descrizione    TEXT NOT NULL, 
    data_creazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Feedback (
    id_feedback    SERIAL PRIMARY KEY,    
    id_interazione INTEGER NOT NULL REFERENCES Interazione(id_interazione), 
    commento       TEXT NOT NULL, 
    valutazione    SMALLINT CHECK (valutazione >= 0 AND valutazione <= 10), 
    data_creazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Sessione (
    id_sessione SERIAL PRIMARY KEY,     
    id_utente   INTEGER NOT NULL REFERENCES Utente(id_utente), 
    token       TEXT NOT NULL, 
    data_inizio TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL, 
    data_fine   TIMESTAMP 
);



CREATE TABLE Log_Errori (
    id_log         SERIAL PRIMARY KEY,      
    tipo           VARCHAR(255) NOT NULL, 
    messaggio      TEXT NOT NULL, 
    id_utente      INTEGER REFERENCES Utente(id_utente), 
    data_creazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Politica_Moderazione(
    id_politica        SERIAL PRIMARY KEY, 
    nome               VARCHAR(255) NOT NULL, 
    descrizione        TEXT NOT NULL, 
    azione             TEXT NOT NULL, 
    stato              BOOLEAN DEFAULT FALSE NOT NULL, 
    data_creazione     TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL, 
    data_aggiornamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);



CREATE TABLE Moderazione(
    id_moderazione SERIAL PRIMARY KEY,
    id_interazione INTEGER REFERENCES Interazione(id_interazione), 
    id_politica    INTEGER REFERENCES Politica_Moderazione(id_politica)
);



CREATE TABLE Metrica(
    id_metrica     SERIAL PRIMARY KEY, 
    id_interazione INTEGER REFERENCES Interazione(id_interazione),
    tipo           VARCHAR(255) NOT NULL, 
    descrizione    TEXT NOT NULL, 
    valore         DECIMAL(10, 2) NOT NULL, 
    unita          TEXT NOT NULL, 
    data_creazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);
