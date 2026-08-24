-- ===============================================================================================
-- 1. SUB-VIEW: FOUNDATION CATALOG & STOCK BASE
-- ===============================================================================================
CREATE OR REPLACE VIEW VW_STOCK_BASE AS
WITH BRANCH_ITEM_AVERAGE_COST AS (
    SELECT
        ST.BranchID,
        POI.ItemID,
        ROUND(SUM(POI.QuantityReceived * POI.UnitCost) / NULLIF(SUM(POI.QuantityReceived), 0), 2) AS AveragePurchaseUnitCost
    FROM Purchase_Orders PO
    JOIN Purchase_Order_Items POI ON PO.PurchaseOrderID = POI.PurchaseOrderID
    JOIN Staffs ST ON PO.StaffID = ST.StaffID
    WHERE PO.Status = 'RECEIVED' 
      AND PO.ReceivedDate IS NOT NULL 
      AND POI.QuantityReceived > 0
    GROUP BY ST.BranchID, POI.ItemID
)
SELECT
    S.BranchID,
    B.BranchName,
    S.ItemID,
    I.ItemName,
    I.CategoryID,
    PC.CategoryName,
    I.SellingUnitPrice,
    I.PurchaseUnitPrice,
    
    -- Pure execution metric: Returns NULL if item has no branch purchase history
    AC.AveragePurchaseUnitCost,
    
    -- Guaranteed non-null operational unit cost using the updated 2-parameter function
    FN_GET_EFFECTIVE_ITEM_COST(AC.AveragePurchaseUnitCost, I.PurchaseUnitPrice) AS EffectiveUnitCost,
    
    S.QuantityOnHand,
    S.ReorderLevel,
    S.ReorderQuantity
FROM Stocks S
JOIN Branches B ON S.BranchID = B.BranchID
JOIN Items I ON S.ItemID = I.ItemID
JOIN Product_Categories PC ON I.CategoryID = PC.CategoryID
LEFT JOIN BRANCH_ITEM_AVERAGE_COST AC ON AC.BranchID = S.BranchID AND AC.ItemID = S.ItemID;

-- ===============================================================================================
-- 2. MAIN VIEWS
-- ===============================================================================================
-- View 1: Low Stock Aggregated Summary (Per Branch + Category)
---------------------------------------------------------------
CREATE OR REPLACE VIEW VW_LOW_STOCK_DETAIL AS
SELECT
    Base.BranchID,
    Base.BranchName,
    Base.CategoryID,
    Base.CategoryName,
    COUNT(Base.ItemID) AS LowStockItemCount,
    SUM(Base.ReorderLevel - Base.QuantityOnHand) AS TotalDeficitUnits,
    ROUND(SUM(Base.ReorderQuantity * Base.EffectiveUnitCost), 2) AS TotalReorderCost,
    ROUND(SUM((Base.ReorderLevel - Base.QuantityOnHand) * Base.SellingUnitPrice), 2) AS TotalPotentialSalesLost

FROM VW_STOCK_BASE Base
WHERE FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK'
GROUP BY
    Base.BranchID,
    Base.BranchName,
    Base.CategoryID,
    Base.CategoryName
HAVING COUNT(Base.ItemID) >= 3
ORDER BY TotalReorderCost DESC;

------------------------------------------
-- View 2: Complex Stock Health Analysis
------------------------------------------
CREATE OR REPLACE VIEW VW_BRANCH_STOCK_HEALTH AS
SELECT
    Base.BranchID,
    Base.BranchName,
    COUNT(Base.ItemID) AS TotalItems,
    ROUND(SUM(Base.QuantityOnHand * Base.EffectiveUnitCost), 2) AS TotalInventoryCost,
    ROUND(SUM(Base.QuantityOnHand * (Base.SellingUnitPrice - Base.EffectiveUnitCost)), 2) AS TotalPotentialProfit,
    COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN 1 END) AS LowStockCount,
    COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN 1 END) AS OverstockCount,
    
    ROUND(
        COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN 1 END) * 100.0 / NULLIF(COUNT(Base.ItemID), 0), 2
    ) AS LowStockRate,
    
    ROUND(
        COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN 1 END) * 100.0 / NULLIF(COUNT(Base.ItemID), 0), 2
    ) AS OverstockRate,

    RANK() OVER (
        ORDER BY
            COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN 1 END) * 100.0 / NULLIF(COUNT(Base.ItemID), 0) DESC
    ) AS LowStockRank

FROM VW_STOCK_BASE Base
GROUP BY Base.BranchID, Base.BranchName
HAVING COUNT(Base.ItemID) >= 10;