INSERT INTO Utente (email, password, nome, cognome, sesso, data_nascita, lingua_preferita, stile_comunicativo, data_ultimo_accesso) VALUES
    ('mario.rossi@example.com',       'psw_hash_1', 'Mario',      'Rossi',   'M', '1980-01-01', 'ITA', 'formale',   '2025-06-12 10:00:00'),
    ('luisa.bianchi@example.com',     'psw_hash_2', 'Luisa',      'Bianchi', 'F', '1990-05-15', NULL,  'informale', '2025-06-12 18:30:00'),
    ('giovanni.verdi@example.com',    'psw_hash_3', 'Giovanni',   'Verdi',   'M', '1985-03-22', 'ENG',  NULL,       '2025-06-12 11:30:00'),
    ('francesca.neri@example.com',    'psw_hash_4', 'Francesca',  'Neri',    'F', '1995-07-30', 'FRA', 'neutrale',  '2025-06-12 20:45:00'),
    ('alessandro.gialli@example.com', 'psw_hash_5', 'Alessandro', 'Gialli',  'M', '2000-12-12', NULL,   NULL,       NULL);



INSERT INTO Emozione (nome, descrizione, intensita, categoria) VALUES
    ('paura',       'Sensazione di timore',                   0.80, 'negativa'),
    ('sorpresa',    'Reazione a eventi inattesi',             0.60, 'neutra'),
    ('tristezza',   'Sentimento di malinconia',               0.70, 'negativa'),
    ('disgusto',    'Reazione a qualcosa di sgradevole',      0.65, 'negativa'),
    ('rabbia',      'Emozione di irritazione',                0.85, 'negativa'),
    ('aspettativa', 'Attesa di qualcosa',                     0.55, 'neutra'),
    ('gioia',       'Sensazione di felicità',                 0.90, 'positiva'),
    ('fiducia',     'Sentimento di sicurezza e affidabilità', 0.75, 'positiva');



INSERT INTO Profilo_Utente (id_utente, preferenze_comunicative, tratti_personalita, stato_emotivo_prevalente) VALUES
    (1, 'tono: amichevole; argomenti: sport, musica',   'estroverso', 7),
    (2, 'tono: formale; argomenti: politica, economia', 'introverso', 3),
    (3, 'tono: informale; argomenti: tecnologia, arte', NULL,         2),
    (4, 'tono: neutrale; argomenti: viaggi, cucina',    'riflessivo', NULL),
    (5, NULL,                                           NULL,         NULL);



INSERT INTO Preferenze_Utente (id_utente, ricezione_notifiche) VALUES
    (1, TRUE),
    (2, FALSE),
    (3, TRUE),
    (4, FALSE),
    (5, TRUE);



INSERT INTO Accessibilita (id_utente, dimensione_testo) VALUES
    (1, 2),
    (2, 1),
    (3, 3),
    (4, 1),
    (5, 2);



INSERT INTO Configurazione_Privacy (id_utente, consenso_trattamento_dati_personali, consenso_ricezione_comunicazioni_marketing) VALUES
    (1, TRUE,  TRUE),
    (2, FALSE, TRUE),
    (3, FALSE, FALSE),
    (4, TRUE,  TRUE),
    (5, TRUE,  FALSE);



INSERT INTO Notifica (id_utente, titolo, messaggio, tipo, data_lettura) VALUES
    (1, 'Promozione speciale', 'Sconto del 20%',          'promozionale', NULL),
    (2, 'Promozione speciale', 'Sconto del 20%',          'promozionale', NULL),
    (4, 'Promozione speciale', 'Sconto del 20%',          'promozionale', '2025-06-12 20:45:00'),
    (1, 'Notifica di sistema', 'Verifica il tuo account', 'sistema',      '2025-06-12 10:00:00'),
    (2, 'Notifica di sistema', 'Verifica il tuo account', 'sistema',      '2025-06-12 18:30:00'),
    (3, 'Notifica di sistema', 'Verifica il tuo account', 'sistema',      '2025-06-12 11:30:00'),
    (4, 'Notifica di sistema', 'Verifica il tuo account', 'sistema',      NULL),
    (5, 'Notifica di sistema', 'Verifica il tuo account', 'sistema',      NULL);



INSERT INTO Storico_Emotivo (id_utente, id_emozione, intensita) VALUES
    (1, 1, 0.65),  
    (1, 2, 0.65),  
    (1, 3, 0.65),  
    (2, 3, 0.70),  
    (2, 4, 0.70),  
    (2, 5, 0.70),  
    (3, 7, 0.90),  
    (4, 5, 0.85),  
    (4, 6, 0.85),  
    (4, 7, 0.85),  
    (5, 8, 0.75);  



INSERT INTO Interfaccia_Canale (nome, descrizione, tipo, configurazione, stato) VALUES
    ('Chatbot',           'Interfaccia per chatbot',             'chatbot',    'Configurazione Bot',               TRUE),
    ('App Mobile',        'Interfaccia per applicazioni mobile', 'mobile',     'Configurazione App Mobile',        TRUE),
    ('Assistente Vocale', 'Interfaccia per assistente vocale',   'assistente', 'Configurazione Assistente Vocale', TRUE);



INSERT INTO Suggerimento (messaggio, contesto, id_emozione, lingua) VALUES
    ('Per problemi di fatturazione, ti consigliamo di consultare la sezione assistenza o contattare il supporto.',       'assistenza billing',  3, 'ITA'),
    ('Se riscontri errori durante l’accesso, prova a riavviare l’applicazione o aggiornarla.',                           'errore applicazione', 1, 'ITA'),
    ('Per ordinare un prodotto, segui le istruzioni vocali o chiedi assistenza.',                                        'ordine',              7, 'ITA'),
    ('Se hai segnalato un errore, il nostro team lo analizzerà e ti aggiornerà appena possibile.',                       'segnalazione errore', 1, 'ITA'),
    ('Si vous avez des questions sur la facturation, veuillez consulter la section assistance ou contacter le support.', 'assistance billing',  3, 'FRA');



INSERT INTO Risposta (testo, lingua, tono, contesto, id_emozione, id_suggerimento) VALUES
    ('Certo Mario, ecco i piani tariffari disponibili per te: ...',                                       'ITA', 'amichevole',    'richiesta informazioni',   8, 1),
    ('Bonjour Luisa, nous avons reçu votre demande concernant la facturation. Voici comment procéder...', 'FRA', 'cordiale',      'assistenza billing',       3, 5),
    ('Abbiamo ricevuto il tuo screenshot, stiamo analizzando l’errore per fornirti una soluzione.',       'ITA', 'professionale', 'errore applicazione',      1, 2),
    ('Certamente! Puoi dirmi quale prodotto desideri ordinare?',                                          'ITA', 'amichevole',    'ordine',                   7, 3),
    ('La tua prenotazione è stata confermata. Riceverai una notifica a breve.',                           'ITA', 'professionale', 'conferma prenotazione',    6, NULL),
    ('Grazie per la segnalazione, stiamo lavorando per risolvere il problema.',                           'ITA', 'professionale', 'segnalazione errore',      1, 4),
    ('Le informazioni del tuo profilo sono state aggiornate con successo.',                               'ITA', 'amichevole',    'modifica profilo',         8, NULL),
    ('Ecco la spiegazione dettagliata della funzionalità richiesta: ...',                                 'ITA', 'informativa',   'chiarimenti funzionalità', 8, NULL),
    ('Grazie per il tuo feedback positivo! Siamo felici che tutto funzioni.',                             'ITA', 'amichevole',    'feedback positivo',        7, NULL),
    ('Configurazione verificata: tutto è impostato correttamente.',                                       'ITA', 'professionale', 'verifica configurazione',  8, NULL);



INSERT INTO Interazione (id_utente, input, tipo_input, contesto, id_emozione, id_interfaccia, id_risposta, data_inizio, data_fine) VALUES
    (1, 'Buongiorno, vorrei sapere quali sono i piani tariffari disponibili per il mio profilo.', 'testo',    'richiesta informazioni',   8, 1, 1, '2025-06-10 08:20:00', '2025-06-10 08:25:00'),
    (2, 'Bonjour, j’ai un problème avec la facturation de mon compte.',                           'voce',     'assistenza billing',       3, 3, 2, '2025-06-09 12:10:00', '2025-06-09 12:12:00'),
    (3, 'Ho allegato uno screenshot dell’errore che compare quando provo ad accedere.',           'immagine', 'errore applicazione',      1, 2, 3, '2025-06-08 09:20:00', '2025-06-08 09:27:00'),
    (4, 'Vorrei ordinare un prodotto tramite assistente vocale.',                                 'voce',     'ordine',                   7, 2, 4, '2025-06-07 10:15:00', '2025-06-07 10:19:00'),
    (5, 'Ciao, puoi confermare la prenotazione che ho fatto ieri?',                               'testo',    'conferma prenotazione',    6, 1, 5, '2025-06-12 14:55:00', '2025-06-12 15:07:00'),
    (1, 'Invio immagine: il messaggio di errore visualizzato sul mio schermo.',                   'immagine', 'segnalazione errore',      1, 1, 6, '2025-06-10 08:50:00', '2025-06-10 08:57:00'),
    (2, 'Vorrei aggiornare le informazioni del mio profilo.',                                     'testo',    'modifica profilo',         8, 1, 7, '2025-06-12 18:32:00', '2025-06-12 18:35:00'),
    (3, 'Ho bisogno di chiarimenti su una funzionalità specifica.',                               'voce',     'chiarimenti funzionalità', 8, 1, 8, '2025-06-12 11:35:00', '2025-06-12 11:38:00'),
    (4, 'Grazie per l’assistenza, ora tutto funziona perfettamente.',                             'testo',    'feedback positivo',        7, 3, 9, '2025-06-12 20:47:00', '2025-06-12 20:50:00'),
    (5, 'Invio immagine della mia configurazione dopo aver seguito le istruzioni.',               'immagine', 'verifica configurazione',  8, 1, 10, '2025-06-12 10:10:00', '2025-06-12 10:15:00');



INSERT INTO Contenuto_Multimediale (id_interazione, url, tipo, descrizione) VALUES
    (3, 'images/errore_accesso.png', 'immagine',  'Screenshot errore accesso'),
    (4, 'audio/ordine_prodotto.ogg', 'audio',     'Registrazione vocale ordine prodotto'),
    (1, 'images/natura.jpg',         'immagine',  'Foto di un paesaggio naturale.'),
    (2, 'images/grafico.png',        'immagine',  'Grafico a torta sui dati finanziari.'),
    (7, 'audio/voicenote.ogg',       'audio',     'Nota vocale di un utente con un messaggio.'),
    (10, 'docs/contratto.docx',      'documento', 'Contratto firmato dal cliente.');



INSERT INTO Feedback (id_interazione, commento, valutazione) VALUES
    (1,  'Risposta chiara e dettagliata, grazie!',              10),
    (2,  'Supporto rapido, ma la soluzione non era immediata.', 7),
    (3,  'Grazie per l’analisi, attendo aggiornamenti.',        8),
    (4,  'Molto comodo ordinare tramite voce!',                 9),
    (5,  'Prenotazione confermata senza problemi.',             10),
    (6,  'Segnalazione gestita, ma attendo la risoluzione.',    7),
    (7,  'Aggiornamento profilo semplice e veloce.',            9),
    (8,  'Spiegazione chiara della funzionalità.',              8),
    (9,  'Ottimo servizio, tutto risolto.',                     10),
    (10, 'Configurazione verificata, tutto ok.',                10);



INSERT INTO Sessione (id_utente, token, data_inizio, data_fine) VALUES
    (1, 'abc123def456ghi789', '2025-06-10 08:15:00', '2025-06-10 09:00:00'),
    (1, 'jkl987mno654pqr321', '2025-06-11 10:30:00', '2025-06-11 11:45:00'),
    (1, 'stu456vwx123yz0122', '2025-06-12 10:00:00', '2025-06-12 15:30:00'),
    (2, 'ghi789abc123def456', '2025-06-09 12:00:00', '2025-06-09 13:20:00'),
    (2, 'mno654jkl987pqr321', '2025-06-12 18:30:00', '2025-06-12 20:10:00'),
    (3, 'xyz987uvw654rst321', '2025-06-08 09:00:00', '2025-06-08 09:45:00'),
    (3, 'def456ghi789abc123', '2025-06-09 15:15:00', '2025-06-09 16:00:00'),
    (3, 'pqr321stu456vwx123', '2025-06-12 11:30:00', NULL),
    (4, 'uvw654rst321xyz987', '2025-06-07 10:10:00', '2025-06-07 11:00:00'),
    (4, 'lmn321opq654rst987', '2025-06-12 20:45:00', NULL);



INSERT INTO Log_Errori (tipo, messaggio, id_utente) VALUES
    ('autenticazione', 'Tentativo di accesso fallito: password errata.',     1),
    ('autenticazione', 'Account bloccato dopo troppi tentativi di accesso.', 2),
    ('connessione',    'Timeout durante la connessione al server.',          3),
    ('sistema',        'Errore interno del server (500).',                   NULL),
    ('sistema',        'Servizio temporaneamente non disponibile.',          1);



INSERT INTO Politica_Moderazione (nome, descrizione, azione, stato) VALUES
    ('Spam e Flooding',             'Previene l`invio ripetitivo di messaggi identici o promozionali.',    'Limitazione temporanea dell`invio di messaggi.', TRUE),
    ('Fake News',                   'Identifica e contrassegna notizie false o fuorvianti.',               'Segnalazione per revisione manuale.',            TRUE),
    ('Condivisione Dati Sensibili', 'Impedisce la pubblicazione di dati personali sensibili.',             'Oscuramento automatico delle informazioni.',     TRUE),
    ('Violenza e Minacce',          'Monitora contenuti che incitano alla violenza o contengono minacce.', 'Sospensione immediata dell`account.',            TRUE),
    ('Contenuti Espliciti',         'Blocca immagini e video a contenuto sessuale esplicito.',             'Rimozione del contenuto e avvertimento.',        TRUE),
    ('Frode e Phishing',            'Blocca tentativi di truffa e phishing tramite la piattaforma.',       'Segnalazione alle autorità competenti.',         TRUE);



INSERT INTO Moderazione (id_interazione, id_politica) VALUES 
    (3,  3),
    (6,  3),
    (10, 3);



INSERT INTO Metrica (id_interazione, tipo, descrizione, valore, unita, data_creazione) VALUES
    (NULL, 'Errori di Sistema',    'Numero di errori registrati.',     5,   'errori',  '2025-06-12 15:30:00'),        
    (1,    'Tempo Medio Risposta', 'Tempo medio di risposta dell`AI.', 1.4, 'secondi', '2025-06-10 08:30:00'), 
    (2,    'Tempo Medio Risposta', 'Tempo medio di risposta dell`AI.', 3.2, 'secondi', '2025-06-09 12:30:00'), 
    (3,    'Tempo Medio Risposta', 'Tempo medio di risposta dell`AI.', 7.1, 'secondi', '2025-06-08 09:30:00'), 
    (4,    'Tempo Medio Risposta', 'Tempo medio di risposta dell`AI.', 4.5, 'secondi', '2025-06-07 10:30:00'), 
    (5,    'Tempo Medio Risposta', 'Tempo medio di risposta dell`AI.', 1.2, 'secondi', '2025-06-12 15:00:00');
