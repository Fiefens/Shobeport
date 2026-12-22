-- Example reports. Run all of them, or select one and press F5.

USE ShobePort;
GO

-- Average weight by sex
SELECT d.Sex, AVG(m.Weight) AS AvgWeight
FROM Dogs d
JOIN MedicalRecords m ON d.DogID = m.DogID
GROUP BY d.Sex;

-- Puppies per litter status
SELECT Status, SUM(TotalPuppies) AS TotalPuppies
FROM Litters
GROUP BY Status;

-- Full medical history for one dog
SELECT d.Name, m.VisitDate, m.CompletedTreatments, m.Notes
FROM Dogs d
JOIN MedicalRecords m ON d.DogID = m.DogID
WHERE d.Name = 'Kitsune';

-- Pedigree report (self-join)
SELECT puppy.Name AS Puppy, dam.Name AS Mother, sire.Name AS Father
FROM Dogs puppy
JOIN Dogs dam ON puppy.MotherID = dam.DogID
JOIN Dogs sire ON puppy.FatherID = sire.DogID;

-- Visits where weight was above average
SELECT d.Name, m.Weight
FROM Dogs d
JOIN MedicalRecords m ON d.DogID = m.DogID
WHERE m.Weight > (SELECT AVG(Weight) FROM MedicalRecords);

-- Dogs with more visits than average
SELECT Name
FROM Dogs
WHERE DogID IN (
    SELECT DogID
    FROM MedicalRecords
    GROUP BY DogID
    HAVING COUNT(*) > (
        SELECT COUNT(*) * 1.0 / COUNT(DISTINCT DogID)
        FROM MedicalRecords
    )
);

-- Rabies vaccine search
SELECT DogID, VisitDate, CompletedTreatments
FROM MedicalRecords
WHERE CompletedTreatments LIKE '%Rabies%';

-- Customers at one email domain
SELECT FirstName, LastName, Email
FROM Customers
WHERE Email LIKE '%@example.com';
GO
