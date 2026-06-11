-- =====================================================
-- STORED FUNCTION: GetNextAnimalID()
-- Automatically generates the next AnimalID in sequence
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

DELIMITER ;

-- =====================================================
-- TRIGGER: Before insert on Animals
-- Auto-assigns AnimalID if none provided
-- =====================================================
DELIMITER //

CREATE TRIGGER before_insert_animals
BEFORE INSERT ON Animals
FOR EACH ROW
BEGIN
    IF NEW.AnimalID IS NULL OR NEW.AnimalID = '' THEN
        SET NEW.AnimalID = GetNextAnimalID();
    END IF;
END //

DELIMITER ;

-- =====================================================
-- DEMONSTRATION: Insert a new animal without AnimalID
-- =====================================================
INSERT INTO Animals (AnimalName, Gender, YearArrival, SpeciesID, KeeperID, EnclosureID)
VALUES ('TestAnimal', 'M', 2023, 'S3', 'K1', 'E2');

-- Verify auto-generated ID (should be A51 if you have 50 records)
SELECT * FROM Animals WHERE AnimalName = 'TestAnimal';

-- =====================================================
-- EXTRA FUNCTION: Calculate age from date of birth
-- =====================================================
DELIMITER //

CREATE FUNCTION CalculateAge(birthDate DATE) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, birthDate, CURDATE());
END //

DELIMITER ;

-- Example usage
SELECT KeeperName, KeeperDoB, CalculateAge(KeeperDoB) AS Age FROM Keepers;