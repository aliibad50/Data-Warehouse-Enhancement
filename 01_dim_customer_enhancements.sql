-- Changes to Dim_Customer or new Dim_Location


-- Enhancements to Dim_Customer for better demographic segmentation

--  Add direct demographic columns (simpler for DWH queries)
ALTER TABLE Dim_Customer
ADD COLUMN Date_Of_Birth DATE,
ADD COLUMN Age INTEGER, -- Can be calculated in ETL
ADD COLUMN Gender VARCHAR(50),
ADD COLUMN City VARCHAR(100),
ADD COLUMN State VARCHAR(100),
ADD COLUMN Zip_Code VARCHAR(20),
ADD COLUMN Country VARCHAR(100),
ADD COLUMN Income_Bracket VARCHAR(50); -- If available

-- Remove the generic 'Demographics' column if it's being replaced
-- ALTER TABLE Dim_Customer DROP COLUMN Demographics;

-- Option 2: Create a Dim_Location (for more normalized location, if preferred)
/*
CREATE TABLE Dim_Location (
    Location_ID SERIAL PRIMARY KEY,
    City VARCHAR(100),
    State VARCHAR(100),
    Zip_Code VARCHAR(20),
    Country VARCHAR(100),
    UNIQUE (City, State, Zip_Code, Country) -- Ensure unique locations
);

ALTER TABLE Dim_Customer
ADD COLUMN Location_ID INTEGER;

ALTER TABLE Dim_Customer
ADD CONSTRAINT fk_customer_location
FOREIGN KEY (Location_ID) REFERENCES Dim_Location(Location_ID);
*/

PRINT 'Dim_Customer enhanced for demographics.';