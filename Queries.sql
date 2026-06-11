-- =====================================================
-- QUERY 1: Alphabetical list of keepers (ID, name, rank)
-- =====================================================
SELECT KeeperID, KeeperName, KeeperRank
FROM Keepers
ORDER BY KeeperName ASC;

-- =====================================================
-- QUERY 2: Number of animals in each enclosure type
-- =====================================================
SELECT e.EnclosureType, COUNT(a.AnimalID) AS NumberOfAnimals
FROM Enclosures e
INNER JOIN Animals a ON e.EnclosureID = a.EnclosureID
GROUP BY e.EnclosureType;

-- =====================================================
-- QUERY 3: Parameter query for keeper rank
-- Uses a session variable to simulate user input
-- =====================================================
SET @rank = 'Senior';   -- Change this value to test different ranks
SELECT KeeperName, KeeperDoB, KeeperRank
FROM Keepers
WHERE KeeperRank = @rank;

-- Alternative: using a stored procedure (shown in advanced file)

-- =====================================================
-- QUERY 4: Species with more than three feeds per day
-- =====================================================
SELECT s.SpeciesType, d.FeedsPerDay
FROM Species s
INNER JOIN Diet d ON s.DietID = d.DietID
WHERE d.FeedsPerDay > 3;

-- =====================================================
-- QUERY 5: Omnivores that are critically endangered
-- Showing animal ID, arrival year, species ID, keeper ID
-- =====================================================
SELECT a.AnimalID, a.YearArrival, s.SpeciesID, a.KeeperID
FROM Animals a
INNER JOIN Species s ON a.SpeciesID = s.SpeciesID
INNER JOIN Diet d ON s.DietID = d.DietID
WHERE d.DietType = 'Omnivore' AND s.ConservationStatus = 'Critically Endangered';