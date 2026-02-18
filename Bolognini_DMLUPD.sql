-- Registrazione di un nuovo utente nel sistema
INSERT INTO Utente (email, password, nome, cognome, sesso, data_nascita, lingua_preferita) 
VALUES ('luca.neri@example.com', 'hashed_password_6', 'Luca', 'Neri', 'M', '1990-05-15', 'ITA');



-- Autenticazione e gestione della sessione utente
SELECT * 
FROM Utente 
WHERE email = 'mario.rossi@example.com' AND password = 'psw_hash_1';

INSERT INTO Sessione (id_utente, token, data_inizio, data_fine) 
VALUES (1, 'abc789def654ghi123', '2025-02-13 08:00:00', '2025-02-13 09:00:00');



-- Registrazione di una nuova interazione tra utente e robot
INSERT INTO Interazione (id_utente, input, tipo_input, contesto, id_emozione, id_interfaccia, id_risposta) 
VALUES (1, 'Puoi aiutarmi a prepararmi per un esame?', 'testo', 'preparazione esame', 6, 1, 1);



-- Memorizzazione delle emozioni durante l’interazione
INSERT INTO Storico_Emotivo (id_utente, id_emozione, intensita)
VALUES (1, 7, 0.85);



-- Aggiornamento dell'email dell'utente 
UPDATE Utente 
SET email = 'luca.neri1@example.com'
WHERE id_utente = 6;



-- Aggiornamento delle preferenze comunicative nel Profilo_Utente
UPDATE Profilo_Utente
SET preferenze_comunicative = 'tono: informale; argomenti: tecnologia, sport'
WHERE id_utente = 1;



-- Aggiornamento della data di lettura di una notifica
UPDATE Notifica
SET data_lettura = CURRENT_TIMESTAMP
WHERE id_notifica = 2;



-- Aggiornamento delle impostazioni di accessibilità (dimensione del testo)
UPDATE Accessibilita
SET dimensione_testo = 3
WHERE id_utente = 1;



-- Aggiornamento della data dell'ultimo accesso per un utente
UPDATE Utente
SET data_ultimo_accesso = CURRENT_TIMESTAMP
WHERE id_utente = 1;
