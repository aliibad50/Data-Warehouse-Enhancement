-- Creating Dim_Loyalty_Member

-- Table for Use Case 2: Loyalty Program Integration

CREATE TABLE Dim_Loyalty_Member (
    Loyalty_Member_SK SERIAL PRIMARY KEY,          -- Surrogate Key for SCD Type 2
    Loyalty_Member_ID_NK VARCHAR(255) NOT NULL,    -- Natural Key from source system
    Customer_ID INTEGER NOT NULL,
    Loyalty_Program_Name VARCHAR(255),
    Tier_Level VARCHAR(100),
    Points_Balance INTEGER,
    Sign_Up_Date DATE,

    Effective_Start_Date DATE NOT NULL,
    Effective_End_Date DATE,
    Is_Current BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (Loyalty_Member_ID_NK, Effective_Start_Date), -- Ensure uniqueness for SCD
    FOREIGN KEY (Customer_ID) REFERENCES Dim_Customer(Customer_ID)
);

-- Indexing recommendations
CREATE INDEX idx_dim_loyalty_member_customer_id ON Dim_Loyalty_Member(Customer_ID);
CREATE INDEX idx_dim_loyalty_member_tier_level ON Dim_Loyalty_Member(Tier_Level);
CREATE INDEX idx_dim_loyalty_member_nk ON Dim_Loyalty_Member(Loyalty_Member_ID_NK);


PRINT 'Dim_Loyalty_Member created.';