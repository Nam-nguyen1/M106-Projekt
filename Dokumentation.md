# Kletterhalle

## 1. Kurzbeschreibung


## 2. ER-Diagramm


## 3. Relationales Modell



### Sektor

| Feld | Datentyp | Beschreibung |
|---|---|---|
| SektorID | INT IDENTITY(1,1), PK | |
| Bezeichnung | VARCHAR(50) | |
| Hoehe_m | DECIMAL(4,1) | |

### Routenbauer

| Feld | Datentyp | Beschreibung |
|---|---|---|
| RoutenbauerID | INT IDENTITY(1,1), PK | |
| Name | VARCHAR(100) | |
| Stundenlohn | DECIMAL(6,2) | |

### Mitglied

| Feld | Datentyp | Beschreibung |
|---|---|---|
| MitgliedID | INT IDENTITY(1,1), PK | |
| Vorname | VARCHAR(50) | |
| Nachname | VARCHAR(50) | |
| Geburtsdatum | DATE | |
| HatAbo | BIT | |

### Route

| Feld | Datentyp | Beschreibung |
|---|---|---|
| RouteID | INT IDENTITY(1,1), PK | |
| Name | VARCHAR(80) | |
| Schwierigkeit | VARCHAR(5) | |
| ErstelltAm | DATE | |
| Aktiv | BIT | |
| SektorID | INT, FK → Sektor | |
| RoutenbauerID | INT, FK → Routenbauer | |

### Begehung

| Feld | Datentyp | Beschreibung |
|---|---|---|
| BegehungID | INT IDENTITY(1,1), PK | |
| MitgliedID | INT, FK → Mitglied | |
| RouteID | INT, FK → Route | |
| Datum | DATETIME | |
| Versuche | INT | |
| Geschafft | BIT | |

### Bewertung

| Feld | Datentyp | Beschreibung |
|---|---|---|
| BewertungID | INT IDENTITY(1,1), PK | |
| RouteID | INT, FK → Route | |
| MitgliedID | INT, FK → Mitglied | |
| Sterne | INT | |
| Kommentar | VARCHAR(200) | |



## 6. Tests

| Test-ID | Beschreibung | Eingabe | Erwartetes Resultat |
|---|---|---|---|
| SP01 | Normalfall | | |
| SP02 | Fehlerfall | | |
| SP03 | Sonderfall | | |
| FN01 | Normalfall | | |
| FN02 | Fehlerfall | | |
| FN03 | Sonderfall | | |