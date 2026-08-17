SET SERVEROUTPUT ON SIZE UNLIMITED;
SET SQLBLANKLINES ON;
SET DEFINE OFF;
SET VERIFY OFF
SET LINESIZE 260
SET PAGESIZE 100

-- View supplier category contribution and sourcing concentration
CREATE OR REPLACE VIEW VW_SUPPLIER_CATEGORY_SUPPLY AS
WITH received_supply AS (
    SELECT
        s.SupplierID,
        s.SupplierName,
        pc.CategoryID,
        pc.CategoryName,
        COUNT(DISTINCT po.PurchaseOrderID) AS DeliveredPOCount,
        COUNT(DISTINCT i.ItemID)           AS DistinctItemsSupplied,
        SUM(poi.QuantityReceived)          AS TotalQtySupplied,
        SUM(poi.LineTotal)                 AS TotalSupplyValue
    FROM Suppliers s
    JOIN Purchase_Orders po
        ON po.SupplierID = s.SupplierID
    JOIN Purchase_Order_Items poi
        ON poi.PurchaseOrderID = po.PurchaseOrderID
    JOIN Items i
        ON i.ItemID = poi.ItemID
    JOIN Product_Categories pc
        ON pc.CategoryID = i.CategoryID
    WHERE po.Status = 'RECEIVED'
      AND po.ReceivedDate IS NOT NULL
      AND poi.QuantityReceived > 0
    GROUP BY
        s.SupplierID,
        s.SupplierName,
        pc.CategoryID,
        pc.CategoryName
)
SELECT
    SupplierID,
    SupplierName,
    CategoryID,
    CategoryName,
    DeliveredPOCount,
    DistinctItemsSupplied,
    TotalQtySupplied,
    ROUND(TotalSupplyValue, 2) AS TotalSupplyValue,
    
    -- Percentage of this supplier-category quantity compared with all supplied quantity
    ROUND(
        100 * TotalQtySupplied /
        NULLIF(SUM(TotalQtySupplied) OVER (), 0),
        2
    ) AS CategorySupplySharePct,
    
    -- Percentage of this supplier's total quantity compared with all suppliers
    ROUND(
        100 * SUM(TotalQtySupplied) OVER (PARTITION BY SupplierID) /
        NULLIF(SUM(TotalQtySupplied) OVER (), 0),
        2
    ) AS SupplierOverallSharePct

FROM received_supply;


-- Query to utilise the VW_SUPPLIER_CATEGORY_SUPPLY
COLUMN CategoryName     FORMAT A28
COLUMN SupplierName		FORMAT A38
SELECT
    CategoryName,
    SupplierName,
    TotalQtySupplied,
    CategorySharePct
FROM (
    SELECT
        CategoryName,
        SupplierName,
        TotalQtySupplied,
        ROUND(
            100 * TotalQtySupplied /
            NULLIF(SUM(TotalQtySupplied) OVER (PARTITION BY CategoryName), 0),
            2
        ) AS CategorySharePct,
        ROW_NUMBER() OVER (
            PARTITION BY CategoryName
            ORDER BY TotalQtySupplied DESC
        ) AS CategoryRank
    FROM VW_SUPPLIER_CATEGORY_SUPPLY
)
WHERE CategoryRank <= 1
ORDER BY
    CategoryName,
    CategoryRank;

CLEAR COLUMNS

-- View delivery performance and capacity
CREATE OR REPLACE VIEW VW_DELIVERY_PERFORMANCE AS
SELECT 
    dc.DeliveryCompanyID,
    dc.CompanyName,
    d.DeliveryID,
    d.OrderID,
    d.DeliveryFee,
    d.ScheduledDeliveryDate,
    d.DeliveredDateTime,
    d.Status,
    o.OrderDateTime,
    o.BranchID,
    b.BranchName,
    b.State,
    EXTRACT(YEAR FROM o.OrderDateTime) AS OrderYear,
    EXTRACT(MONTH FROM o.OrderDateTime) AS OrderMonth,
    CASE WHEN d.Status = 'DELIVERED' THEN 1 ELSE 0 END AS IsSuccess,
    -- Calculate delivery duration in days (decimal)
    CASE 
        WHEN d.DeliveredDateTime IS NOT NULL AND d.ScheduledDeliveryDate IS NOT NULL 
        THEN CAST(d.DeliveredDateTime AS DATE) - d.ScheduledDeliveryDate
        ELSE NULL 
    END AS DeliveryDurationDays
FROM DELIVERY_COMPANIES dc
JOIN DELIVERIES d ON dc.DeliveryCompanyID = d.DeliveryCompanyID
JOIN ORDERS o ON d.OrderID = o.OrderID
JOIN BRANCHES b ON o.BranchID = b.BranchID;


-- Evaluates delivery companies average delays 
COLUMN PeakMonth	        FORMAT A12
COLUMN CompanyName          FORMAT A25
COLUMN CapacityStatus		FORMAT A20

WITH peak_month AS (
    SELECT OrderMonth
    FROM (
        SELECT
            OrderMonth,
            COUNT(DeliveryID) AS Volume
        FROM VW_DELIVERY_PERFORMANCE
        GROUP BY OrderMonth
        ORDER BY Volume DESC
    )
    WHERE ROWNUM = 1
),

delivery_stats AS (
    SELECT
        d.OrderMonth,
        d.CompanyName,
        COUNT(d.DeliveryID) AS DeliveredVolume,
        ROUND(
            100 * SUM(d.IsSuccess) /
            NULLIF(COUNT(*), 0),
            2
        ) AS SuccessRate,
        ROUND(AVG(d.DeliveryDurationDays), 2) AS AvgDelayDays
    FROM VW_DELIVERY_PERFORMANCE d
    JOIN peak_month p
        ON p.OrderMonth = d.OrderMonth
    GROUP BY
        d.OrderMonth,
        d.CompanyName
),

ranked_delivery AS (
    SELECT
        TO_CHAR(
            TO_DATE(LPAD(OrderMonth, 2, '0'), 'MM'),
            'FMMonth'
        ) AS PeakMonth,
        CompanyName,
        DeliveredVolume,
        SuccessRate,
        AvgDelayDays,
        ROW_NUMBER() OVER (
            ORDER BY
                SuccessRate ASC,
                AvgDelayDays DESC NULLS LAST
        ) AS PerformanceRank,
        CASE
            WHEN AvgDelayDays > 1.0
            THEN 'STRUGGLING'
            ELSE 'NORMAL'
        END AS CapacityStatus
    FROM delivery_stats
)
SELECT
    PeakMonth,
    CompanyName,
    DeliveredVolume,
    SuccessRate,
    AvgDelayDays,
    CapacityStatus
FROM ranked_delivery
ORDER BY
    PerformanceRank;

CLEAR COLUMNS
TTITLE OFF
