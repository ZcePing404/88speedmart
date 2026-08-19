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

-- ============================================================================
-- VIEW: VW_SUPPLIER_MONTHLY_PERFORMANCE
-- Purpose: Pre-aggregate supplier purchasing performance by month.
--          Separates PO-level metrics (amount, on-time, lead time)
--          from item-level metrics (items supplied, quantity received)
--          to avoid fan-out from joining PO headers to line items.
-- ============================================================================
-- REDESIGNED VIEW: VW_SUPPLIER_MONTHLY_PERFORMANCE
-- Changes:
--   1. Excludes CANCELLED POs from all calculations
--   2. Uses LEFT JOIN so suppliers with zero POs still appear
--   3. Separates PO-level and item-level aggregation to avoid fan-out
-- ============================================================================
CREATE OR REPLACE VIEW VW_SUPPLIER_MONTHLY_PERFORMANCE AS
WITH po_data AS (
    SELECT
        po.SupplierID,
		po.OrderDate,
        EXTRACT(YEAR  FROM po.OrderDate) AS OrderYear,
        EXTRACT(MONTH FROM po.OrderDate) AS OrderMonth,
        po.PurchaseOrderID,
        po.TotalAmount,
        po.ReceivedDate,
        po.ExpectedDeliveryDate,
        po.Status
    FROM Purchase_Orders po
    WHERE po.Status <> 'CANCELLED'   -- ← KEY FIX: exclude cancelled
),
po_agg AS (
    SELECT
        SupplierID,
        OrderYear,
        OrderMonth,
        COUNT(PurchaseOrderID) AS POCount,
        SUM(TotalAmount)       AS TotalAmount,
        COUNT(CASE
            WHEN ReceivedDate IS NOT NULL THEN 1
        END) AS ReceivedPOCount,
        COUNT(CASE
            WHEN ReceivedDate IS NOT NULL
                 AND ExpectedDeliveryDate IS NOT NULL
                 AND ReceivedDate <= ExpectedDeliveryDate
            THEN 1
        END) AS OnTimePOCount,
        AVG(CASE
            WHEN ReceivedDate IS NOT NULL
                 AND ExpectedDeliveryDate IS NOT NULL
            THEN ReceivedDate - ExpectedDeliveryDate
        END) AS AvgLeadTimeVariance
    FROM po_data
    GROUP BY SupplierID, OrderYear, OrderMonth
),
item_agg AS (
    SELECT
        po.SupplierID,
        EXTRACT(YEAR  FROM po.OrderDate) AS OrderYear,
        EXTRACT(MONTH FROM po.OrderDate) AS OrderMonth,
        COUNT(DISTINCT poi.ItemID) AS DistinctItemsSupplied,
        SUM(poi.QuantityReceived)  AS TotalQtyReceived
    FROM po_data po
    JOIN Purchase_Order_Items poi
      ON poi.PurchaseOrderID = po.PurchaseOrderID
    GROUP BY po.SupplierID,
             EXTRACT(YEAR  FROM po.OrderDate),
             EXTRACT(MONTH FROM po.OrderDate)
)
SELECT
    s.SupplierID,
    s.SupplierName,
    s.Status       AS SupplierStatus,
    pa.OrderYear,
    pa.OrderMonth,
    NVL(pa.POCount, 0)              AS POCount,
    NVL(pa.TotalAmount, 0)          AS TotalAmount,
    NVL(pa.ReceivedPOCount, 0)      AS ReceivedPOCount,
    NVL(pa.OnTimePOCount, 0)        AS OnTimePOCount,
    pa.AvgLeadTimeVariance,
    NVL(ia.DistinctItemsSupplied, 0) AS DistinctItemsSupplied,
    NVL(ia.TotalQtyReceived, 0)      AS TotalQtyReceived
FROM Suppliers s
-- LEFT JOIN ensures INACTIVE suppliers with no POs still appear
LEFT JOIN po_agg pa
  ON s.SupplierID = pa.SupplierID
LEFT JOIN item_agg ia
  ON s.SupplierID = ia.SupplierID
 AND pa.OrderYear  = ia.OrderYear
 AND pa.OrderMonth = ia.OrderMonth;
