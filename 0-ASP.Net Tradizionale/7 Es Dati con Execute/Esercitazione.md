# Esercitazione – Gestione venditori con ADO.NET e Server.Execute in ASP.NET MVC

**Classe:** Quinta – Informatica | **Tecnologie:** ASP.NET MVC su .NET Framework 4.8 (C#), SQL Server, ADO.NET, Bootstrap 5
**Durata indicativa:** 4 ore

## 1. Scenario

Un'azienda di distribuzione del Piemonte vuole gestire l'elenco dei propri venditori e delle vendite effettuate. Tutti i dati sono contenuti in **un'unica tabella** (nessuna relazione tra tabelle: denormalizzazione voluta per semplificare l'esercizio).

## 2. Database

Creare il database `VenditeDB` e la tabella `Venditori` con lo script seguente.

```sql
CREATE DATABASE VenditeDB;
GO
USE VenditeDB;
GO

CREATE TABLE Venditori (
    Id            INT IDENTITY(1,1) PRIMARY KEY,
    Nome          NVARCHAR(50)  NOT NULL,
    Cognome       NVARCHAR(50)  NOT NULL,
    Email         NVARCHAR(100) NOT NULL,
    Provincia     NVARCHAR(30)  NOT NULL,   -- provincia di residenza (Piemonte)
    Categoria     NVARCHAR(30)  NOT NULL
        CHECK (Categoria IN ('Tecnologia','Arredamento','Abbigliamento')),
    Prodotto      NVARCHAR(60)  NOT NULL,
    PrezzoUnitario DECIMAL(10,2) NOT NULL,
    Quantita      INT           NOT NULL,
    DataVendita   DATE          NOT NULL
);
GO

INSERT INTO Venditori (Nome, Cognome, Email, Provincia, Categoria, Prodotto, PrezzoUnitario, Quantita, DataVendita) VALUES
-- 1 Marco Rossi (Torino)
('Marco','Rossi','marco.rossi@azienda.it','Torino','Tecnologia','Notebook 15"',650.00,3,'2026-01-12'),
('Marco','Rossi','marco.rossi@azienda.it','Torino','Tecnologia','Monitor 27"',210.00,5,'2026-02-03'),
('Marco','Rossi','marco.rossi@azienda.it','Torino','Tecnologia','Mouse wireless',19.90,20,'2026-02-18'),
('Marco','Rossi','marco.rossi@azienda.it','Torino','Tecnologia','Tastiera meccanica',79.00,6,'2026-03-05'),
('Marco','Rossi','marco.rossi@azienda.it','Torino','Tecnologia','Router WiFi 6',99.00,4,'2026-03-22'),
-- 2 Giulia Bianchi (Cuneo)
('Giulia','Bianchi','giulia.bianchi@azienda.it','Cuneo','Arredamento','Divano 3 posti',780.00,2,'2026-01-20'),
('Giulia','Bianchi','giulia.bianchi@azienda.it','Cuneo','Arredamento','Tavolo in rovere',450.00,3,'2026-02-11'),
('Giulia','Bianchi','giulia.bianchi@azienda.it','Cuneo','Arredamento','Sedia ergonomica',130.00,10,'2026-03-01'),
('Giulia','Bianchi','giulia.bianchi@azienda.it','Cuneo','Arredamento','Libreria',220.00,4,'2026-03-15'),
('Giulia','Bianchi','giulia.bianchi@azienda.it','Cuneo','Arredamento','Lampada da terra',65.00,8,'2026-04-02'),
-- 3 Luca Verdi (Alessandria)
('Luca','Verdi','luca.verdi@azienda.it','Alessandria','Abbigliamento','Giacca invernale',140.00,12,'2026-01-08'),
('Luca','Verdi','luca.verdi@azienda.it','Alessandria','Abbigliamento','Jeans',55.00,30,'2026-01-25'),
('Luca','Verdi','luca.verdi@azienda.it','Alessandria','Abbigliamento','Camicia',39.90,25,'2026-02-14'),
('Luca','Verdi','luca.verdi@azienda.it','Alessandria','Abbigliamento','Scarpe sportive',85.00,15,'2026-03-09'),
('Luca','Verdi','luca.verdi@azienda.it','Alessandria','Abbigliamento','Cappotto',210.00,5,'2026-03-28'),
-- 4 Sara Neri (Novara)
('Sara','Neri','sara.neri@azienda.it','Novara','Tecnologia','Smartphone',480.00,6,'2026-01-15'),
('Sara','Neri','sara.neri@azienda.it','Novara','Tecnologia','Tablet 10"',310.00,4,'2026-02-07'),
('Sara','Neri','sara.neri@azienda.it','Novara','Tecnologia','Cuffie bluetooth',89.00,12,'2026-02-27'),
('Sara','Neri','sara.neri@azienda.it','Novara','Tecnologia','Smartwatch',199.00,7,'2026-03-18'),
('Sara','Neri','sara.neri@azienda.it','Novara','Tecnologia','Powerbank',29.00,25,'2026-04-04'),
-- 5 Andrea Gallo (Asti)
('Andrea','Gallo','andrea.gallo@azienda.it','Asti','Arredamento','Letto matrimoniale',620.00,2,'2026-01-30'),
('Andrea','Gallo','andrea.gallo@azienda.it','Asti','Arredamento','Armadio 4 ante',540.00,2,'2026-02-19'),
('Andrea','Gallo','andrea.gallo@azienda.it','Asti','Arredamento','Comodino',70.00,10,'2026-03-03'),
('Andrea','Gallo','andrea.gallo@azienda.it','Asti','Arredamento','Specchio da parete',95.00,6,'2026-03-24'),
('Andrea','Gallo','andrea.gallo@azienda.it','Asti','Arredamento','Tappeto',120.00,5,'2026-04-10'),
-- 6 Elena Conti (Biella)
('Elena','Conti','elena.conti@azienda.it','Biella','Abbigliamento','Maglione in lana',75.00,20,'2026-01-11'),
('Elena','Conti','elena.conti@azienda.it','Biella','Abbigliamento','Sciarpa',29.00,40,'2026-01-29'),
('Elena','Conti','elena.conti@azienda.it','Biella','Abbigliamento','Cappello',19.00,35,'2026-02-22'),
('Elena','Conti','elena.conti@azienda.it','Biella','Abbigliamento','Guanti',24.00,30,'2026-03-12'),
('Elena','Conti','elena.conti@azienda.it','Biella','Abbigliamento','Giubbotto',160.00,8,'2026-04-06'),
-- 7 Paolo Ferrari (Torino)
('Paolo','Ferrari','paolo.ferrari@azienda.it','Torino','Arredamento','Scrivania',260.00,6,'2026-01-17'),
('Paolo','Ferrari','paolo.ferrari@azienda.it','Torino','Arredamento','Cassettiera',150.00,7,'2026-02-09'),
('Paolo','Ferrari','paolo.ferrari@azienda.it','Torino','Arredamento','Poltrona',330.00,3,'2026-03-14'),
('Paolo','Ferrari','paolo.ferrari@azienda.it','Torino','Arredamento','Mensola',25.00,40,'2026-03-30'),
('Paolo','Ferrari','paolo.ferrari@azienda.it','Torino','Arredamento','Cucina componibile',1800.00,1,'2026-04-12'),
-- 8 Chiara Moretti (Vercelli)
('Chiara','Moretti','chiara.moretti@azienda.it','Vercelli','Tecnologia','Stampante laser',189.00,5,'2026-01-23'),
('Chiara','Moretti','chiara.moretti@azienda.it','Vercelli','Tecnologia','Webcam HD',45.00,18,'2026-02-16'),
('Chiara','Moretti','chiara.moretti@azienda.it','Vercelli','Tecnologia','SSD 1TB',95.00,14,'2026-03-07'),
('Chiara','Moretti','chiara.moretti@azienda.it','Vercelli','Tecnologia','Hard disk esterno',70.00,10,'2026-03-26'),
('Chiara','Moretti','chiara.moretti@azienda.it','Vercelli','Tecnologia','Gaming PC',1250.00,2,'2026-04-14'),
-- 9 Davide Costa (Verbano-Cusio-Ossola)
('Davide','Costa','davide.costa@azienda.it','Verbano-Cusio-Ossola','Abbigliamento','Giacca da montagna',230.00,6,'2026-01-14'),
('Davide','Costa','davide.costa@azienda.it','Verbano-Cusio-Ossola','Abbigliamento','Scarponi',145.00,9,'2026-02-05'),
('Davide','Costa','davide.costa@azienda.it','Verbano-Cusio-Ossola','Abbigliamento','Pantaloni tecnici',89.00,14,'2026-02-25'),
('Davide','Costa','davide.costa@azienda.it','Verbano-Cusio-Ossola','Abbigliamento','Zaino',110.00,8,'2026-03-19'),
('Davide','Costa','davide.costa@azienda.it','Verbano-Cusio-Ossola','Abbigliamento','Calze termiche',12.00,60,'2026-04-08'),
-- 10 Francesca Ricci (Cuneo)
('Francesca','Ricci','francesca.ricci@azienda.it','Cuneo','Tecnologia','Console di gioco',420.00,4,'2026-01-27'),
('Francesca','Ricci','francesca.ricci@azienda.it','Cuneo','Tecnologia','Televisore 55"',540.00,3,'2026-02-12'),
('Francesca','Ricci','francesca.ricci@azienda.it','Cuneo','Tecnologia','Soundbar',150.00,6,'2026-03-10'),
('Francesca','Ricci','francesca.ricci@azienda.it','Cuneo','Tecnologia','Fotocamera',680.00,2,'2026-03-31'),
('Francesca','Ricci','francesca.ricci@azienda.it','Cuneo','Tecnologia','Drone',350.00,3,'2026-04-15');
```

Province del Piemonte da usare: Alessandria, Asti, Biella, Cuneo, Novara, Torino, Verbano-Cusio-Ossola, Vercelli.
Il totale vendite di una provincia è `SUM(PrezzoUnitario * Quantita)`.

## 3. Requisiti funzionali

1. **Elenco venditori**: la pagina iniziale mostra **tutti i record** in una tabella HTML (equivalente della DataGridView/GridView) formattata con **Bootstrap** (`table table-striped table-hover table-bordered`, container, card, ecc.).
2. **Modifica**: cliccando su una riga (o su un pulsante "Modifica") si apre un **form** precompilato con i dati del record; al salvataggio il record viene aggiornato nel database (`UPDATE`) e si ritorna all'elenco. Il form deve validare i campi (obbligatori, email valida, quantità > 0, prezzo ≥ 0) e usare per Provincia e Categoria delle select.
3. **Filtro per categoria**: sopra la tabella c'è una `<select>` delle categorie. Le categorie devono essere **caricate dinamicamente dal database, ciascuna una sola volta** (`SELECT DISTINCT Categoria ...`), con la voce iniziale "Tutte". Al cambio del valore la tabella viene filtrata (submit del form GET o chiamata AJAX).
4. **Totale per provincia con `Server.Execute`**: una seconda `<select>` contiene le province del Piemonte. Al cambio del valore (submit del form GET) il controller calcola il **totale di vendita di tutti i prodotti dei venditori di quella provincia** invocando **`Server.Execute`** verso una risorsa separata (`TotaleProvincia.ashx` oppure `TotaleProvincia.aspx`) passando la provincia in query string, es. `Server.Execute("~/TotaleProvincia.ashx?provincia=Cuneo", writer)`. L'output (HTML o testo con il totale) catturato nello `StringWriter` viene salvato nel ViewModel/`ViewBag` e mostrato nella pagina in un'alert Bootstrap. La risorsa chiamata legge `provincia`, esegue la query parametrica `SELECT SUM(PrezzoUnitario * Quantita) FROM Venditori WHERE Provincia = @prov` (gestire `DBNull` → 0, validare il parametro) e scrive il risultato con `Response.Write`.
5. L'accesso ai dati usa **ADO.NET** (`SqlConnection`, `SqlCommand`, query sempre parametriche): `ExecuteReader` per le letture, `ExecuteNonQuery` per l'update, `ExecuteScalar` per il totale (dentro la risorsa eseguita con `Server.Execute`).

## 4. Requisiti architetturali (MVC)

Creare un progetto **ASP.NET MVC 5** (Visual Studio, .NET Framework 4.8) con la struttura:

```
Models/
    Venditore.cs              // classe con le proprietà e le Data Annotations
    VenditoriViewModel.cs     // lista venditori + categorie + province + filtro + totale
Controllers/
    VenditoriController.cs    // Index(categoria, provincia), Modifica(id) GET/POST
Views/Venditori/
    Index.cshtml              // select, tabella Bootstrap, totale
    Modifica.cshtml           // form di modifica
```

- La connection string è in `Web.config` (o `appsettings.json`).
- `Server.Execute` esiste solo in ASP.NET su .NET Framework: usare quindi il progetto MVC 5 (non ASP.NET Core). Nel controller si usa `Server.Execute(percorso, writer)` con `writer` di tipo `StringWriter`; ricordare che la risorsa eseguita non passa dal routing MVC (usare un `.ashx`/`.aspx` fisico o escluderlo con `routes.IgnoreRoute`).
- Le view **non** contengono logica di accesso ai dati.

## 5. Consegna

Consegnare: script SQL, progetto MVC compresso (senza `bin`/`obj`) e breve relazione (max 1 pagina) che spieghi la differenza tra `Server.Execute`, `Server.Transfer` e `Response.Redirect`, il ruolo di `ExecuteReader`/`ExecuteNonQuery`/`ExecuteScalar` e perché si usano query parametriche.
