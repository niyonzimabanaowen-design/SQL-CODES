-- =====================================================
-- STAGING TABLE for CSV import
-- =====================================================
CREATE TABLE staging_import (
    AnimalID VARCHAR(5),
    AnimalName VARCHAR(50),
    Gender VARCHAR(1),
    YearArrival INT,
    SpeciesID VARCHAR(5),
    SpeciesType VARCHAR(50),
    SpeciesGroup VARCHAR(20),
    Lifestyle VARCHAR(20),
    ConservationStatus VARCHAR(25),
    DietID VARCHAR(5),
    DietType VARCHAR(20),
    FeedsPerDay INT,
    KeeperID VARCHAR(5),
    KeeperName VARCHAR(50),
    KeeperDoB VARCHAR(10),
    KeeperRank VARCHAR(10),
    EnclosureID VARCHAR(5),
    EnclosureType VARCHAR(20),
    EnclosureLocation VARCHAR(15)
);

-- Load CSV (adjust file path to your actual location)
LOAD DATA LOCAL INFILE 'C:/path/to/GoWildData.csv'
INTO TABLE staging_import
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Verify staging
SELECT COUNT(*) FROM staging_import;
SELECT * FROM staging_import LIMIT 5;