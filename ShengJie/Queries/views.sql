-- ============================================================================
-- VIEW 1: Supplier & Purchase Order Performance Base
-- ============================================================================
CREATE OR REPLACE VIEW VW_SUPPLIER_PERFORMANCE AS
SELECT 
    s.SupplierID,
    s.SupplierName,
    po.PurchaseOrderID,
    po.OrderDate,
    po.ExpectedDeliveryDate,
    po.ReceivedDate,
    po.TotalAmount,
    EXTRACT(YEAR FROM po.OrderDate) AS OrderYear,
    EXTRACT(MONTH FROM po.OrderDate) AS OrderMonth,
    -- Calculate On-Time flag (Only for received orders)
    CASE 
        WHEN po.ReceivedDate IS NOT NULL AND po.ExpectedDeliveryDate IS NOT NULL 
             AND po.ReceivedDate <= po.ExpectedDeliveryDate THEN 1 
        WHEN po.ReceivedDate IS NOT NULL THEN 0 
        ELSE NULL 
    END AS IsOnTime,
    poi.ItemID,
    i.ItemName,
    poi.UnitCost,
    poi.QuantityOrdered,
    poi.LineTotal
FROM SUPPLIERS s
JOIN PURCHASE_ORDERS po ON s.SupplierID = po.SupplierID
JOIN PURCHASE_ORDER_ITEMS poi ON po.PurchaseOrderID = poi.PurchaseOrderID
JOIN ITEMS i ON poi.ItemID = i.ItemID;

-- ============================================================================
-- VIEW 2: Delivery & Order Performance Base
-- ============================================================================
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