use project_supply_chain_data;

Show tables;

select count(*) from supply_chain_data;

select count(*) from Supplier_Performance;

describe supply_chain_data;

describe Supplier_Performance;

select * from supply_chain_data limit 10;

select *from Supplier_Performance;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Supplier_Name IS NULL) AS Missing_Supplier,
    SUM(Cost_per_Unit_INR IS NULL) AS Missing_Cost,
    SUM(Lead_Time_Days IS NULL) AS Missing_Lead_Time,
    SUM(Defect_Rate_Percent IS NULL) AS Missing_Defect_Rate
FROM Supplier_Performance;

SELECT
    COUNT(*) AS Total_Rows,

    SUM(`Product type` IS NULL) AS Missing_Product_Type,
    SUM(SKU IS NULL) AS Missing_SKU,
    SUM(Price IS NULL) AS Missing_Price,
    SUM(Availability IS NULL) AS Missing_Availability,
    SUM(`Number of products sold` IS NULL) AS Missing_Products_Sold,
    SUM(`Revenue generated` IS NULL) AS Missing_Revenue,
    SUM(`Customer demographics` IS NULL) AS Missing_Customer_Demographics,
    SUM(`Stock levels` IS NULL) AS Missing_Stock_Levels,
    SUM(`Lead times` IS NULL) AS Missing_Lead_Times,
    SUM(`Order quantities` IS NULL) AS Missing_Order_Quantities,
    SUM(`Shipping times` IS NULL) AS Missing_Shipping_Times,
    SUM(`Shipping carriers` IS NULL) AS Missing_Shipping_Carriers,
    SUM(`Shipping costs` IS NULL) AS Missing_Shipping_Costs,
    SUM(`Supplier name` IS NULL) AS Missing_Supplier_Name,
    SUM(Location IS NULL) AS Missing_Location,
    SUM(`Lead time` IS NULL) AS Missing_Lead_Time,
    SUM(`Production volumes` IS NULL) AS Missing_Production_Volumes,
    SUM(`Manufacturing lead time` IS NULL) AS Missing_Manufacturing_Lead_Time,
    SUM(`Manufacturing costs` IS NULL) AS Missing_Manufacturing_Costs,
    SUM(`Inspection results` IS NULL) AS Missing_Inspection_Results,
    SUM(`Defect rates` IS NULL) AS Missing_Defect_Rates,
    SUM(`Transportation modes` IS NULL) AS Missing_Transportation_Modes,
    SUM(Routes IS NULL) AS Missing_Routes,
    SUM(Costs IS NULL) AS Missing_Costs
	
FROM supply_chain_data;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CONCAT_WS('|',
        `Product type`,
        SKU,
        Price,
        Availability,
        `Number of products sold`,
        `Revenue generated`,
        `Customer demographics`,
        `Stock levels`,
        `Lead times`,
        `Order quantities`,
        `Shipping times`,
        `Shipping carriers`,
        `Shipping costs`,
        `Supplier name`,
        Location,
        `Lead time`,
        `Production volumes`,
        `Manufacturing lead time`,
        `Manufacturing costs`,
        `Inspection results`,
        `Defect rates`,
        `Transportation modes`,
        Routes,
        Costs
    )) AS Unique_Rows
FROM supply_chain_data;


SELECT
    SUM(Price < 0) AS Negative_Price,
    SUM(Availability < 0) AS Negative_Availability,
    SUM(`Number of products sold` < 0) AS Negative_Sales,
    SUM(`Revenue generated` < 0) AS Negative_Revenue,
    SUM(`Stock levels` < 0) AS Negative_Stock,
    SUM(`Lead times` < 0) AS Negative_Lead_Times,
    SUM(`Order quantities` < 0) AS Negative_Order_Quantities,
    SUM(`Shipping times` < 0) AS Negative_Shipping_Times,
    SUM(`Shipping costs` < 0) AS Negative_Shipping_Costs,
    SUM(`Lead time` < 0) AS Negative_Lead_Time,
    SUM(`Production volumes` < 0) AS Negative_Production,
    SUM(`Manufacturing lead time` < 0) AS Negative_Manufacturing_Time,
    SUM(`Manufacturing costs` < 0) AS Negative_Manufacturing_Costs,
    SUM(`Defect rates` < 0) AS Negative_Defect_Rates,
    SUM(Costs < 0) AS Negative_Route_Costs
FROM supply_chain_data;


SELECT
    SUM(Cost_per_Unit_INR < 0) AS Negative_Cost,
    SUM(Lead_Time_Days < 0) AS Negative_Lead_Time,
    SUM(Defect_Rate_Percent < 0) AS Negative_Defect_Rate
FROM Supplier_Performance;


SELECT
    MIN(Price) AS Min_Price,
    MAX(Price) AS Max_Price,

    MIN(Availability) AS Min_Availability,
    MAX(Availability) AS Max_Availability,

    MIN(`Number of products sold`) AS Min_Sales,
    MAX(`Number of products sold`) AS Max_Sales,

    MIN(`Revenue generated`) AS Min_Revenue,
    MAX(`Revenue generated`) AS Max_Revenue,

    MIN(`Stock levels`) AS Min_Stock,
    MAX(`Stock levels`) AS Max_Stock,

    MIN(`Lead times`) AS Min_Lead_Times,
    MAX(`Lead times`) AS Max_Lead_Times,

    MIN(`Shipping costs`) AS Min_Shipping_Cost,
    MAX(`Shipping costs`) AS Max_Shipping_Cost,

    MIN(`Defect rates`) AS Min_Defect_Rate,
    MAX(`Defect rates`) AS Max_Defect_Rate

FROM supply_chain_data;


SELECT
    MIN(Cost_per_Unit_INR) AS Min_Cost,
    MAX(Cost_per_Unit_INR) AS Max_Cost,
    MIN(Lead_Time_Days) AS Min_Lead_Time,
    MAX(Lead_Time_Days) AS Max_Lead_Time,
    MIN(Defect_Rate_Percent) AS Min_Defect_Rate,
    MAX(Defect_Rate_Percent) AS Max_Defect_Rate
FROM Supplier_Performance;


SELECT
    MIN(`Order quantities`) AS Min_Order_Qty,
    MAX(`Order quantities`) AS Max_Order_Qty,

    MIN(`Shipping times`) AS Min_Shipping_Time,
    MAX(`Shipping times`) AS Max_Shipping_Time,

    MIN(`Lead time`) AS Min_Lead_Time,
    MAX(`Lead time`) AS Max_Lead_Time,

    MIN(`Production volumes`) AS Min_Production,
    MAX(`Production volumes`) AS Max_Production,

    MIN(`Manufacturing lead time`) AS Min_Manufacturing_Time,
    MAX(`Manufacturing lead time`) AS Max_Manufacturing_Time,

    MIN(`Manufacturing costs`) AS Min_Manufacturing_Cost,
    MAX(`Manufacturing costs`) AS Max_Manufacturing_Cost,

    MIN(Costs) AS Min_Route_Cost,
    MAX(Costs) AS Max_Route_Cost

FROM supply_chain_data;
SELECT DISTINCT `Product type`
FROM supply_chain_data;

SELECT DISTINCT `Inspection results`
FROM supply_chain_data;

SELECT DISTINCT `Transportation modes`
FROM supply_chain_data;

SELECT DISTINCT `Shipping carriers`
FROM supply_chain_data;

SELECT DISTINCT `Supplier name`
FROM supply_chain_data;

SELECT DISTINCT
    `Supplier name`
FROM supply_chain_data
ORDER BY `Supplier name`;

SELECT DISTINCT
    Supplier_Name
FROM Supplier_Performance
ORDER BY Supplier_Name;

-- 1. PRODUCT ANALYSIS (revenue aur products sold) --
SELECT `Product type`,
       COUNT(*) AS Total_SKUs,
       SUM(`Number of products sold`) AS Units_Sold,
       ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
       ROUND(AVG(Price), 2) AS Avg_Price
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

-- 2. INVENTORY ANALYSIS (stock levels aur availability) --
SELECT `Product type`,
       SUM(`Stock levels`) AS Total_Stock,
       SUM(Availability) AS Total_Availability,
       SUM(`Order quantities`) AS Total_Order_Qty,
       SUM(`Number of products sold`) AS Units_Sold,
       ROUND(SUM(`Stock levels`) / NULLIF(SUM(`Number of products sold`), 0), 2) AS Stock_to_Sales_Ratio
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Stock DESC;

-- 2b. Low stock risk SKUs --
SELECT `Product type`, SKU, `Stock levels`, `Order quantities`, Availability
FROM supply_chain_data
WHERE `Stock levels` < `Order quantities`
ORDER BY `Stock levels`;

-- 3. SUPPLIER ANALYSIS (supplier performance) --
SELECT `Supplier name`,
       COUNT(*) AS Total_Products,
       ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
       ROUND(AVG(`Shipping costs`), 2) AS Avg_Shipping_Cost,
       ROUND(AVG(`Defect rates`), 2) AS Avg_Defect_Rate,
       ROUND(AVG(`Lead time`), 2) AS Avg_Supplier_Lead_Time,
       ROUND(AVG(`Manufacturing costs`), 2) AS Avg_Mfg_Cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Revenue DESC;

-- 3b. Supplier_Performance (benchmark A, B, C - alag analysis, join nahi)
SELECT Supplier_Name, Cost_per_Unit_INR, Lead_Time_Days, Defect_Rate_Percent
FROM Supplier_Performance
ORDER BY Defect_Rate_Percent;

-- 4. SHIPPING ANALYSIS (shipping times aur costs) --
SELECT `Shipping carriers`,
       COUNT(*) AS Orders,
       ROUND(AVG(`Shipping times`), 2) AS Avg_Shipping_Time,
       ROUND(AVG(`Shipping costs`), 2) AS Avg_Shipping_Cost,
       ROUND(SUM(`Shipping costs`), 2) AS Total_Shipping_Cost
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Avg_Shipping_Cost;

-- 5. MANUFACTURING ANALYSIS (manufacturing costs aur lead times) --
SELECT `Product type`,
       ROUND(AVG(`Manufacturing costs`), 2) AS Avg_Mfg_Cost,
       ROUND(AVG(`Manufacturing lead time`), 2) AS Avg_Mfg_Lead_Time,
       SUM(`Production volumes`) AS Total_Production,
       ROUND(AVG(`Lead time`), 2) AS Avg_Supplier_Lead_Time
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Avg_Mfg_Cost DESC;

-- 6. QUALITY ANALYSIS (defect rates aur inspection results) --
SELECT `Inspection results`,
       COUNT(*) AS Products,
       ROUND(AVG(`Defect rates`), 2) AS Avg_Defect_Rate,
       ROUND(MAX(`Defect rates`), 2) AS Max_Defect_Rate
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Avg_Defect_Rate DESC;

-- 6b. Defect by product type
SELECT `Product type`,
       ROUND(AVG(`Defect rates`), 2) AS Avg_Defect_Rate,
       SUM(`Inspection results` = 'Fail') AS Failed_Count
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Avg_Defect_Rate DESC;

-- 7. TRANSPORTATION ANALYSIS (modes aur route costs) --
SELECT `Transportation modes`,
       COUNT(*) AS Shipments,
       ROUND(AVG(Costs), 2) AS Avg_Route_Cost,
       ROUND(SUM(Costs), 2) AS Total_Route_Cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Avg_Route_Cost;

-- 7b. Route wise
SELECT Routes, `Transportation modes`,
       COUNT(*) AS Shipments,
       ROUND(AVG(Costs), 2) AS Avg_Route_Cost
FROM supply_chain_data
GROUP BY Routes, `Transportation modes`
ORDER BY Avg_Route_Cost DESC;

-- 8. DIAGNOSTIC: PRODUCT-WISE COMPARISON (dashboard ka base) --
SELECT `Product type`,
       SUM(`Number of products sold`) AS Units_Sold,
       ROUND(SUM(`Revenue generated`), 2) AS Revenue,
       ROUND(AVG(`Manufacturing costs`), 2) AS Avg_Mfg_Cost,
       ROUND(AVG(`Shipping costs`), 2) AS Avg_Ship_Cost,
       ROUND(AVG(`Lead times`), 2) AS Avg_Lead_Time,
       ROUND(AVG(`Defect rates`), 2) AS Avg_Defect_Rate,
       SUM(`Stock levels`) AS Total_Stock
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Revenue DESC;

-- OPTIONAL: Customer aur Location --               
SELECT `Customer demographics`,
       SUM(`Number of products sold`) AS Units_Sold,
       ROUND(SUM(`Revenue generated`), 2) AS Revenue
FROM supply_chain_data
GROUP BY `Customer demographics`
ORDER BY Revenue DESC;

SELECT Location,
       COUNT(*) AS Products,
       ROUND(SUM(`Revenue generated`), 2) AS Revenue,
       ROUND(AVG(`Lead time`), 2) AS Avg_Lead_Time,
       ROUND(AVG(`Defect rates`), 2) AS Avg_Defect_Rate
FROM supply_chain_data
GROUP BY Location
ORDER BY Revenue DESC;

SELECT COUNT(*) AS mismatch
FROM supply_chain_data
WHERE ROUND(Price * `Number of products sold`, 2) <> ROUND(`Revenue generated`, 2);

SELECT ROUND(SUM(`Revenue generated`), 2) AS Reported_Revenue,
       ROUND(SUM(Price * `Number of products sold`), 2) AS Calculated_Revenue
FROM supply_chain_data;


select * from supply_chain_data limit 100;


SELECT * FROM Supplier_Performance;