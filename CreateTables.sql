-- =====================================================
-- Go Wild Wildlife Park Database Creation Script
-- For MySQL 8.0 (execute in VS Code with database connection)
-- =====================================================

-- Drop tables in reverse dependency order (clean start)
DROP TABLE IF EXISTS Animals;
DROP TABLE IF EXISTS Species;
DROP TABLE IF EXISTS Keepers;
DROP TABLE IF EXISTS Enclosures;
DROP TABLE IF EXISTS Diet;

-- 1. Diet table (no dependencies)
CREATE TABLE Diet (
    DietID VARCHAR(5) PRIMARY KEY,
    DietType ENUM('Omnivore', 'Herbivore', 'Carnivore') NOT NULL,
    FeedsPerDay INT NOT NULL CHECK (FeedsPerDay BETWEEN 1 AND 6)
);

-- 2. Species table (depends on Diet)
CREATE TABLE Species (
    SpeciesID VARCHAR(5) PRIMARY KEY,
    SpeciesType VARCHAR(50) NOT NULL,
    SpeciesGroup ENUM('Mammal', 'Reptile', 'Bird') NOT NULL,
    Lifestyle ENUM('Troop', 'Solitary', 'Herd', 'Pride', 'Group', 'Social') NOT NULL,
    ConservationStatus ENUM('Threatened', 'Critically Endangered', 'Endangered', 'Vulnerable', 'Least Concern') NOT NULL,
    DietID VARCHAR(5),
    FOREIGN KEY (DietID) REFERENCES Diet(DietID)
);

-- 3. Keepers table (independent)
CREATE TABLE Keepers (
    KeeperID VARCHAR(5) PRIMARY KEY,
    KeeperName VARCHAR(50) NOT NULL,
    KeeperDoB DATE NOT NULL,
    KeeperRank ENUM('Senior', 'Standard', 'Junior') NOT NULL,
    CONSTRAINT chk_future_dob CHECK (KeeperDoB <= CURDATE())
);

-- 4. Enclosures table (independent)
CREATE TABLE Enclosures (
    EnclosureID VARCHAR(5) PRIMARY KEY,
    EnclosureType ENUM('Glass', 'Moat', 'Fence', 'Walled', 'Pen') NOT NULL,
    EnclosureLocation ENUM('North', 'South', 'East', 'West') NOT NULL
);

-- 5. Animals table (depends on Species, Keepers, Enclosures)
-- Includes format check for AnimalID (starts with A followed by digits)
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