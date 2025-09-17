-- Drop incorrectly modeled Fact_Campaign
DROP TABLE IF EXISTS Fact_Campaign;

-- Create Dim_Campaign table properly
CREATE TABLE Dim_Campaign (
    Campaign_ID SERIAL PRIMARY KEY,
    Campaign_Name VARCHAR(255) NOT NULL,
    Campaign_Type VARCHAR(100),
    Channel VARCHAR(100),
    Start_Date DATE,
    End_Date DATE,
    Cost DECIMAL(18, 2)
);

-- Add a Campaign_ID column to Fact_Sales if missing
ALTER TABLE Fact_Sales
ADD COLUMN Campaign_ID INTEGER;

-- Add FK from Fact_Sales → Dim_Campaign
ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_campaign
FOREIGN KEY (Campaign_ID)
REFERENCES Dim_Campaign(Campaign_ID);
