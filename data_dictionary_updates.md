# Data Dictionary Updates

This document outlines new tables and modifications to existing tables in the Method SWAG Data Warehouse.

## Modified Tables

### `Dim_Customer`
* `Date_Of_Birth` (DATE): Customer's date of birth.
* `Age` (INTEGER): Customer's age, potentially calculated.
* `Gender` (VARCHAR(50)): Customer's gender.
* `City` (VARCHAR(100)): Customer's city.
* `State` (VARCHAR(100)): Customer's state.
* `Zip_Code` (VARCHAR(20)): Customer's zip code.
* `Country` (VARCHAR(100)): Customer's country.
* `Income_Bracket` (VARCHAR(50)): Customer's income bracket (if available).
* `Demographics` (VARCHAR): To be phased out or re-evaluated.

### `Fact_Sales`
* `Order_ID` (VARCHAR(255)): Identifier for a single customer order, grouping multiple sales line items.
* `Promotion_ID` (INTEGER, FK to `Dim_Promotion`): Identifier for the promotion applied to the sale, if any.
* `Campaign_ID` (INTEGER, FK to `Dim_Campaign`): Identifier for the marketing campaign attributed to the sale, if any.

## New Tables

### `Dim_Campaign`
*(Formerly `Fact_Campaign`, now correctly modeled as a dimension)*
* `Campaign_ID` (SERIAL, PK): Unique identifier for the campaign.
* `Campaign_Name` (VARCHAR(255)): Name of the campaign.
* `Campaign_Type` (VARCHAR(100)): Type of campaign (e.g., email, social media).
* `Channel` (VARCHAR(100)): Channel used for the campaign.
* `Start_Date` (DATE): Campaign start date.
* `End_Date` (DATE): Campaign end date.
* `Cost` (DECIMAL(18,2)): Cost of running the campaign.

### `Dim_Session`
* `Session_ID` (VARCHAR(255), PK): Unique identifier for a user's web session.
* `Customer_ID` (INTEGER, FK to `Dim_Customer`): Linked customer, if logged in.
* `Session_Start_Timestamp` (TIMESTAMP): When the session began.
* `Session_End_Timestamp` (TIMESTAMP): When the session ended.
* `Device_Type` (VARCHAR(50)): e.g., 'desktop', 'mobile'.
* `Browser_Name` (VARCHAR(100)): Browser used.
* `Operating_System` (VARCHAR(100)): OS used.
* `IP_Address` (VARCHAR(45)): IP address of the user.

### `Fact_Website_Activity`
* `Activity_ID` (BIGSERIAL, PK): Unique identifier for a website activity event.
* `Session_ID` (VARCHAR(255), FK to `Dim_Session`): Associated web session.
* `Customer_ID` (INTEGER, FK to `Dim_Customer`): Associated customer, if known.
* `Date_ID` (INTEGER, FK to `Dim_Date`): Date of the event.
* `Event_Timestamp` (TIMESTAMP): Precise timestamp of the event.
* `Event_Type` (VARCHAR(100)): Type of event (e.g., 'PAGE_VIEW', 'ADD_TO_CART').
* `Product_ID` (INTEGER, FK to `Dim_Product`): Product involved in the event, if any.
* `Category_Viewed` (VARCHAR(255)): Category viewed, if applicable.
* `URL` (VARCHAR(2048)): URL of the page.
* `Referrer_URL` (VARCHAR(2048)): Referrer URL.

### `Dim_Loyalty_Member`
* `Loyalty_Member_SK` (SERIAL, PK): Surrogate key for handling changes (SCD Type 2).
* `Loyalty_Member_ID_NK` (VARCHAR(255)): Natural key from the loyalty system.
* `Customer_ID` (INTEGER, FK to `Dim_Customer`): Associated customer.
* `Loyalty_Program_Name` (VARCHAR(255)): Name of the loyalty program.
* `Tier_Level` (VARCHAR(100)): Customer's loyalty tier.
* `Points_Balance` (INTEGER): Current points balance.
* `Sign_Up_Date` (DATE): Date customer signed up for the loyalty program.
* `Effective_Start_Date` (DATE): For SCD Type 2, when this record became current.
* `Effective_End_Date` (DATE): For SCD Type 2, when this record expired.
* `Is_Current` (BOOLEAN): For SCD Type 2, if this is the current record.