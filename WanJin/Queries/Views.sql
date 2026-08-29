-- View 1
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
    AC.AveragePurchaseUnitCost,
    FN_GET_EFFECTIVE_ITEM_COST(AC.AveragePurchaseUnitCost, I.PurchaseUnitPrice) AS EffectiveUnitCost,
    S.QuantityOnHand,
    S.ReorderLevel,
    S.ReorderQuantity
FROM Stocks S
JOIN Branches B ON S.BranchID = B.BranchID
JOIN Items I ON S.ItemID = I.ItemID
JOIN Product_Categories PC ON I.CategoryID = PC.CategoryID
LEFT JOIN BRANCH_ITEM_AVERAGE_COST AC ON AC.BranchID = S.BranchID AND AC.ItemID = S.ItemID;

-- View 2: VW_OVERSTOCK_CAPITAL_RISK
CREATE OR REPLACE VIEW VW_OVERSTOCK_CAPITAL_RISK AS
SELECT
    Base.BranchID,
    Base.BranchName,
    Base.CategoryID,
    Base.CategoryName,
    COUNT(Base.ItemID) AS OverstockItemCount,
    SUM(Base.QuantityOnHand - Base.ReorderLevel) AS TotalExcessUnits,
    ROUND(SUM((Base.QuantityOnHand - Base.ReorderLevel) * Base.EffectiveUnitCost), 2) AS ExcessCapitalTiedUp,
    ROUND(SUM(Base.QuantityOnHand * Base.SellingUnitPrice), 2) AS PotentialRetailValue
FROM VW_STOCK_BASE Base
WHERE FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK'
GROUP BY
    Base.BranchID,
    Base.BranchName,
    Base.CategoryID,
    Base.CategoryName;
