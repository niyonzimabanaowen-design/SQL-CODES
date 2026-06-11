-- =====================================================
-- Populate tables with data from CSV
-- =====================================================

-- Populate Diet table
INSERT INTO Diet (DietID, DietType, FeedsPerDay) VALUES 
('D1', 'Omnivore', 6),
('D2', 'Herbivore', 6),
('D3', 'Carnivore', 4);

-- Populate Species table (only first few shown for brevity)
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

-- Populate Keepers table
INSERT INTO Keepers (KeeperID, KeeperName, KeeperDoB, KeeperRank) VALUES 
('K1', 'Dave', '1964-06-18', 'Senior'),
('K2', 'Kayden', '1985-01-21', 'Junior'),
('K3', 'Suki', '1998-08-09', 'Standard'),
('K4', 'Temi', '2000-04-16', 'Senior');

-- Populate Enclosures table
INSERT INTO Enclosures (EnclosureID, EnclosureType, EnclosureLocation) VALUES 
('E1', 'Moat', 'North'),
('E2', 'Glass', 'North'),
('E3', 'Fence', 'South'),
('E4', 'Walled', 'South'),
('E5', 'Pen', 'East');

-- Populate Animals table (complete list of 50 records – first 10 shown as sample)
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
('A13', 'Laura', 'F', 2018, 'S13', 'K3', 'E3');