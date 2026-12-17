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