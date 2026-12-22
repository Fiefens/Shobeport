-- Fictional sample data. Run once, after 01_create_tables.sql.

USE ShobePort;
GO

INSERT INTO Customers (CustomerID, FirstName, LastName, PhoneNumber, Email, WaitlistStatus) VALUES
    (1, 'Marcus', 'Henderson', '206-555-8291', 'm.henderson92@example.com', 'Completed'),
    (2, 'Sarah', 'Chen', '415-555-0342', 'schen.design@example.net', 'Deposit Paid'),
    (3, 'Julian', 'Vance', '303-555-1188', 'vance_j@example.net', 'Searching'),
    (4, 'Elena', 'Rodriguez', '619-555-9051', 'elena.rod@example.net', 'Completed'),
    (5, 'Terrence', 'Choi', '212-555-4430', 'tchoi88@example.com', 'Inactive'),
    (6, 'Amara', 'Okonjo', '713-555-2276', 'amara.pets@example.net', 'Deposit Paid'),
    (7, 'Bradley', 'Cooper', '312-555-6612', 'bcoop_arch@example.com', 'Completed'),
    (8, 'Naomi', 'Sato', '206-555-3309', 'nsato@example.net', 'Searching'),
    (9, 'Grant', 'Millison', '503-555-8821', 'grantm@example.net', 'Completed'),
    (10, 'Isabella', 'Rossi', '305-555-4747', 'bella.rossi@example.net', 'Deposit Paid');

INSERT INTO Dogs (DogID, Name, BirthDate, Sex, Color, MotherID, FatherID) VALUES
    (1, 'Kitsune', '2019-05-10', 'M', 'Red', NULL, NULL),
    (2, 'Aki', '2019-06-15', 'F', 'Sesame', NULL, NULL),
    (3, 'Haru', '2020-01-20', 'M', 'Black & Tan', NULL, NULL),
    (4, 'Momo', '2020-02-22', 'F', 'Red', NULL, NULL),
    (5, 'Soshi', '2021-03-12', 'F', 'Red', 2, 1),
    (6, 'Ryu', '2021-03-12', 'M', 'Red', 2, 1),
    (7, 'Nala', '2021-11-05', 'F', 'Sesame', 4, 3),
    (8, 'Kuma', '2021-11-05', 'M', 'Black & Tan', 4, 3),
    (9, 'Yuzu', '2022-08-14', 'F', 'Cream', 2, 1),
    (10, 'Zorro', '2022-08-14', 'M', 'Red', 2, 1),
    (11, 'Mochi', '2023-01-10', 'F', 'Cream', 5, 3),
    (12, 'Hoshi', '2023-01-10', 'M', 'Red', 5, 3),
    (13, 'Suki', '2023-05-20', 'F', 'Red', 7, 6),
    (14, 'Jiro', '2023-05-20', 'M', 'Sesame', 7, 6),
    (15, 'Kai', '2024-02-01', 'F', 'Black & Tan', 9, 8);

INSERT INTO Litters (LitterID, SireID, DamID, BirthDate, TotalPuppies, Status) VALUES
    (1, 1, 2, '2021-03-12', 4, 'Graduated'),
    (2, 3, 4, '2021-11-05', 3, 'Graduated'),
    (3, 1, 2, '2022-08-14', 5, 'Graduated'),
    (4, 3, 5, '2023-01-10', 2, 'Graduated'),
    (5, 6, 7, '2023-05-20', 4, 'Graduated'),
    (6, 8, 9, '2024-02-01', 3, 'In Nursery'),
    (7, 1, 4, '2024-06-15', 5, 'Confirmed Pregnancy'),
    (8, 3, 2, '2024-09-01', 4, 'Planned Pairing'),
    (9, 6, 11, '2025-01-10', 3, 'Waitlist Open'),
    (10, 8, 13, '2025-03-22', 2, 'Pending Progesterone');

INSERT INTO MedicalRecords (RecordID, DogID, VisitDate, CompletedTreatments, Weight, Notes) VALUES
    (1, 1, '2023-01-15', 'Rabies (3yr), DHPP', 24.20, 'Sire in excellent condition. Muscle tone is firm; no joint sensitivity noted.'),
    (2, 2, '2023-01-15', 'Rabies (3yr), DHPP', 19.50, 'Dam shows ideal BCS (Body Condition Score) of 5/9. Coat quality is high.'),
    (3, 5, '2023-03-12', 'DHPP-L4 (1 of 3)', 5.20, 'Initial puppy series. Mild lethargy post-injection, otherwise alert and playful.'),
    (4, 6, '2023-03-12', 'DHPP-L4 (1 of 3)', 5.80, 'Strong appetite reported. Weight gain on track for breed standard.'),
    (5, 1, '2023-07-20', 'Simparica Trio', 24.10, 'Routine preventative application. No parasitic activity found on skin/coat.'),
    (6, 11, '2023-01-10', 'Neonatal Screen', 0.85, 'Puppy 1 (Female). Clear lung sounds, no heart murmurs, no cleft palate noted.'),
    (7, 12, '2023-01-10', 'Neonatal Screen', 0.92, 'Puppy 2 (Male). Vigorous nursing behavior. Strong reflex response.'),
    (8, 3, '2023-11-05', 'Bordetella Oral', 23.10, 'Pre-boarding vaccination. Teeth show minimal plaque; recommend dental chew regimen.'),
    (9, 4, '2023-11-05', 'Bordetella Oral', 20.40, 'Administered prior to November show. Dog was slightly anxious but cooperative.'),
    (10, 15, '2024-02-15', 'Strongid-T Deworming', 3.40, 'Routine 2-week deworming. Stool sample negative for Giardia/Coccidia.'),
    (11, 2, '2024-05-10', 'Scaling & Polishing', 21.00, 'Grade 1 periodontal cleaning. No extractions necessary. Recovery from anesthesia was smooth.'),
    (12, 10, '2024-08-14', 'Rabies (1yr) Booster', 22.80, 'Booster completed. Microchip verified and scanned successfully (ID ending *9921).');
GO
