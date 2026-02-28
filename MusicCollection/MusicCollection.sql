DROP TABLE IF EXISTS Songs;
DROP TABLE IF EXISTS Disks;
DROP TABLE IF EXISTS Publishers;
DROP TABLE IF EXISTS Styles;

CREATE TABLE Styles (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Publishers (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE Disks (
    Id INT IDENTITY PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    ReleaseDate DATE NOT NULL,
    StyleId INT NOT NULL FOREIGN KEY REFERENCES Styles(Id),
    PublisherId INT NOT NULL FOREIGN KEY REFERENCES Publishers(Id)
);

CREATE TABLE Songs (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL,
    Duration INT NOT NULL CHECK (Duration > 0),
    DiskId INT NOT NULL FOREIGN KEY REFERENCES Disks(Id) ON DELETE CASCADE
);

INSERT INTO Styles (Name) VALUES
('Rock'),
('Pop'),
('Jazz'),
('Hip-Hop'),
('Classical');

INSERT INTO Publishers (Name) VALUES
('Sony Music'),
('Universal Music'),
('Warner Music'),
('EMI'),
('Columbia Records');

INSERT INTO Disks (Title, ReleaseDate, StyleId, PublisherId) VALUES
('Rock Legends','2000-05-10',1,1),
('Pop Stars','2010-07-15',2,2),
('Jazz Night','1995-03-20',3,3),
('HipHop Vibes','2018-09-01',4,1),
('Classic Masterpieces','1985-01-01',5,4),
('Modern Rock','2022-06-06',1,2),
('Smooth Jazz','2005-11-11',3,5);

INSERT INTO Songs (Name, Duration, DiskId) VALUES
('Song1',200,1),
('Song2',180,1),
('Song3',210,2),
('Song4',220,2),
('Song5',190,2),
('Song6',250,3),
('Song7',230,4),
('Song8',240,4),
('Song9',300,5),
('Song10',260,6),
('Song11',270,6),
('Song12',280,6),
('Song13',210,7);

EXEC GetAllDisks
EXEC GetDisksByPublisher 'Sony Music'
EXEC GetMostPopularStyle
EXEC GetDiskWithMostSongs 'Rock'
EXEC GetDiskWithMostSongs 'All'
EXEC DeleteDisksByStyle 'Jazz'
EXEC GetOldestAndNewestDisk
EXEC DeleteDisksByWord 'Rock'