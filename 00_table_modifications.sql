--ALTER statements for existing tables

-- Modify Fact_Sales to include Order_ID, Promotion_ID, and Campaign_ID
-- Assumption: An Order_ID exists in the source system to group sales line items.
ALTER TABLE Fact_Sales
ADD COLUMN Order_ID VARCHAR(255); -- Or appropriate data type for your Order IDs

ALTER TABLE Fact_Sales
ADD COLUMN Promotion_ID INTEGER; -- Nullable

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_promotion
FOREIGN KEY (Promotion_ID) REFERENCES Dim_Promotion(Promotion_ID);

-- Add Campaign_ID to Fact_Sales for direct attribution (if applicable)
ALTER TABLE Fact_Sales
ADD COLUMN Campaign_ID INTEGER; -- Nullable

-- See 02_dim_campaign.sql for creating Dim_Campaign and then updating Fact_Sales FK.

PRINT 'Fact_Sales and potentially Dim_Promotion modified.';