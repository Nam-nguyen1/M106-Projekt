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

create table Mitglied (
  MitgliedId integer identity(1, 1),
  Vorname varchar(50) not null,
  Nachname varchar(50) not null,
  Email varchar(100),
  Eintritt date,
  primary key (MitgliedId)
);

create table Route (
  RouteId integer identity(1, 1),
  Bez varchar(50) not null,
  Schwierigkeit varchar(5),
  Laenge decimal(5, 2),
  Aktiv bit not null default 1,
  fk_SektorId integer not null,
  fk_RoutenbauerId integer,
  primary key (RouteId),
  foreign key (fk_SektorId) references Sektor (SektorId),
  foreign key (fk_RoutenbauerId) references Routenbauer (RoutenbauerId)
);
go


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


