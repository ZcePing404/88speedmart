-- Select Query 1: Low Stock Aggregated Summary (Per Branch + Category)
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

-- Select Query 2: Stock Health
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
