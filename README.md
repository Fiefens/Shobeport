# ShobePort

A SQL Server database for managing a Shiba Inu breeding program. It tracks dogs and their parents, litters, medical visits, and customers.

I built it for my Database Management Systems course at Northeastern State University.

## Design

```mermaid
erDiagram
    Dogs |o--o{ Dogs : "is parent of"
    Dogs |o--o{ Litters : "is sire or dam of"
    Dogs ||--o{ MedicalRecords : has

    Dogs {
        INT DogID PK
        VARCHAR Name
        DATE BirthDate
        CHAR Sex
        VARCHAR Color
        INT MotherID FK
        INT FatherID FK
    }
    Litters {
        INT LitterID PK
        INT SireID FK
        INT DamID FK
        DATE BirthDate
        INT TotalPuppies
        VARCHAR Status
    }
    MedicalRecords {
        INT RecordID PK
        INT DogID FK
        DATE VisitDate
        VARCHAR CompletedTreatments
        DECIMAL Weight
        VARCHAR Notes
    }
    Customers {
        INT CustomerID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR PhoneNumber
        VARCHAR Email
        VARCHAR WaitlistStatus
    }
```

`Dogs` references itself through `MotherID` and `FatherID`, so a pedigree comes from joining the table to itself.

## Run it

You need SQL Server 2016 or later and SQL Server Management Studio. Open and run these in order:

1. `sql/01_create_tables.sql` creates the database and tables. Running it again deletes existing data.
2. `sql/02_sample_data.sql` adds fictional sample data.
3. `sql/03_reports.sql` runs the example reports.

## Reports

- Average weight by sex
- Puppies per litter status
- Full medical history for one dog
- Pedigree, using a self-join
- Visits where a dog's weight was above average
- Dogs with more visits than average, using nested subqueries
- Treatment search
- Customers at one email domain

## Next step

Customers aren't linked to dogs yet. An `Adoptions` table will record which customer reserved or adopted which dog.
