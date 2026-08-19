-- ==================================================================
-- 1. SUB-VIEW (FOUNDATION – NOT COUNTED IN THE "2" LIMIT)
-- ==================================================================
CREATE OR REPLACE VIEW VW_STOCK_BASE AS
SELECT
    S.BranchID,
    B.BranchName,
    S.ItemID,
    I.ItemName,
    I.CategoryID,
    PC.CategoryName,
    I.SellingUnitPrice,
    I.PurchaseUnitPrice,
    S.QuantityOnHand,
    S.ReorderLevel,
    S.ReorderQuantity
FROM Stocks S
JOIN Branches B ON S.BranchID = B.BranchID
JOIN Items I ON S.ItemID = I.ItemID
JOIN Product_Categories PC ON I.CategoryID = PC.CategoryID;


-- ==================================================================
-- 2. MAIN VIEWS (EXACTLY 2)
-- ==================================================================
-- View 1: Low Stock Aggregated Summary (Per Branch + Category)
-- Meets: Joins, WHERE, Aggregation, GROUP BY, HAVING
CREATE OR REPLACE VIEW VW_LOW_STOCK_DETAIL AS
SELECT
    Base.BranchID,
    Base.BranchName,
    Base.CategoryID,
    Base.CategoryName,
    COUNT(Base.ItemID) AS LowStockItemCount,
    SUM(Base.ReorderLevel - Base.QuantityOnHand) AS TotalDeficitUnits,
    ROUND(SUM(Base.ReorderQuantity * Base.PurchaseUnitPrice), 2) AS TotalReorderCost,
    ROUND(AVG(Base.ReorderQuantity * Base.PurchaseUnitPrice), 2) AS AvgReorderCost,
    MAX(Base.ReorderQuantity * Base.PurchaseUnitPrice) AS MaxReorderCost,
    MIN(Base.ReorderQuantity * Base.PurchaseUnitPrice) AS MinReorderCost,
    ROUND(SUM((Base.ReorderLevel - Base.QuantityOnHand) * Base.SellingUnitPrice), 2) AS TotalLostSales,
    -- Calculate the percentage of items that are low stock within each category
    ROUND(
        COUNT(Base.ItemID) * 100.0 / 
        (SELECT COUNT(*) FROM VW_STOCK_BASE SB WHERE SB.CategoryID = Base.CategoryID AND SB.BranchID = Base.BranchID),
        2
    ) AS LowStockPercentage
FROM VW_STOCK_BASE Base
WHERE Base.QuantityOnHand <= Base.ReorderLevel
GROUP BY Base.BranchID, Base.BranchName, Base.CategoryID, Base.CategoryName
HAVING COUNT(Base.ItemID) >= 3
  AND ROUND(
        COUNT(Base.ItemID) * 100.0 / 
        (SELECT COUNT(*) FROM VW_STOCK_BASE SB WHERE SB.CategoryID = Base.CategoryID AND SB.BranchID = Base.BranchID),
        2
      ) > 10   -- Only categories where >10% of items are low stock
ORDER BY TotalReorderCost DESC, LowStockPercentage DESC;


-- View 2: Complex Stock Health Analysis
CREATE OR REPLACE VIEW VW_BRANCH_STOCK_HEALTH AS
SELECT
    Base.BranchID,
    Base.BranchName,
    COUNT(Base.ItemID) AS TotalItems,
    ROUND(SUM(Base.QuantityOnHand * Base.PurchaseUnitPrice), 2) AS TotalInventoryCost,
    ROUND(SUM(Base.QuantityOnHand * Base.SellingUnitPrice), 2) AS TotalRetailValue,
    ROUND(SUM(Base.QuantityOnHand * (Base.SellingUnitPrice - Base.PurchaseUnitPrice)), 2) AS TotalPotentialProfit,
    COUNT(CASE WHEN Base.QuantityOnHand <= Base.ReorderLevel THEN 1 END) AS LowStockCount,
    COUNT(CASE WHEN Base.QuantityOnHand > Base.ReorderLevel * 2 THEN 1 END) AS OverstockCount,
    ROUND(
        COUNT(CASE WHEN Base.QuantityOnHand <= Base.ReorderLevel THEN 1 END) * 100.0 / 
        NULLIF(COUNT(Base.ItemID), 0), 2
    ) AS StockoutRate,
    ROUND(
        COUNT(CASE WHEN Base.QuantityOnHand > Base.ReorderLevel * 2 THEN 1 END) * 100.0 / 
        NULLIF(COUNT(Base.ItemID), 0), 2
    ) AS OverstockRate,
    ROUND(
        SUM(Base.QuantityOnHand * Base.SellingUnitPrice) / 
        NULLIF(SUM(Base.QuantityOnHand * Base.PurchaseUnitPrice), 0), 2
    ) AS MarkupRatio,
    RANK() OVER (ORDER BY 
        (COUNT(CASE WHEN Base.QuantityOnHand <= Base.ReorderLevel THEN 1 END) * 100.0 / NULLIF(COUNT(Base.ItemID), 0)) DESC
    ) AS StockoutRank
FROM VW_STOCK_BASE Base
GROUP BY Base.BranchID, Base.BranchName
HAVING COUNT(Base.ItemID) >= 10
ORDER BY StockoutRate DESC, TotalInventoryCost DESC;