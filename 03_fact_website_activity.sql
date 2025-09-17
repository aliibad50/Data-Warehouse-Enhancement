-- Creating Dim_Session and Fact_Website_Activity

-- Tables for Use Case 1: Browse Behavior Segmentation

CREATE TABLE Dim_Session (
    Session_ID VARCHAR(255) PRIMARY KEY, -- Or BIGSERIAL if auto-generated numeric
    Customer_ID INTEGER,                 -- Nullable for anonymous sessions
    Session_Start_Timestamp TIMESTAMP,
    Session_End_Timestamp TIMESTAMP,
    Device_Type VARCHAR(50),
    Browser_Name VARCHAR(100),
    Operating_System VARCHAR(100),
    IP_Address VARCHAR(45),              -- For potential geo-lookup
    FOREIGN KEY (Customer_ID) REFERENCES Dim_Customer(Customer_ID)
);

CREATE TABLE Fact_Website_Activity (
    Activity_ID BIGSERIAL PRIMARY KEY,
    Session_ID VARCHAR(255) NOT NULL,
    Customer_ID INTEGER,                 -- Nullable, can be backfilled
    Date_ID INTEGER NOT NULL,
    Event_Timestamp TIMESTAMP NOT NULL,
    Event_Type VARCHAR(100) NOT NULL,    -- 'PAGE_VIEW', 'PRODUCT_VIEW', 'ADD_TO_CART', 'CATEGORY_VIEW'
    Product_ID INTEGER,                  -- Nullable
    Category_Viewed VARCHAR(255),        -- Nullable
    URL VARCHAR(2048),
    Referrer_URL VARCHAR(2048),
    -- Add other relevant attributes like search_term, custom_dimensions, etc.
    FOREIGN KEY (Session_ID) REFERENCES Dim_Session(Session_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Dim_Customer(Customer_ID),
    FOREIGN KEY (Date_ID) REFERENCES Dim_Date(Date_ID),
    FOREIGN KEY (Product_ID) REFERENCES Dim_Product(Product_ID)
);

-- Indexing recommendations for performance
CREATE INDEX idx_fact_website_activity_event_type ON Fact_Website_Activity(Event_Type);
CREATE INDEX idx_fact_website_activity_session_id ON Fact_Website_Activity(Session_ID);
CREATE INDEX idx_fact_website_activity_customer_id ON Fact_Website_Activity(Customer_ID);
CREATE INDEX idx_fact_website_activity_product_id ON Fact_Website_Activity(Product_ID);


PRINT 'Dim_Session and Fact_Website_Activity created.';