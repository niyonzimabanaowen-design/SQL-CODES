-- =====================================================
-- GO WILD WILDLIFE PARK - COMPLETE DATABASE SCRIPT
-- For MySQL 8.0 (run in VS Code with database connection)
-- =====================================================

-- Clean start: drop tables in reverse dependency order
DROP TABLE IF EXISTS Animals;
DROP TABLE IF EXISTS Species;
DROP TABLE IF EXISTS Keepers;
DROP TABLE IF EXISTS Enclosures;
DROP TABLE IF EXISTS Diet;

-- =====================================================
-- 1. CREATE TABLES
-- =====================================================

CREATE TABLE Diet (
    DietID VARCHAR(5) PRIMARY KEY,
    DietType ENUM('Omnivore', 'Herbivore', 'Carnivore') NOT NULL,
    FeedsPerDay INT NOT NULL CHECK (FeedsPerDay BETWEEN 1 AND 6)
);

CREATE TABLE Species (
    SpeciesID VARCHAR(5) PRIMARY KEY,
    SpeciesType VARCHAR(50) NOT NULL,
    SpeciesGroup ENUM('Mammal', 'Reptile', 'Bird') NOT NULL,
    Lifestyle ENUM('Troop', 'Solitary', 'Herd', 'Pride', 'Group', 'Social') NOT NULL,
    ConservationStatus ENUM('Threatened', 'Critically Endangered', 'Endangered', 'Vulnerable', 'Least Concern') NOT NULL,
    DietID VARCHAR(5),
    FOREIGN KEY (DietID) REFERENCES Diet(DietID)
);

CREATE TABLE Keepers (
    KeeperID VARCHAR(5) PRIMARY KEY,
    KeeperName VARCHAR(50) NOT NULL,
    KeeperDoB DATE NOT NULL,
    KeeperRank ENUM('Senior', 'Standard', 'Junior') NOT NULL,
    CONSTRAINT chk_future_dob CHECK (KeeperDoB <= CURDATE())
);

CREATE TABLE Enclosures (
    EnclosureID VARCHAR(5) PRIMARY KEY,
    EnclosureType ENUM('Glass', 'Moat', 'Fence', 'Walled', 'Pen') NOT NULL,
    EnclosureLocation ENUM('North', 'South', 'East', 'West') NOT NULL
);

CREATE TABLE Animals (
    AnimalID VARCHAR(5) PRIMARY KEY,
    AnimalName VARCHAR(50) NOT NULL,
    Gender ENUM('M', 'F') NOT NULL,
    YearArrival INT NOT NULL CHECK (YearArrival BETWEEN 1900 AND 2026),
    SpeciesID VARCHAR(5),
    KeeperID VARCHAR(5),
    EnclosureID VARCHAR(5),
    FOREIGN KEY (SpeciesID) REFERENCES Species(SpeciesID),
    FOREIGN KEY (KeeperID) REFERENCES Keepers(KeeperID),
    FOREIGN KEY (EnclosureID) REFERENCES Enclosures(EnclosureID),
    CONSTRAINT chk_animalid_format CHECK (AnimalID REGEXP '^A[0-9]+$')
);

-- =====================================================
-- 2. INSERT DATA (exactly as per CSV)
-- =====================================================

-- Diet
INSERT INTO Diet (DietID, DietType, FeedsPerDay) VALUES
('D1', 'Omnivore', 6),
('D2', 'Herbivore', 6),
('D3', 'Carnivore', 4);

-- Species (20 distinct)
INSERT INTO Species (SpeciesID, SpeciesType, SpeciesGroup, Lifestyle, ConservationStatus, DietID) VALUES
('S3', 'Gorilla', 'Mammal', 'Troop', 'Threatened', 'D1'),
('S4', 'Orang-utan', 'Mammal', 'Solitary', 'Critically Endangered', 'D1'),
('S6', 'Rhinoceros', 'Mammal', 'Solitary', 'Critically Endangered', 'D2'),
('S7', 'Crocodile', 'Reptile', 'Social', 'Vulnerable', 'D3'),
('S8', 'Elephant', 'Mammal', 'Herd', 'Threatened', 'D2'),
('S9', 'Armadillo', 'Mammal', 'Solitary', 'Endangered', 'D1'),
('S10', 'Giant Tortoise', 'Reptile', 'Herd', 'Vulnerable', 'D2'),
('S11', 'Lion', 'Mammal', 'Pride', 'Vulnerable', 'D3'),
('S12', 'Raccoon', 'Mammal', 'Solitary', 'Least Concern', 'D1'),
('S13', 'Leopard', 'Mammal', 'Solitary', 'Threatened', 'D3'),
('S14', 'Chinchilla', 'Mammal', 'Solitary', 'Endangered', 'D2'),
('S15', 'Tamarin', 'Mammal', 'Troop', 'Critically Endangered', 'D1'),
('S16', 'Penguin', 'Bird', 'Group', 'Threatened', 'D1'),
('S17', 'Sea Turtle', 'Reptile', 'Solitary', 'Endangered', 'D1'),
('S18', 'Sloth', 'Mammal', 'Solitary', 'Endangered', 'D1'),
('S19', 'Kakapo', 'Bird', 'Solitary', 'Endangered', 'D2'),
('S20', 'Hippopotamus', 'Mammal', 'Herd', 'Vulnerable', 'D2');

-- Keepers
INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank) VALUES
('K1', 'Dave', '1964-06-18', 'Senior'),
('K2', 'Kayden', '1985-01-21', 'Junior'),
('K3', 'Suki', '1998-08-09', 'Standard'),
('K4', 'Temi', '2000-04-16', 'Senior');

-- Enclosures
INSERT INTO Enclosures (EnclosureID, EnclosureType, EnclosureLocation) VALUES
('E1', 'Moat', 'North'),
('E2', 'Glass', 'North'),
('E3', 'Fence', 'South'),
('E4', 'Walled', 'South'),
('E5', 'Pen', 'East');

-- Animals (all 50 records, blank SpeciesID resolved)
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID) VALUES
('A3', 'Geoffrey', 'M', 2018, 'S3', 'K1', 'E2'),
('A4', 'Oliver', 'M', 2011, 'S4', 'K1', 'E1'),
('A6', 'Roger', 'M', 2000, 'S6', 'K2', 'E3'),
('A7', 'Clive', 'M', 2013, 'S7', 'K2', 'E3'),
('A8', 'Eddie', 'M', 2016, 'S8', 'K2', 'E4'),
('A9', 'Arnie', 'M', 2012, 'S9', 'K2', 'E5'),
('A10', 'Gavin', 'M', 2015, 'S10', 'K2', 'E5'),
('A11', 'Lucy', 'F', 2011, 'S11', 'K3', 'E4'),
('A12', 'Robbie', 'M', 2017, 'S12', 'K3', 'E5'),
('A13', 'Laura', 'F', 2018, 'S13', 'K3', 'E3'),
('A14', 'Casey', 'F', 2013, 'S14', 'K3', 'E5'),
('A15', 'Trevor', 'M', 2000, 'S15', 'K3', 'E3'),
('A16', 'Polly', 'F', 2017, 'S16', 'K4', 'E2'),
('A17', 'Sarah', 'F', 2015, 'S17', 'K4', 'E2'),
('A18', 'Stan', 'M', 2018, 'S18', 'K4', 'E3'),
('A19', 'Kara', 'F', 2001, 'S19', 'K4', 'E4'),
('A20', 'Henry', 'M', 2003, 'S20', 'K4', 'E3'),
('A22', 'Eliza', 'F', 2003, 'S8', 'K2', 'E4'),
('A23', 'George', 'M', 2000, 'S3', 'K1', 'E2'),
('A24', 'Carlos', 'M', 2017, 'S7', 'K2', 'E3'),
('A25', 'Lenie', 'F', 2015, 'S11', 'K3', 'E4'),
('A26', 'Roberta', 'F', 2018, 'S12', 'K3', 'E5'),
('A27', 'Peter', 'M', 2001, 'S16', 'K4', 'E2'),
('A28', 'Percy', 'M', 2003, 'S16', 'K4', 'E2'),
('A29', 'Petal', 'F', 2003, 'S16', 'K4', 'E2'),
('A30', 'Sammie', 'F', 2013, 'S18', 'K4', 'E3'),
('A31', 'Lionel', 'M', 2016, 'S11', 'K3', 'E4'),
('A32', 'Gertrude', 'F', 2012, 'S3', 'K1', 'E2'),
('A33', 'Olive', 'F', 2015, 'S4', 'K1', 'E1'),
('A34', 'Ossie', 'M', 2011, 'S4', 'K1', 'E1'),
('A35', 'Lena', 'F', 2017, 'S13', 'K3', 'E3'),
('A36', 'Rommy', 'F', 2018, 'S6', 'K2', 'E3'),
('A37', 'Tulisa', 'F', 2013, 'S15', 'K3', 'E3'),
('A38', 'Chrissie', 'F', 2000, 'S7', 'K2', 'E3'),
('A39', 'Elsie', 'F', 2017, 'S8', 'K2', 'E4'),
('A40', 'Colin', 'M', 2015, 'S7', 'K2', 'E3'),
('A41', 'Hattie', 'F', 2018, 'S20', 'K4', 'E3'),
('A42', 'Robbie', 'M', 2017, 'S6', 'K2', 'E3'),
('A43', 'Luna', 'F', 2018, 'S11', 'K3', 'E4'),
('A44', 'Rebbi', 'M', 2013, 'S12', 'K3', 'E5'),
('A45', 'Penni', 'F', 2000, 'S16', 'K4', 'E2'),
('A46', 'Emmie', 'F', 2000, 'S8', 'K2', 'E4'),
('A47', 'Lope', 'M', 2017, 'S13', 'K3', 'E3'),
('A48', 'Cressida', 'F', 2015, 'S14', 'K3', 'E5'),
('A49', 'Tommy', 'M', 2018, 'S15', 'K3', 'E3'),
('A50', 'Gareth', 'M', 2017, 'S3', 'K1', 'E2');

-- =====================================================
-- 3. STORED FUNCTIONS & TRIGGERS (Automated Features)
-- =====================================================

DELIMITER //

CREATE FUNCTION GetNextAnimalID() RETURNS VARCHAR(5)
DETERMINISTIC
BEGIN
    DECLARE maxID VARCHAR(5);
    DECLARE maxNum INT;
    DECLARE nextID VARCHAR(5);
    
    SELECT MAX(AnimalID) INTO maxID FROM Animals;
    IF maxID IS NULL THEN
        SET maxNum = 0;
    ELSE
        SET maxNum = CAST(SUBSTRING(maxID, 2) AS UNSIGNED);
    END IF;
    
    SET maxNum = maxNum + 1;
    SET nextID = CONCAT('A', maxNum);
    RETURN nextID;
END //

CREATE TRIGGER before_insert_animals
BEFORE INSERT ON Animals
FOR EACH ROW
BEGIN
    IF NEW.AnimalID IS NULL OR NEW.AnimalID = '' THEN
        SET NEW.AnimalID = GetNextAnimalID();
    END IF;
END //

CREATE FUNCTION CalculateAge(birthDate DATE) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, birthDate, CURDATE());
END //

DELIMITER ;

-- =====================================================
-- 4. VIEW FOR TASK 4 (Animals by Dave & Temi)
-- =====================================================

CREATE VIEW vw_AnimalsByKeeper AS
SELECT k.KeeperName, a.AnimalID, a.AnimalName, s.SpeciesType, e.EnclosureType
FROM Animals a
INNER JOIN Keepers k ON a.KeeperID = k.KeeperID
INNER JOIN Species s ON a.SpeciesID = s.SpeciesID
INNER JOIN Enclosures e ON a.EnclosureID = e.EnclosureID
WHERE k.KeeperName IN ('Dave', 'Temi');

-- =====================================================
-- 5. ALL REQUIRED QUERIES (run them one by one)
-- =====================================================

-- Query 1: Alphabetical list of keepers
SELECT '=== QUERY 1: Keepers Alphabetical ===' AS '';
SELECT KeeperID, KeeperName, KeeperRank FROM Keepers ORDER BY KeeperName ASC;

-- Query 2: Number of animals per enclosure type
SELECT '=== QUERY 2: Animals per Enclosure Type ===' AS '';
SELECT e.EnclosureType, COUNT(a.AnimalID) AS NumberOfAnimals
FROM Enclosures e
INNER JOIN Animals a ON e.EnclosureID = a.EnclosureID
GROUP BY e.EnclosureType;

-- Query 3: Parameter query (simulated with variable)
SELECT '=== QUERY 3: Keepers by Rank (Senior) ===' AS '';
SET @rank = 'Senior';
SELECT KeeperName, KeeperDoB, KeeperRank
FROM Keepers
WHERE KeeperRank = @rank;

-- Query 4: Species with more than 3 feeds per day
SELECT '=== QUERY 4: Species with >3 feeds/day ===' AS '';
SELECT s.SpeciesType, d.FeedsPerDay
FROM Species s
INNER JOIN Diet d ON s.DietID = d.DietID
WHERE d.FeedsPerDay > 3;

-- Query 5: Critically endangered omnivores
SELECT '=== QUERY 5: Critically Endangered Omnivores ===' AS '';
SELECT a.AnimalID, a.YearArrival, s.SpeciesID, a.KeeperID
FROM Animals a
INNER JOIN Species s ON a.SpeciesID = s.SpeciesID
INNER JOIN Diet d ON s.DietID = d.DietID
WHERE d.DietType = 'Omnivore' AND s.ConservationStatus = 'Critically Endangered';

-- =====================================================
-- 6. ADVANCED QUERIES (for C.M4)
-- =====================================================

-- Advanced 1: Keeper career stage (CASE)
SELECT '=== ADVANCED 1: Keeper Career Stage ===' AS '';
SELECT KeeperName,
       KeeperRank,
       TIMESTAMPDIFF(YEAR, KeeperDoB, CURDATE()) AS CurrentAge,
       CASE
           WHEN TIMESTAMPDIFF(YEAR, KeeperDoB, CURDATE()) < 25 THEN 'Early Career'
           WHEN TIMESTAMPDIFF(YEAR, KeeperDoB, CURDATE()) < 40 THEN 'Mid Career'
           WHEN TIMESTAMPDIFF(YEAR, KeeperDoB, CURDATE()) < 55 THEN 'Senior Career'
           ELSE 'Veteran'
       END AS CareerStage
FROM Keepers;

-- Advanced 2: Multi-group aggregation (keeper rank + enclosure location)
SELECT '=== ADVANCED 2: Animal Count by Keeper Rank and Enclosure Location ===' AS '';
SELECT k.KeeperRank, e.EnclosureLocation, COUNT(a.AnimalID) AS AnimalCount
FROM Animals a
INNER JOIN Keepers k ON a.KeeperID = k.KeeperID
INNER JOIN Enclosures e ON a.EnclosureID = e.EnclosureID
GROUP BY k.KeeperRank, e.EnclosureLocation
ORDER BY k.KeeperRank, e.EnclosureLocation;

-- Advanced 3: Subquery – animals arriving before species average
SELECT '=== ADVANCED 3: Animals Arriving Before Species Average ===' AS '';
SELECT a.AnimalID, a.AnimalName, s.SpeciesType, a.YearArrival,
       (SELECT AVG(YearArrival) FROM Animals WHERE SpeciesID = a.SpeciesID) AS SpeciesAvgArrival
FROM Animals a
INNER JOIN Species s ON a.SpeciesID = s.SpeciesID
WHERE a.YearArrival < (SELECT AVG(YearArrival) FROM Animals WHERE SpeciesID = a.SpeciesID);

-- =====================================================
-- 7. TASK 4 REPORT (using the view)
-- =====================================================
SELECT '=== TASK 4 REPORT: Animals by Dave and Temi ===' AS '';
SELECT * FROM vw_AnimalsByKeeper ORDER BY KeeperName, AnimalName;

SELECT '=== Number of animals per keeper (Dave & Temi) ===' AS '';
SELECT KeeperName, COUNT(*) AS NumberOfAnimals
FROM vw_AnimalsByKeeper
GROUP BY KeeperName;

SELECT '=== Overall total ===' AS '';
SELECT COUNT(*) AS TotalAnimals FROM vw_AnimalsByKeeper;

-- =====================================================
-- 8. TEST CASES (commented – uncomment to demonstrate errors)
-- =====================================================
/*
-- Duplicate AnimalID (should fail)
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('A3', 'DuplicateTest', 'M', 2023, 'S3', 'K1', 'E2');

-- Invalid YearArrival (should fail)
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('T99', 'BadYear', 'M', 1800, 'S3', 'K1', 'E2');

-- Invalid FeedsPerDay (should fail)
INSERT INTO Diet (DietID, DietType, FeedsPerDay) VALUES ('D99', 'Omnivore', 10);

-- Foreign key violation (should fail)
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('T98', 'BadFK', 'M', 2023, 'S99', 'K1', 'E2');

-- Future date of birth (should fail due to CHECK constraint)
INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank)
VALUES ('K99', 'FutureMan', '2030-01-01', 'Junior');

-- Case‑insensitive parameter query (should work even with lower case input)
SET @rank = 'senior';
SELECT KeeperName, KeeperDoB, KeeperRank
FROM Keepers
WHERE UPPER(KeeperRank) = UPPER(@rank);
*/

-- =====================================================
-- END OF SCRIPT
-- =====================================================