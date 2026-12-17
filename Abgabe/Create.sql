USE master;
GO

DROP DATABASE IF EXISTS M106_Projekt;
GO

CREATE DATABASE M106_Projekt;
GO

USE M106_Projekt;
GO


CREATE TABLE Sektor (
    SektorID    INT           IDENTITY(1,1) NOT NULL,
    Bezeichnung NVARCHAR(50)  NOT NULL,
    Hoehe_m     DECIMAL(4,1)  NOT NULL,
    CONSTRAINT PK_Sektor PRIMARY KEY (SektorID),
    CONSTRAINT CK_Sektor_Hoehe CHECK (Hoehe_m > 0)
);
GO

CREATE TABLE Routenbauer (
    RoutenbauerID INT           IDENTITY(1,1) NOT NULL,
    Name          NVARCHAR(100) NOT NULL,
    Stundenlohn   DECIMAL(6,2)  NOT NULL,
    CONSTRAINT PK_Routenbauer PRIMARY KEY (RoutenbauerID),
    CONSTRAINT CK_Routenbauer_Stundenlohn CHECK (Stundenlohn > 0)
);
GO

CREATE TABLE Mitglied (
    MitgliedID   INT IDENTITY(1,1) PRIMARY KEY,
    Vorname      VARCHAR(50) NOT NULL,
    Nachname     VARCHAR(50) NOT NULL,
    Geburtsdatum DATE,
    HatAbo       BIT NOT NULL DEFAULT 0
);
GO

CREATE TABLE Route (
    RouteID       INT IDENTITY(1,1) PRIMARY KEY,
    Name          VARCHAR(80) NOT NULL,
    Schwierigkeit VARCHAR(5),
    ErstelltAm    DATE NOT NULL,
    Aktiv         BIT NOT NULL DEFAULT 1,
    SektorID      INT NOT NULL,
    RoutenbauerID INT,
    FOREIGN KEY (SektorID)      REFERENCES Sektor(SektorID),
    FOREIGN KEY (RoutenbauerID) REFERENCES Routenbauer(RoutenbauerID)
);
GO


CREATE TABLE Begehung (
    BegehungID  INT IDENTITY(1,1) PRIMARY KEY,
    MitgliedID  INT      NOT NULL,
    RouteID     INT      NOT NULL,
    Datum       DATETIME NOT NULL,
    Versuche    INT      NOT NULL,
    Geschafft   BIT      NOT NULL,
    FOREIGN KEY (MitgliedID) REFERENCES Mitglied(MitgliedID),
    FOREIGN KEY (RouteID)    REFERENCES Route(RouteID)
);
GO

CREATE TABLE Bewertung (
    BewertungID INT IDENTITY(1,1) PRIMARY KEY,
    RouteID     INT          NOT NULL,
    MitgliedID  INT          NOT NULL,
    Sterne      INT          NOT NULL,
    Kommentar   VARCHAR(200) NULL,
    FOREIGN KEY (RouteID)    REFERENCES Route(RouteID),
    FOREIGN KEY (MitgliedID) REFERENCES Mitglied(MitgliedID)
);
GO


