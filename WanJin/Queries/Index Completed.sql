-- Speeds up finding the same item at other branches
CREATE INDEX idx_stocks_item_branch
ON Stocks (ItemID, BranchID);

-- Speeds up TRG_ENSURE_MINIMAL_STAFF
CREATE INDEX idx_staffs_branch_active_role
ON Staffs (BranchID, ResignedDate, Role);

-- Speeds up Report 2 category analysis and Items-Category joins
CREATE INDEX idx_items_category
ON Items (CategoryID);