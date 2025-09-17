-- SQL queries for use cases

-- Sample Analytical Queries for Various Use Cases

-- Use Case 1: Browse Behavior - Categories viewed by logged-in customers
SELECT
    dc.Customer_Name,
    fwa.Category_Viewed,
    COUNT(DISTINCT fwa.Session_ID) AS Sessions_Viewing_Category,
    COUNT(fwa.Activity_ID) AS Total_Category_Views
FROM Fact_Website_Activity fwa
JOIN Dim_Customer dc ON fwa.Customer_ID = dc.Customer_ID
WHERE fwa.Event_Type = 'CATEGORY_VIEW' AND fwa.Customer_ID IS NOT NULL
GROUP BY dc.Customer_Name, fwa.Category_Viewed
ORDER BY Total_Category_Views DESC;

-- Use Case 1: Browse Behavior - Products added to cart by logged-in customers
SELECT
    dc.Customer_Name,
    dp.Product_Name,
    COUNT(fwa.Activity_ID) AS Times_Added_To_Cart
FROM Fact_Website_Activity fwa
JOIN Dim_Customer dc ON fwa.Customer_ID = dc.Customer_ID
JOIN Dim_Product dp ON fwa.Product_ID = dp.Product_ID
WHERE fwa.Event_Type = 'ADD_TO_CART' AND fwa.Customer_ID IS NOT NULL
GROUP BY dc.Customer_Name, dp.Product_Name
ORDER BY Times_Added_To_Cart DESC;

-- Use Case 2: Loyalty Program - Customer distribution by Tier
SELECT
    Tier_Level,
    COUNT(DISTINCT Customer_ID) AS Number_Of_Members
FROM Dim_Loyalty_Member
WHERE Is_Current = TRUE -- Assuming SCD Type 2
GROUP BY Tier_Level
ORDER BY Number_Of_Members DESC;

-- Use Case 2: Loyalty Program - Average Sales Amount by Loyalty Tier
SELECT
    dlm.Tier_Level,
    AVG(fs.Sales_Amount) AS Average_Sales_Amount_Per_Item, -- Or sum sales per order then average
    COUNT(DISTINCT fs.Order_ID) AS Total_Orders,
    SUM(fs.Sales_Amount) AS Total_Sales_From_Tier
FROM Fact_Sales fs
JOIN Dim_Customer dc ON fs.Customer_ID = dc.Customer_ID
JOIN Dim_Loyalty_Member dlm ON dc.Customer_ID = dlm.Customer_ID
WHERE dlm.Is_Current = TRUE
GROUP BY dlm.Tier_Level
ORDER BY Average_Sales_Amount_Per_Item DESC;

-- Use Case 3: High-Value Segments - Customers with high purchase frequency and loyalty engagement
WITH CustomerRFM AS (
    SELECT
        fs.Customer_ID,
        COUNT(DISTINCT fs.Order_ID) AS Frequency,
        SUM(fs.Sales_Amount) AS MonetaryValue,
        MAX(dd.Date) AS LastPurchaseDate
    FROM Fact_Sales fs
    JOIN Dim_Date dd ON fs.Date_ID = dd.Date_ID
    GROUP BY fs.Customer_ID
)
SELECT
    dc.Customer_Name,
    cr.Frequency,
    cr.MonetaryValue,
    cr.LastPurchaseDate,
    dlm.Tier_Level,
    dlm.Points_Balance
FROM CustomerRFM cr
JOIN Dim_Customer dc ON cr.Customer_ID = dc.Customer_ID
JOIN Dim_Loyalty_Member dlm ON cr.Customer_ID = dlm.Customer_ID
WHERE dlm.Is_Current = TRUE AND dlm.Tier_Level IN ('Gold', 'Platinum') -- Example high tiers
ORDER BY cr.MonetaryValue DESC, cr.Frequency DESC;

-- Use Case 3: Correlation between Demographics (Age Group) and Loyalty Tier
-- (Assuming Age is populated in Dim_Customer and you can create Age_Group)
SELECT
    CASE
        WHEN dc.Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN dc.Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN dc.Age BETWEEN 36 AND 45 THEN '36-45'
        ELSE '46+'
    END AS Age_Group,
    dlm.Tier_Level,
    COUNT(DISTINCT dc.Customer_ID) AS Number_Of_Customers
FROM Dim_Customer dc
JOIN Dim_Loyalty_Member dlm ON dc.Customer_ID = dlm.Customer_ID
WHERE dlm.Is_Current = TRUE AND dc.Age IS NOT NULL
GROUP BY Age_Group, dlm.Tier_Level
ORDER BY Age_Group, dlm.Tier_Level;

-- Use Case 3: Churned Customers Analysis (e.g., no purchase in last 180 days)
WITH CustomerLastPurchase AS (
    SELECT
        fs.Customer_ID,
        MAX(dd.Date) AS Last_Purchase_Date
    FROM Fact_Sales fs
    JOIN Dim_Date dd ON fs.Date_ID = dd.Date_ID
    GROUP BY fs.Customer_ID
),
ChurnedCustomers AS (
    SELECT
        Customer_ID,
        Last_Purchase_Date
    FROM CustomerLastPurchase
    WHERE Last_Purchase_Date < (CURRENT_DATE - INTERVAL '180 days') -- Adjust interval as needed
)
SELECT
    cc.Customer_ID,
    dc.Customer_Name,
    dc.City,
    dc.State,
    cc.Last_Purchase_Date,
    dlm.Tier_Level AS Tier_At_Last_Known_Status -- Requires SCD to see tier before churn
FROM ChurnedCustomers cc
JOIN Dim_Customer dc ON cc.Customer_ID = dc.Customer_ID
LEFT JOIN Dim_Loyalty_Member dlm ON cc.Customer_ID = dlm.Customer_ID AND dlm.Is_Current = TRUE -- Or join based on date for historical tier
ORDER BY cc.Last_Purchase_Date;


-- Use Case 4: Demographic Segmentation - Sales by State and Gender
SELECT
    dc.State,
    dc.Gender,
    COUNT(DISTINCT fs.Order_ID) AS Total_Orders,
    SUM(fs.Sales_Amount) AS Total_Sales
FROM Fact_Sales fs
JOIN Dim_Customer dc ON fs.Customer_ID = dc.Customer_ID
WHERE dc.State IS NOT NULL AND dc.Gender IS NOT NULL
GROUP BY dc.State, dc.Gender
ORDER BY dc.State, Total_Sales DESC;

-- Use Case 5: Product Affinity (Market Basket Analysis - items frequently bought together)
-- This query identifies pairs of products bought together.
-- More advanced analysis (Apriori, FP-Growth) would typically be done in Python/R or specialized tools.
WITH OrderProductPairs AS (
    SELECT DISTINCT
        fs1.Order_ID,
        fs1.Product_ID AS Product1_ID,
        fs2.Product_ID AS Product2_ID
    FROM Fact_Sales fs1
    JOIN Fact_Sales fs2 ON fs1.Order_ID = fs2.Order_ID AND fs1.Product_ID < fs2.Product_ID
    -- fs1.Product_ID < fs2.Product_ID to avoid duplicate pairs (A,B) and (B,A) and self-pairs (A,A)
)
SELECT
    p1.Product_Name AS Product1,
    p2.Product_Name AS Product2,
    COUNT(opp.Order_ID) AS Frequency_Of_Pair
FROM OrderProductPairs opp
JOIN Dim_Product p1 ON opp.Product1_ID = p1.Product_ID
JOIN Dim_Product p2 ON opp.Product2_ID = p2.Product_ID
GROUP BY p1.Product_Name, p2.Product_Name
ORDER BY Frequency_Of_Pair DESC
LIMIT 20; -- Show top 20 pairs

PRINT 'Sample analytical queries provided.';