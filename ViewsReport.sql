-- =====================================================
-- VIEW for Task 4: Animals supervised by Dave and Temi
-- Groups by keeper and displays animal details
-- =====================================================

CREATE VIEW vw_AnimalsByKeeper AS
SELECT
    k.KeeperName,
    a.AnimalID,
    a.AnimalName,
    s.SpeciesType,
    e.EnclosureType
FROM Animals a
INNER JOIN Keepers k ON a.KeeperID = k.KeeperID
INNER JOIN Species s ON a.SpeciesID = s.SpeciesID
INNER JOIN Enclosures e ON a.EnclosureID = e.EnclosureID
WHERE k.KeeperName IN ('Dave', 'Temi');

-- =====================================================
-- REPORT QUERIES
-- 1. List of animals grouped by keeper
-- 2. Number of animals per keeper
-- 3. Overall total number of animals
-- =====================================================

-- Animals by keeper (sorted)
SELECT *
FROM vw_AnimalsByKeeper
ORDER BY KeeperName, AnimalName;

-- Count per keeper
SELECT
    KeeperName,
    COUNT(*) AS NumberOfAnimals
FROM vw_AnimalsByKeeper
GROUP BY KeeperName;

-- Overall total
SELECT COUNT(*) AS TotalAnimals
FROM vw_AnimalsByKeeper;