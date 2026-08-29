-- 1. STOCKS: Branch-Centric Thresholds & Inventory Valuation
CREATE INDEX idx_stocks_branch_qoh_reorder 
ON Stocks (BranchID, QuantityOnHand, ReorderLevel, ReorderQuantity);

-- 2. STOCKS: Item-Centric Cross-Branch Matching & Transfers
CREATE INDEX idx_stocks_item_branch_qoh 
ON Stocks (ItemID, BranchID, QuantityOnHand, ReorderLevel);

-- 3. STAFFS: Active Personnel & Minimum Role Compliance
CREATE INDEX idx_staffs_branch_active_role 
ON Staffs (BranchID, ResignedDate, UPPER(Role));

-- 4. BRANCHES: Operational Status & Existence Verification
CREATE INDEX idx_branches_active_lookup 
ON Branches (BranchID, ClosingDate);

-- 5. PURCHASE ORDERS: Fulfilled Procurement Cost Analytics
CREATE INDEX idx_po_status_received_staff 
ON Purchase_Orders (Status, ReceivedDate, StaffID, PurchaseOrderID);
