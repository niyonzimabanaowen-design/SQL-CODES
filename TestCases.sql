-- =====================================================
-- TEST CASE T002: Duplicate AnimalID (should fail)
-- =====================================================
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('A3', 'DuplicateTest', 'M', 2023, 'S3', 'K1', 'E2');
-- Expected: Primary key violation error

-- =====================================================
-- TEST CASE T004: Invalid YearArrival (1800) – range check
-- =====================================================
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('T99', 'BadYear', 'M', 1800, 'S3', 'K1', 'E2');
-- Expected: CHECK constraint violation

-- =====================================================
-- TEST CASE T007: Invalid FeedsPerDay (10) – range check
-- =====================================================
INSERT INTO Diet (DietID, DietType, FeedsPerDay) VALUES ('D99', 'Omnivore', 10);
-- Expected: CHECK constraint violation

-- =====================================================
-- TEST CASE T010: Foreign key violation (invalid SpeciesID)
-- =====================================================
INSERT INTO Animals (AnimalID, AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('T98', 'BadFK', 'M', 2023, 'S99', 'K1', 'E2');
-- Expected: Foreign key constraint violation

-- =====================================================
-- TEST CASE T014: Future date of birth (should be rejected after fix)
-- =====================================================
INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank)
VALUES ('K99', 'FutureMan', '2030-01-01', 'Junior');
-- Expected: CHECK constraint (chk_future_dob) violation

-- =====================================================
-- DEMONSTRATE PARAMETER QUERY CASE‑INSENSITIVE FIX (after refinement)
-- Using UPPER() for case‑insensitive comparison
-- =====================================================
SET @rank = 'senior';   -- lower case input
SELECT KeeperName, KeeperDoB, KeeperRank
FROM Keepers
WHERE UPPER(KeeperRank) = UPPER(@rank);
-- Should return Senior keepers even though input is lower case