-- =====================================================
-- ADVANCED FEATURE 1: Calculated field with conditional logic (CASE)
-- Keeper career stage based on age
-- =====================================================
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

-- =====================================================
-- ADVANCED FEATURE 2: Multi-group aggregation
-- Animal count by keeper rank AND enclosure location
-- =====================================================
SELECT k.KeeperRank, e.EnclosureLocation, COUNT(a.AnimalID) AS AnimalCount
FROM Animals a
INNER JOIN Keepers k ON a.KeeperID = k.KeeperID
INNER JOIN Enclosures e ON a.EnclosureID = e.EnclosureID
GROUP BY k.KeeperRank, e.EnclosureLocation
ORDER BY k.KeeperRank, e.EnclosureLocation;

-- =====================================================
-- ADVANCED FEATURE 3: Subquery for comparative analysis
-- Animals that arrived before the average arrival year of their species
-- =====================================================
SELECT a.AnimalID, a.AnimalName, s.SpeciesType, a.YearArrival,
       (SELECT AVG(YearArrival) FROM Animals WHERE SpeciesID = a.SpeciesID) AS SpeciesAvgArrival
FROM Animals a
INNER JOIN Species s ON a.SpeciesID = s.SpeciesID
WHERE a.YearArrival < (SELECT AVG(YearArrival) FROM Animals WHERE SpeciesID = a.SpeciesID);